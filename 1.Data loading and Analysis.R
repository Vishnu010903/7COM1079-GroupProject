library(tidyverse)

df <- read_csv("./data/gun-deaths-by-county-QueryResult.csv")
df_clean <- df %>% drop_na(population, crude_rate)