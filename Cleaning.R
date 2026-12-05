library(tidyverse)
library(devtools)
library(roxygen2)
library(testthat)
library(usethis)

Weather <- read.csv("data-raw/Pulliam_Airport_Weather_Station.csv", stringsAsFactors = FALSE)

Flagstaff_Weather <- Weather[, c("STATION", "DATE", "TMAX", "TMIN", "PRCP", "SNOW", "SNWD")]

Flagstaff_Weather$DATE <- as.Date(Flagstaff_Weather$DATE, format = "%Y-%m-%d")

usethis ::use_data(Flagstaff_Weather, overwrite = TRUE)

# filter the data set down to only the time frame between 2015 and 2019
Flagstaff_Weather <- Flagstaff_Weather %>%
  filter(DATE >= as.Date("2015-01-01") & DATE <= as.Date("2019-12-31"))
