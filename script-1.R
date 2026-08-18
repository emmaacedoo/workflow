result <- sum(1:10)
print(result)

library(tidyverse)

plot <- diamonds |>
  ggplot(aes(x = carat, y = price, color = cut)) +
  geom_point(alpha = 0.5) +
  labs(title = "Diamond Price vs Carat Weight",
       x = "Carat Weight",
       y = "Price ($)") +
  theme_minimal()

ggsave("diamonds-1.png", plot, width = 8, height = 6)
