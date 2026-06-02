library(tidyverse)
library(janitor)

data <- read.csv("batch.csv") %>% 
  clean_names()

unique(data$item_type)

filtered_data <- data %>%
  filter(
    !is.na(issn),
    item_type == "journal contribution" | item_type == "conference contribution"
    ) %>% 
  mutate(acceptance_date = as.Date(acceptance_date))

counts <- filtered_data %>%
  filter(substr(acceptance_date, 1, 7) %in% c("2026-04", "2026-05")) %>%
  count(substr(acceptance_date, 1, 7))


