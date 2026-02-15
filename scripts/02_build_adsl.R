# scripts/02_build_adsl.R
install_if_missing <- function(pkgs) {
  installed <- rownames(installed.packages())
  to_install <- setdiff(pkgs, installed)
  if (length(to_install) > 0) install.packages(to_install)
}
install_if_missing(c("dplyr", "readr"))

library(dplyr)
library(readr)

# Read SDTM DM domain
dm <- readRDS("scripts/dm.rds")

# Safe column getter (avoid crash if column missing)
get_col <- function(data, col) {
  if (col %in% names(data)) data[[col]] else NA
}

# -------------------------------
# Build ADSL (ADaM Subject-Level Dataset)
# One record per subject
# -------------------------------
adsl <- dm %>%
  transmute(
    STUDYID = get_col(., "STUDYID"),
    USUBJID = get_col(., "USUBJID"),
    
    # Treatment variables (ADaM standard)
    TRT01P  = if ("ARM" %in% names(.)) get_col(., "ARM") else get_col(., "ACTARM"),
    TRT01A  = if ("ACTARM" %in% names(.)) get_col(., "ACTARM") else get_col(., "ARM"),
    
    # Analysis population flags (simplified demo rules)
    ITTFL = "Y",
    SAFFL = "Y",
    
    # Demographics
    AGE  = get_col(., "AGE"),
    SEX  = get_col(., "SEX"),
    RACE = get_col(., "RACE")
  ) %>%
  distinct(USUBJID, .keep_all = TRUE)

# Basic checks
cat("ADSL rows:", nrow(adsl), "\n")
cat("Unique subjects:", n_distinct(adsl$USUBJID), "\n")

# Output to datasets folder (more professional than tables/)
dir.create("outputs/datasets", recursive = TRUE, showWarnings = FALSE)

write_csv(adsl, "outputs/datasets/adsl.csv")
saveRDS(adsl, "outputs/datasets/adsl.rds")

cat("Wrote outputs/datasets/adsl.csv\n")

