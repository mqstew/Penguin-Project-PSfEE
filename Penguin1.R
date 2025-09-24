## clean
rm(list=ls())
library(tidyverse)
#library()
penguin_data <- read.table("data/penguin_data.txt", sep="", header=T)
## regressions
model1 <- lm(body_mass_g ~ flipper_length_mm, data=penguin_data)
summary(model1)
## graph
ggplot(penguin_data, aes(x=flipper_length_mm, y=body_mass_g, colour=species)) + 
  geom_point() + stat_smooth(method="lm")
## saves last plot that was run
ggsave("figs/1_flipper_bodymass_regression.png")

## subset the data
penguins_female <- subset(penguin_data, sex=="female")
penguins_male <- subset(penguin_data, sex=="male")
## saving the designated data
write_tsv(penguins_female, "results/1_penguin_female_only.txt")

## comment
