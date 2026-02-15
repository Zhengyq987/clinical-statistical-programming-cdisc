# scripts/01_read_sdtm.R
# 读入 SDTM 的 DM / AE (XPT)

install_if_missing <- function(pkgs) {
  installed <- rownames(installed.packages())
  to_install <- setdiff(pkgs, installed)
  if (length(to_install) > 0) install.packages(to_install)
}

install_if_missing(c("haven", "dplyr", "readr"))

library(haven)
library(dplyr)
library(readr)

# 路径: dm.xpt / ae.xpt 的实际位置
DM_PATH <- "/Users/yuqingzheng/desktop/Data Projects/sdtm-adam-pilot-project-master/updated-pilot-submission-package/900172/m5/datasets/cdiscpilot01/tabulations/sdtm/dm.xpt"
AE_PATH <- "/Users/yuqingzheng/desktop/Data Projects/sdtm-adam-pilot-project-master/updated-pilot-submission-package/900172/m5/datasets/cdiscpilot01/tabulations/sdtm/ae.xpt"

dm <- read_xpt(DM_PATH)
ae <- read_xpt(AE_PATH)

cat("DM rows:", nrow(dm), "\n")
cat("AE rows:", nrow(ae), "\n")
cat("DM columns:", ncol(dm), "\n")
cat("AE columns:", ncol(ae), "\n")

# 保存成 R 对象（后面脚本直接用）
saveRDS(dm, "scripts/dm.rds")
saveRDS(ae, "scripts/ae.rds")

cat("Saved dm.rds and ae.rds into scripts/ folder\n")

