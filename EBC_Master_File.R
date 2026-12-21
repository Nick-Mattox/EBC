# =============================================================================

# Purpose:
#   Apply EBC scoring functions and merge datasets. This is specifically for EBC 
#   data processed with different machines and software versions. 
#
# Author: Nick Mattox
# Last update: 10/4/2024 (added comments for public upload)
# =============================================================================

# load in libraries -------------------------------------------------------

library(tidyverse)
library(lme4)
library(rstatix)
library(ggpubr)


# load in functions -------------------------------------------------------

source("EBC_functions.R")


# get folder working directory --------------------------------------------

## set working directory to external shared drive with other files

setwd("Y:/Path/to/File")


# create file list for csv-----------------------------------------------------
file_list_1 <- list.files(path = ".", "scored).csv")

lst_1 <- vector("list", length(file_list_1))

for (i in 1:length(file_list_1)) {
  lst_1[[i]] <- read.csv(file_list_1[i])
}

## apply function to file list for csv 

EBC_master_file <- lapply(lst_1, EBC_function_v6) %>%
  bind_rows()

# create file list for txt ------------------------------------------------
file_list_2 <- list.files(path = ".", "scored).txt")

lst_2 <- vector("list", length(file_list_2))

for (i in 1:length(file_list_2)) {
  lst_2[[i]] <- read.delim(file_list_2[i])
}

## apply function for file list for txt
EBC_text_file <- lapply(lst_2, EBC_function_v5) %>%
  bind_rows()

# join text and csv -------------------------------------------------------

EBC_master_file <- EBC_master_file %>%
  full_join(EBC_text_file)


# save data frame as csv --------------------------------------------------

# write.csv(EBC_master_file, "output path")