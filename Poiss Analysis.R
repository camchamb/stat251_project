library(tidyverse)
library(jsonlite)

# load the data
mtg_data <- fromJSON("clean-data.json")

# grouping
# Population 1: Pre-2019 (fire == FALSE)
# Population 2: 2019-Present (fire == TRUE)
cleaned_data <- mtg_data %>%
  mutate(
    group = if_else(fire, "Post-FIRE (2019+)", "Pre-FIRE (<2019)"),
    power_cmc_ratio = power / cmc
  ) 


## Posterior Stuff ##
#####################

before_2019 <- cleaned_data[cleaned_data$group == "Pre-FIRE (<2019)",]
after_2019 <- cleaned_data[cleaned_data$group == "Post-FIRE (2019+)",]


# prior
a <- 30   # Total goals
b <- 12    # Total games

# Mean
a/b

# VARIANCE
a/(b^2)

xx <- seq(0, 10, length=10001)
plot(xx, dgamma(xx, shape = a, rate = b), type ='l')


# Posterior
sumy <- sum(before_2019$power)
n <- length(before_2019$power)
astar_old <- sumy + a
bstar_old <- n + b



astar_new <- a + sum(after_2019$power)
bstar_new <- b + length(after_2019$power)



#Credible Interval
qgamma(c(.025, .975), shape=astar_new, rate=bstar_new)

qgamma(c(.025, .975), shape=astar_old, rate=bstar_old)



# Compare Men and Women



theatas_old <- rgamma(10000, shape=astar_old, rate=bstar_old)
theatas_new <- rgamma(10000, shape=astar_new, rate=bstar_new)


hist(theatas_new - theatas_old)


mean(theatas_new > theatas_old)

