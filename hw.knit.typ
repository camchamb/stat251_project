
#import "@local/rsetup:0.1.0": *;
#show: qmdtemplate.with(
  title: "STAT 251 HW 5",
  author: "James Bruce"
)


#nextquestion()
#questionbox[Find the mean of the following values:

1, 2, 3, 4, 5]

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("x <- c(1, 2, 3, 4, 5)
avg_5 <- mean(x)", lang: "r")
  )

The mean is ``3``.

#nextquestion()
#subquestion()
#questionbox[What is the general idea on how to do the previous by hand?]

$ (1 + 2 + 3 + 4 + 5)/5 = 3 $ <eq1>

As you can see by @eq1, you add each value together and then divide by the number of values.

#subquestion()
#questionbox[What is a cooler looking way to write that same thing?]

$ 1/5 sum_(i=1)^5 i = 3 $

Equation (2) does the same thing, it just looks fancier.
















= Question 1

== a.

#questionbox[Put your question here. #lorem(28)]

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("set.seed(251)
n_sim <- 1e6

# Monte Carlo Estimation
mc_samples_a <- rnorm(n_sim, mean = -10, sd = 4)
mc_prob_a <- mean(mc_samples_a < -13)

# Exact Calculation
exact_prob_a <- pnorm(-13, mean = -10, sd = 4)", lang: "r")
  )

Monte Carlo estimate: ``0.2267``

Exact calculation: ``0.2266``


== b. 

#questionbox[Put your question here. #lorem(19)]

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("alpha_post <- 5.8 + 19
beta_post <- 7.1 + 42 - 19

# Monte Carlo Estimation
mc_samples_b <- rbeta(n_sim, alpha_post, beta_post)
mc_ci_b <- quantile(mc_samples_b, probs = c(0.05, 0.95))

# Exact Calculation
exact_ci_b <- qbeta(c(0.05, 0.95), shape1 = alpha_post, shape2 = beta_post)", lang: "r")
  )

Monte Carlo estimate (90% CI): [``0.3433``, ``0.5627``]

Exact calculation (90% CI): [``0.3431``, ``0.5623``]


== c. 

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("n_c <- 109
p_c <- 0.63

# Monte Carlo Estimation
mc_samples_c <- rbinom(n_sim, size = n_c, prob = p_c)
mc_mean_c <- mean(mc_samples_c)

# Exact Calculation
exact_mean_c <- n_c * p_c", lang: "r")
  )

Monte Carlo estimate of E(X): ``68.6708``

Exact calculation of E(X): ``68.67``

@eq1

= Question 2

== a. 

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Data from Table 1
ab_w <- 7706; hits_w <- 2654
ab_d <- 6821; hits_d <- 2214

# Prior parameters
a_prior <- 50
b_prior <- 120

# Posterior parameters
a_post_w <- a_prior + hits_w
b_post_w <- b_prior + (ab_w - hits_w)

a_post_d <- a_prior + hits_d
b_post_d <- b_prior + (ab_d - hits_d)

# Monte Carlo Simulation
theta_w_samples <- rbeta(n_sim, a_post_w, b_post_w)
theta_d_samples <- rbeta(n_sim, a_post_d, b_post_d)

# Probability Williams is better (higher theta)
prob_w_better <- mean(theta_w_samples > theta_d_samples)", lang: "r")
  )

Based on the career statistics and the chosen prior, the posterior probability that Ted Williams was a better hitter (had a higher "true proportion" of hits) than Joe DiMaggio is ``0.9941``. Given the large sample size of at-bats, the data strongly dominates the prior, making it nearly certain that Williams' true hitting ability was higher under this model.


== b.

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Define Posterior Parameters based on Table 1 and Priors
a_post_w <- 50 + 2654
b_post_w <- 120 + (7706 - 2654)
a_post_d <- 50 + 2214
b_post_d <- 120 + (6821 - 2214)

# Monte Carlo Simulation
theta_w_samples <- rbeta(n_sim, a_post_w, b_post_w)
theta_d_samples <- rbeta(n_sim, a_post_d, b_post_d)

# Calculate the difference (Williams - DiMaggio)
diff_samples <- theta_w_samples - theta_d_samples

# 95% Posterior Credible Interval
ci_diff <- quantile(diff_samples, probs = c(0.025, 0.975))", lang: "r")
  )


The 95% posterior probability interval for the increase in the hitting success proportion for Williams over DiMaggio is [``0.0043``, ``0.0346``]. Since the entire interval is above zero, we can be at least 95% confident that Ted Williams had a higher "true proportion" of hits than Joe DiMaggio under this model.


== c. 

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Prior Difference
prior_w <- rbeta(n_sim, 50, 120)
prior_d <- rbeta(n_sim, 50, 120)
prior_diff <- prior_w - prior_d

# Posterior Difference
# a_post_w = 2704, b_post_w = 5172
# a_post_d = 2264, b_post_d = 4727
theta_w_samples <- rbeta(n_sim, 2704, 5172)
theta_d_samples <- rbeta(n_sim, 2264, 4727)
post_diff <- theta_w_samples - theta_d_samples

# Plotting the densities
plot(density(post_diff), 
     main = \"Prior vs Posterior Density of Difference in Hitting (Williams - DiMaggio)\", 
     xlab = expression(theta[W] - theta[D]), 
     ylab = \"Density\", 
     col = \"black\", 
     lwd = 2, 
     xlim = c(-0.25, 0.25))

# Add prior density in gray
lines(density(prior_diff), col = \"gray\", lwd = 2)

# Add a legend
legend(\"topright\", 
       legend = c(\"Posterior Difference\", \"Prior Difference\"), 
       col = c(\"black\", \"gray\"), 
       lty = 1, 
       lwd = 2)

# Add a vertical line at 0
abline(v = 0, lty = 2, col = \"red\")", lang: "r")
  )#align(center, image("figure/hw/unnamed-chunk-7-1.png", width: 80%))


== d. 

#block(
    fill: luma(240), 
    inset: 8pt, 
    radius: 4pt, 
    width: 100%, 
    raw("# Home Run Data
hr_w <- 521; ab_w <- 7706
hr_d <- 361; ab_d <- 6821

# Prior parameters for HR
a_hr_prior <- 20
b_hr_prior <- 500

# Posterior parameters
a_post_w_hr <- a_hr_prior + hr_w
b_post_w_hr <- b_hr_prior + (ab_w - hr_w)

a_post_d_hr <- a_hr_prior + hr_d
b_post_d_hr <- b_hr_prior + (ab_d - hr_d)

# Monte Carlo Simulation
theta_w_hr_samples <- rbeta(n_sim, a_post_w_hr, b_post_w_hr)
theta_d_hr_samples <- rbeta(n_sim, a_post_d_hr, b_post_d_hr)

# Probability Williams is better at hitting HRs
prob_w_better_hr <- mean(theta_w_hr_samples > theta_d_hr_samples)", lang: "r")
  )

Based on the career statistics and the $Beta(20, 500)$ prior, the posterior probability that Ted Williams was a better home-run hitter than Joe DiMaggio is ``0.9999``. Similar to the hitting analysis, the difference in home-run production is statistically overwhelming, leading to a near-certainty that Williams' true home-run rate was higher.


== e. 

Based on the statistical analysis conducted in the previous four parts, the fan should conclude that Ted Williams was the superior hitter compared to Joe DiMaggio in terms of both hitting frequency and power.

This conclusion is supported by several key findings:

*Superior Hitting Ability:* There is a 0.994 posterior probability that Williams had a higher "true proportion" of hits than DiMaggio.

*Significant Performance Gap:* The 95% credible interval for the difference in hitting success ($theta_W - theta_D$) is [0.0043, 0.0347]. Because this entire interval is above zero, we are at least 95% confident that Williams' success rate was higher

*Dominant Power Hitting:* The posterior probability that Williams was a better home-run hitter is approximately 0.9999, which represents a near-certainty that his true home-run rate exceeded DiMaggio's.

*Data Strength:* In both analyses, the sheer volume of career "at-bats" (over 6,000 for each player) strongly dominates the prior beliefs, meaning the conclusions are driven by the actual performance data rather than the fan's initial assumptions.

While both were exceptional players, the Bayesian model demonstrates that the difference in their career production is statistically overwhelming in favor of Ted Williams.


