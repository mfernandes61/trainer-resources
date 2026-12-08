# Raincloud plots using ggrain

# install.packages("ggrain")

library(tidyverse)
library(ggrain)

# Raincloud plots offer a way to display point spread,
# data distribution and summary statistics in one
# A combined scatter, boxplot & violin plot

# NB ggrain vignette : https://www.njudd.com/raincloud-ggrain/

# Raincloud per group (I am using R's built-in iris dataset)
ggplot(iris, aes(x = Species, y = Sepal.Length, fill = 	Species)) +
  geom_rain(rain.side = 'l')

# With the different groups overlapped
ggplot(iris, aes(x = 1, y = Sepal.Length, fill = Species)) +
  geom_rain(alpha = .5)

# With the different groups overlapped & horizontal clouds
ggplot(iris, aes(x = 1, y = Sepal.Length, fill = Species)) +
  geom_rain(alpha = .5) + coord_flip()

