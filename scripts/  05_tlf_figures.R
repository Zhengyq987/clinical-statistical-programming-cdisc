library(dplyr)
library(readr)
library(ggplot2)

ae_top10 <- read_csv("outputs/tables/tlf_ae_top10_by_trt.csv", show_col_types = FALSE)

# 为了画图更清晰：只取每组 Top10，按 n_subj 排序
p <- ggplot(ae_top10, aes(x = reorder(AETERM, n_subj), y = n_subj)) +
  geom_col() +
  coord_flip() +
  facet_wrap(~TRT01P, scales = "free_y") +
  labs(
    title = "Top 10 Adverse Events by Treatment Group (CDISC Pilot)",
    x = "Adverse Event Term",
    y = "Number of Subjects"
  )

ggsave("outputs/figures/tlf_ae_top10_barplot.png", p, width = 12, height = 7)

cat("Wrote outputs/figures/tlf_ae_top10_barplot.png\n")
