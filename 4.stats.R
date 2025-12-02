library(tidyverse)

df <- read_csv("./data/gun-deaths-by-county-QueryResult.csv")

df_clean <- df %>%
  drop_na(population, crude_rate) %>%        
  filter(population > 0, crude_rate > 0) %>% 
  mutate(
    log_population = log(population),        
    rate_group = ntile(crude_rate, 4)        
  )

pearson <- cor.test(df_clean$population, df_clean$crude_rate, method="pearson")
spearman <- cor.test(df_clean$population, df_clean$crude_rate, method="spearman")

cor_results <- tibble(
  test = c("pearson", "spearman"),
  estimate = c(pearson$estimate, spearman$estimate),
  p_value = c(pearson$p.value, spearman$p.value)
)

write_csv(cor_results, "./1.Analysis_output/correlation_results.csv")
