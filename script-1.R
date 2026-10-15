# Sum the integers from 1 through 10
result <- sum(1:10)
print(result)

library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = cut, y = price, fill = cut)) +
  geom_violin(trim = FALSE, alpha = 0.8, color = "white", linewidth = 0.4) +
  geom_boxplot(width = 0.14, outlier.shape = NA, alpha = 0.9, color = "#263238") +
  scale_fill_brewer(palette = "Set2", guide = "none") +
  scale_y_log10() +
  labs(
    title = "The many facets of a diamond",
    subtitle = "Price distributions across cut grades, shown on a logarithmic scale",
    x = "Cut quality",
    y = "Price (USD, log scale)",
    caption = "Source: ggplot2::diamonds"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(color = "#52616B"),
    axis.title = element_text(face = "bold"),
    panel.grid.minor = element_blank(),
    plot.caption = element_text(color = "#52616B", hjust = 1)
  )

ggsave("diamonds-1.png", plot = diamonds_plot, width = 10, height = 6, dpi = 300, bg = "white")
