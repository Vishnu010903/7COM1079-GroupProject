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

