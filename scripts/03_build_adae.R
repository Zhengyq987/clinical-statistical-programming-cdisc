library(dplyr)
library(readr)

ae   <- readRDS("scripts/ae.rds")
adsl <- readRDS("outputs/datasets/adsl.rds")

get_col <- function(data, col) {
  if (col %in% names(data)) data[[col]] else NA
}

# ADAE (ADaM-like OccDS): one record per subject per AE term
adae <- ae %>%
  transmute(
    STUDYID = get_col(., "STUDYID"),
    USUBJID = get_col(., "USUBJID"),
    AETERM  = get_col(., "AETERM"),
    # Optional coded terms if present
    AEDECOD = if ("AEDECOD" %in% names(.)) get_col(., "AEDECOD") else NA,
    AESOC   = if ("AESOC" %in% names(.)) get_col(., "AESOC") else NA
  ) %>%
  filter(!is.na(USUBJID), !is.na(AETERM)) %>%
  distinct(USUBJID, AETERM, .keep_all = TRUE) %>%   # occurrence style
  left_join(adsl %>% select(USUBJID, TRT01P, TRT01A, ITTFL, SAFFL), by = "USUBJID") %>%
  mutate(
    ANL01FL = "Y"   # analysis record flag (demo)
  )

write_csv(adae, "outputs/datasets/adae.csv")
saveRDS(adae, "outputs/datasets/adae.rds")

cat("Wrote outputs/datasets/adae.csv\n")

