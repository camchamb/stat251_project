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

m <- 2.5; v <- 1
a <- 3; b <- 1


gibbs_sampler <- function(data, m, v, a, b, M=10000){
  n <- length(data)
  ybar <- mean(data)
  
  mu <- numeric()
  sigma2 <- numeric()
  
  mu[1] <- m
  sigma2[1] <- b/(a-1)  
  
  for(i in 2:M) {
    mstar <- (n*ybar*v + m*sigma2[i-1]) / (n*v + sigma2[i-1])
    vstar <- v*sigma2[i-1] / (n*v + sigma2[i-1])
    mu[i] <- rnorm(1, mstar, sqrt(vstar))
    
    astar <- n/2 + a
    bstar <- .5*sum((data - mu[i])^2) + b
    sigma2[i] <- rinvgamma(1, astar, bstar)
  }
  data.frame(mu, sigma2)
}

old_samps <- gibbs_sampler(before_2019$power_cmc_ratio, m, v, a, b)
old_samps <- old_samps[-(1:5), ]

new_samps <- gibbs_sampler(after_2019$power_cmc_ratio, m, v, a, b)
new_samps <- new_samps[-(1:5), ]

plot(old_samps$mu, type='l')

plot(new_samps$mu, type='l')

# mu <- samps$mu
# sigma2 <- samps$sigma2
# 
# 
# par(mfrow=c(2,1))
# plot(mu, type='l')
# plot(sigma2, type='l')
# 
# 
# acf(mu)
# acf(sigma2)



post_mean_diff <- new_samps$mu[-1] - old_samps$mu[-1]

hist(post_mean_diff)

mean(post_mean_diff>0)
