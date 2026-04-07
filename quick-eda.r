library(tidyverse)
library(jsonlite)

# load the data
mtg_data <- fromJSON("clean-data.json")

# grouping
# Population 1: Pre-2019 (fire == FALSE)
# Population 2: 2019-Present (fire == TRUE)
eda_data <- mtg_data %>%
  mutate(
    group = if_else(fire, "Post-FIRE (2019+)", "Pre-FIRE (<2019)"),
    power_cmc_ratio = power / cmc
  ) 

# data summaries
summary_stats <- eda_data %>%
  group_by(group) %>%
  summarise(
    count = n(),
    mean_ratio = mean(power_cmc_ratio, na.rm = TRUE),
    sd_ratio = sd(power_cmc_ratio, na.rm = TRUE),
    median_ratio = median(power_cmc_ratio, na.rm = TRUE)
  )

print("Summary Statistics for Power-to-CMC Ratio:")
print(summary_stats)

# density plot
ggplot(eda_data, aes(x = power_cmc_ratio, fill = group)) +
  geom_density(alpha = 0.5) +
  theme_minimal() +
  labs(
    title = "Distribution of Power-to-CMC Ratio by Era",
    subtitle = "Comparing Pre-FIRE and Post-FIRE Populations",
    x = "Power-to-CMC Ratio",
    y = "Density",
    fill = "Design Era"
  ) +
  scale_fill_manual(values = c("Post-FIRE (2019+)" = "#e41a1c", "Pre-FIRE (<2019)" = "#377eb8"))

# Check for Outliers or Skewness
ggplot(eda_data, aes(x = group, y = power_cmc_ratio, fill = group)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "Boxplot of Power Creep Metrics", y = "Power-to-CMC Ratio")


# time series plot of average power-to-CMC ratio over time

yearly_trend <- eda_data %>%
  group_by(year) %>%
  summarise(mean_ratio = mean(power_cmc_ratio, na.rm = TRUE))

ggplot(yearly_trend, aes(x = year, y = mean_ratio)) +
  geom_line(color = "gray70") +
  geom_point(aes(color = year >= 2019), size = 2) +
  geom_vline(xintercept = 2018.5, linetype = "dashed", color = "red") +
  annotate("text", x = 2015, y = 0.85, label = "FIRE Design Begins", color = "red") +
  labs(title = "Evolution of Creature Efficiency (1993-Present)",
       x = "Release Year", y = "Mean Power-to-CMC") +
  theme_minimal()

# normality check

ggplot(eda_data, aes(sample = power_cmc_ratio, color = group)) +
  stat_qq() + 
  stat_qq_line() +
  facet_wrap(~group) +
  labs(title = "Normal Q-Q Plot by Era",
       subtitle = "Assessing Normality for Likelihood Choice") +
  theme_light()


# spikes

ggplot(eda_data, aes(x = group, y = power_cmc_ratio, fill = group)) +
  geom_violin(alpha = 0.4) +
  geom_boxplot(width = 0.1, color = "black", outlier.shape = NA) +
  coord_cartesian(ylim = c(0, 2)) + # Zoom in to see the bulk of data
  labs(title = "Density and Quantiles of Power Creep",
       y = "Power-to-CMC Ratio") +
  theme_minimal()

# heatmap

ggplot(eda_data, aes(x = cmc, y = power)) +
  geom_bin2d(bins = 25) +
  scale_fill_gradient(low = "lightblue", high = "red") +
  facet_wrap(~group) +
  theme_minimal() +
  labs(
    title = "Heatmap of Creature Stats",
    subtitle = "Where does design density shift?",
    x = "Mana Value (CMC)",
    y = "Power"
  )



ggplot(eda_data, aes(x = power_cmc_ratio, color = group)) +
  stat_ecdf(geom = "step", size = 1) +
  labs(title = "Cumulative Efficiency Distribution",
       x = "Power-to-CMC Ratio", y = "Percent of Cards At or Below This Ratio") +
  theme_minimal()

