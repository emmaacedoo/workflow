library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = carat, y = price)) +
  geom_bin2d(bins = 55) +
  scale_x_log10() +
  scale_y_log10() +
  scale_fill_viridis_c(
    option = "magma",
    trans = "sqrt",
    name = "Diamond count"
  ) +
  labs(
    title = "A brilliant relationship",
    subtitle = "Diamond prices rise with carat weight",
    x = "Carat weight (log scale)",
    y = "Price in USD (log scale)",
    caption = "Each tile shows the number of diamonds in that carat-price range"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(color = "#52616B"),
    axis.title = element_text(face = "bold"),
    panel.grid.minor = element_blank(),
    plot.caption = element_text(color = "#52616B", hjust = 1),
    legend.title = element_text(face = "bold")
  )

ggsave("diamonds-2.png", plot = diamonds_plot, width = 10, height = 6, dpi = 300, bg = "white")
