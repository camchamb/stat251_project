#import "@local/rsetup:0.1.0": *
#show: qmdtemplate.with(
  title: "Quick EDA for MTG Power Creep",
  author: "James Bruce & Cameron Chamberlain",
)

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Global Setup
set.seed(123) # for reproducibility

library(jsonlite)

eda_data <- fromJSON(\"clean-data.json\")", lang: "r")
  )

== group the data

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("eda_data$power_cmc_ratio <- eda_data$power / eda_data$cmc

eda_data$group <- ifelse(eda_data$fire, \"Post-FIRE (2019+)\", \"Pre-FIRE (<2019)\")", lang: "r")
  )

== data summary

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("summary_stats <- aggregate(power_cmc_ratio ~ group, data = eda_data, FUN = function(x) {
  c(count = length(x), 
    mean = mean(x, na.rm = TRUE), 
    sd = sd(x, na.rm = TRUE), 
    median = median(x, na.rm = TRUE))
})

# Flatten the result into a clean data frame for printing
summary_stats <- do.call(data.frame, summary_stats)
colnames(summary_stats) <- c(\"Era\", \"Count\", \"Mean_Ratio\", \"SD_Ratio\", \"Median_Ratio\")

print(summary_stats)", lang: "r")
  )#block(
    stroke: 0.5pt + luma(200), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("                Era Count Mean_Ratio  SD_Ratio Median_Ratio
1 Post-FIRE (2019+)  7222  0.7949096 0.3499906    0.7500000
2  Pre-FIRE (<2019)  9480  0.7133344 0.3911059    0.6666667
")
  )

== density

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Subset the data for plotting
pre_vals <- eda_data$power_cmc_ratio[eda_data$group == \"Pre-FIRE (<2019)\"]
post_vals <- eda_data$power_cmc_ratio[eda_data$group == \"Post-FIRE (2019+)\"]

# Calculate density objects
dens_pre <- density(pre_vals, na.rm = TRUE)
dens_post <- density(post_vals, na.rm = TRUE)

# Plotting with Base R graphics
plot(dens_pre, 
     main = \"Distribution of Power to CMC Ratio by Era\",
     xlab = \"Power to CMC Ratio\",
     ylab = \"Density\",
     col = \"#377eb8\", 
     lwd = 2,
     xlim = c(0, max(eda_data$power_cmc_ratio, na.rm = TRUE)),
     ylim = c(0, max(c(dens_pre$y, dens_post$y)) * 1.1))

lines(dens_post, col = \"#e41a1c\", lwd = 2)

legend(\"topright\", 
       legend = c(\"Pre-FIRE (<2019)\", \"Post-FIRE (2019+)\"), 
       col = c(\"#377eb8\", \"#e41a1c\"), 
       lty = 1, 
       lwd = 2,
       bty = \"n\")", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-4-1.png", width: 80%))

== boxplot

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("boxplot(power_cmc_ratio ~ group, 
        data = eda_data,
        main = \"Boxplot of Power Creep Metrics\",
        ylab = \"Power to CMC Ratio\",
        xlab = \"Design Era\",
        col = c(\"#e41a1c\", \"#377eb8\"),
        outline = TRUE) # Set to FALSE if you want to hide outliers", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-5-1.png", width: 80%))


= rerun with max ratio of 2.5

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("eda_data <- eda_data[eda_data$power_cmc_ratio <= 2.5, ]", lang: "r")
  )


== data summary

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("summary_stats <- aggregate(power_cmc_ratio ~ group, data = eda_data, FUN = function(x) {
  c(count = length(x), 
    mean = mean(x, na.rm = TRUE), 
    sd = sd(x, na.rm = TRUE), 
    median = median(x, na.rm = TRUE))
})

# Flatten the result into a clean data frame for printing
summary_stats <- do.call(data.frame, summary_stats)
colnames(summary_stats) <- c(\"Era\", \"Count\", \"Mean_Ratio\", \"SD_Ratio\", \"Median_Ratio\")

print(summary_stats)", lang: "r")
  )#block(
    stroke: 0.5pt + luma(200), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("                Era Count Mean_Ratio  SD_Ratio Median_Ratio
1 Post-FIRE (2019+)  7208  0.7897827 0.3271320    0.7500000
2  Pre-FIRE (<2019)  9462  0.7068882 0.3382177    0.6666667
")
  )

== density

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Subset the data for plotting
pre_vals <- eda_data$power_cmc_ratio[eda_data$group == \"Pre-FIRE (<2019)\"]
post_vals <- eda_data$power_cmc_ratio[eda_data$group == \"Post-FIRE (2019+)\"]

# Calculate density objects
dens_pre <- density(pre_vals, na.rm = TRUE)
dens_post <- density(post_vals, na.rm = TRUE)

# Plotting with Base R graphics
plot(dens_pre, 
     main = \"Distribution of Power to CMC Ratio by Era\",
     xlab = \"Power to CMC Ratio\",
     ylab = \"Density\",
     col = \"#377eb8\", 
     lwd = 2,
     xlim = c(0, max(eda_data$power_cmc_ratio, na.rm = TRUE)),
     ylim = c(0, max(c(dens_pre$y, dens_post$y)) * 1.1))

lines(dens_post, col = \"#e41a1c\", lwd = 2)

legend(\"topright\", 
       legend = c(\"Pre-FIRE (<2019)\", \"Post-FIRE (2019+)\"), 
       col = c(\"#377eb8\", \"#e41a1c\"), 
       lty = 1, 
       lwd = 2,
       bty = \"n\")", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-8-1.png", width: 80%))

== boxplot

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("boxplot(power_cmc_ratio ~ group, 
        data = eda_data,
        main = \"Boxplot of Power Creep Metrics\",
        ylab = \"Power to CMC Ratio\",
        xlab = \"Design Era\",
        col = c(\"#e41a1c\", \"#377eb8\"),
        outline = TRUE) # Set to FALSE if you want to hide outliers", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-9-1.png", width: 80%))

= more eda

== time series

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("library(ggplot2)
library(dplyr)", lang: "r")
  )
Attaching package: 'dplyr'
The following objects are masked from 'package:stats':

    filter, lag
The following objects are masked from 'package:base':

    intersect, setdiff, setequal, union
#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("yearly_summary <- eda_data %>%
  group_by(year) %>%
  summarise(mean_ratio = mean(power_cmc_ratio, na.rm = TRUE),
            se = sd(power_cmc_ratio, na.rm = TRUE) / sqrt(n()))

ggplot(yearly_summary, aes(x = year, y = mean_ratio)) +
  geom_line(color = \"grey\") +
  geom_point(aes(color = year >= 2019)) +
  geom_vline(xintercept = 2018.5, linetype = \"dashed\", color = \"red\") +
  annotate(\"text\", x = 2016, y = 0.85, label = \"FIRE Era Starts\", color = \"red\") +
  labs(title = \"Average Creature Efficiency Over Time\",
       y = \"Mean Power-to-CMC Ratio\", x = \"Year\") +
  theme_minimal()", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-10-1.png", width: 80%))


== qq

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("ggplot(eda_data, aes(sample = power_cmc_ratio, color = group)) +
  stat_qq() +
  stat_qq_line() +
  facet_wrap(~group) +
  labs(title = \"Normal Q-Q Plot by Era\",
       subtitle = \"Checking for Likelihood Assumptions\") +
  theme_light()", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-11-1.png", width: 80%))


== violin

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("ggplot(eda_data, aes(x = group, y = power_cmc_ratio, fill = group)) +
  geom_violin(alpha = 0.3) +
  geom_boxplot(width = 0.2, outlier.color = \"red\", outlier.shape = 4) +
  labs(title = \"Distribution Comparison with Outliers\",
       y = \"Power to CMC Ratio\") +
  theme_minimal()", lang: "r")
  )#align(center, image("figure/quick-eda/unnamed-chunk-12-1.png", width: 80%))


