library(dplyr)
library(readr)

dm   <- readRDS("scripts/dm.rds")
ae   <- readRDS("scripts/ae.rds")
adsl <- readRDS("outputs/datasets/adsl.rds")
adae <- readRDS("outputs/datasets/adae.rds")

lines <- c()
add <- function(x) lines <<- c(lines, x)

add("QC REPORT - CDISC Pilot SDTM (DM/AE) -> ADaM-like (ADSL/ADAE) + TLF")
add(paste0("Run time: ", Sys.time()))
add("")

# 1) ADSL uniqueness
add(paste0("ADSL rows: ", nrow(adsl)))
add(paste0("ADSL unique USUBJID: ", n_distinct(adsl$USUBJID)))
add(ifelse(nrow(adsl) == n_distinct(adsl$USUBJID),
           "PASS: ADSL is 1 record per subject",
           "FAIL: ADSL duplicates found"))
add("")

# 2) Subject reconciliation: DM vs ADSL
dm_n <- if ("USUBJID" %in% names(dm)) n_distinct(dm$USUBJID) else NA
add(paste0("DM unique USUBJID: ", dm_n))
add(ifelse(is.na(dm_n) || dm_n == n_distinct(adsl$USUBJID),
           "PASS: DM subject count matches ADSL",
           "WARN: DM subject count != ADSL"))
add("")

# 3) ADAE key uniqueness (USUBJID + AETERM should be unique for OccDS-like)
adae_dups <- adae %>%
  count(USUBJID, AETERM) %>%
  filter(n > 1)
add(paste0("ADAE duplicate keys (USUBJID+AETERM): ", nrow(adae_dups)))
add(ifelse(nrow(adae_dups) == 0,
           "PASS: ADAE key uniqueness OK",
           "WARN: ADAE has duplicate keys"))
add("")

# 4) AE subjects must exist in ADSL
ae_subj <- if ("USUBJID" %in% names(ae)) ae %>% distinct(USUBJID) else tibble(USUBJID=character())
missing_in_adsl <- anti_join(ae_subj, adsl %>% distinct(USUBJID), by = "USUBJID")
add(paste0("AE subjects not found in ADSL: ", nrow(missing_in_adsl)))
add(ifelse(nrow(missing_in_adsl) == 0,
           "PASS: All AE subjects found in ADSL",
           "WARN: Some AE subjects missing in ADSL"))
add("")

# 5) Treatment group missingness
add(paste0("TRT01P missing in ADSL: ", sum(is.na(adsl$TRT01P))))
add(ifelse(sum(is.na(adsl$TRT01P)) == 0,
           "PASS: TRT01P complete",
           "WARN: TRT01P has missing values"))

writeLines(lines, "outputs/qc/qc_report.txt")
cat("Wrote outputs/qc/qc_report.txt\n")
