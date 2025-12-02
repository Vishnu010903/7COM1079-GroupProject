library(tidyverse)

df <- read_csv("./data/gun-deaths-by-county-QueryResult.csv")
df_clean <- df %>% drop_na(population, crude_rate)

summary_data <- df_clean %>%
  summarise(
    mean_rate = mean(crude_rate),
    median_rate = median(crude_rate),
    sd_rate = sd(crude_rate),
    min_rate = min(crude_rate),
    max_rate = max(crude_rate)
  )

write_csv(summary_data, "./1.Analysis_output/summary_stats.csv")