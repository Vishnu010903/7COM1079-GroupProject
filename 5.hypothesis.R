library(tidyverse)

df <- read_csv("./data/gun-deaths-by-county-QueryResult.csv")

df_clean <- df %>%
  drop_na(population, crude_rate) %>%        
  filter(population > 0, crude_rate > 0) %>% 
  mutate(
    log_population = log(population),        
    rate_group = ntile(crude_rate, 4)        
  )

lm_model <- lm(crude_rate ~ population, data=df_clean)

model_summary <- tibble(
  intercept = coef(lm_model)[1],
  slope = coef(lm_model)[2],
  r_squared = summary(lm_model)$r.squared,
  p_value = summary(lm_model)$coefficients[2,4]
)

write_csv(model_summary, "./1.Analysis_output/linear_model_summary.csv")