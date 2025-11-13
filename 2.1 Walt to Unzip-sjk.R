library(R.utils)

install.packages('tidyverse')

library(tidyverse)

walk()

myzipfile <- list.files(path = 'zip files/', pattern = 'gz', full.names = T)

# rm() will remove files/values from your working Environment
rm(i)

walk(.x = myzipfile,.f = gunzip, remove = F)

# lets say one of the zip files has already been unzipped, add
# "safely" around the gunzip

walk(.x = myzipfile,.f = safely(gunzip), remove = F)

