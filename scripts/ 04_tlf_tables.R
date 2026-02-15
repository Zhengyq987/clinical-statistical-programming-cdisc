library(dplyr)
library(readr)

adsl <- readRDS("outputs/datasets/adsl.rds")
adae <- readRDS("outputs/datasets/adae.rds")

# Denominator by TRT (use SAFFL or ITTFL; here SAFFL)
denom <- adsl %>%
  filter(SAFFL == "Y") %>%
  group_by(TRT01P) %>%
  summarise(N = n_distinct(USUBJID), .groups = "drop")

# Occurrence summary
ae_occ <- adae %>%
  filter(ANL01FL == "Y") %>%
  group_by(TRT01P, AETERM) %>%
  summarise(n_subj = n_distinct(USUBJID), .groups = "drop") %>%
  left_join(denom, by = "TRT01P") %>%
  mutate(pct = round(100 * n_subj / N, 1)) %>%
  arrange(TRT01P, desc(n_subj), AETERM)

write_csv(ae_occ, "outputs/tables/tlf_ae_occurrence.csv")

# Top 10 per treatment
TOP_N <- 10
ae_top10 <- ae_occ %>%
  group_by(TRT01P) %>%
  arrange(desc(n_subj), AETERM) %>%
  slice_head(n = TOP_N) %>%
  ungroup()

write_csv(ae_top10, "outputs/tables/tlf_ae_top10_by_trt.csv")

cat("Wrote outputs/tables/tlf_ae_occurrence.csv\n")
cat("Wrote outputs/tables/tlf_ae_top10_by_trt.csv\n")

