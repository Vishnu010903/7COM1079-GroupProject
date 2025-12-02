library(tidyverse)

df <- read_csv("data/gun-deaths-by-county-QueryResult.csv")

df_clean <- df %>%
  drop_na(population, crude_rate) %>%        
  filter(population > 0, crude_rate > 0) %>% 
  mutate(
    log_population = log(population),        
    rate_group = ntile(crude_rate, 4)        
  )

p1 <- ggplot(df, aes(population, crude_rate)) +
  geom_point(color="blue", alpha=0.6) +
  geom_smooth(method="lm") +
  scale_x_log10() +
  labs(title="Population vs Gun Death Rate (Log Scale)",
       x = "Population (log scale)",
       y = "Crude Gun-Death Rate")


ggsave("./1.Analysis_output/scatter_population_rate.png", p1, width=8, height=5)

