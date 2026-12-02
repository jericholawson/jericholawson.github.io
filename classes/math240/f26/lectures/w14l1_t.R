## MATH 240
## Fall 2026
## T-Tests in R

# Libraries
library(tidyverse)
library(openintro)
library(infer)
library(skimr)

# Looking at viriginica and setosa species
iris2 <- iris[iris$Species != "versicolor",]

# Suppose we want to look to see if there is a difference in sepal.length between the two groups
t.test(iris2$Sepal.Length ~ iris2$Species, conf.level = 0.95)

# Visualization of the two groups
ggplot(aes(x = Species, y = Sepal.Length), data = iris2) + geom_boxplot() +
  xlab("Species") + ylab("Sepal Length")

# Summary
iris2 |> group_by(Species) |> summarize(count = n())

# Calculating test statistic
iris2 |>
  specify(Sepal.Length ~ Species) |>
  calculate(stat = "diff in means", order = c("setosa", "virginica"))

# Bootstrapping when dealing with two groups
boot_dist <- iris2 |>
  specify(Sepal.Length ~ Species) |>                          # specifies response and groups
  hypothesize(null = "independence") |>                       # specifies null
  generate(reps = 1000, type = "bootstrap") |>                # generates distribution (bootstrap, permute)
  calculate(stat = "diff in means", order = c("setosa", "virginica"))   # calculates test

# Finding confidence interval and shading CI (when using bootstrap)
ci <- boot_dist |> get_ci(0.95)
boot_dist |> visualize() + shade_ci(ci)
