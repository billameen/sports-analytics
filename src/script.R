# Author: Bill Ameen
# Date: 2026-02-02
# Description: Creates a dummy variable indicating whether the two teams playing against each other are in the same Division. 

# Script
library(tidyverse)
library(dplyr)
library(readxl)



# Path to data file
# EDIT THIS PATH to match your data location
data_file = "../data/hockey/gp_b2b.xlsx"



# Read data
df <- read_excel(data_file)



# Define Division Mappings
divisions <- tibble(
  team = c(
    # Atlantic
    "BOS", "BUF", "DET", "FLA", "MTL", "OTT", "TBL", "TOR",
    # Metropolitan
    "CAR", "CBJ", "NJD", "NYI", "NYR", "PHI", "PIT", "WSH",
    # Central
    "CHI", "COL", "DAL", "MIN", "NSH", "STL", "UTA", "WPG",
    # Pacific
    "ANA", "CGY", "EDM", "LAK", "SJS", "SEA", "VAN", "VGK"
  ),
  division = c(
    rep("Atlantic", 8),
    rep("Metropolitan", 8),
    rep("Central", 8),
    rep("Pacific", 8)
  )
)

# Join division info for both teams
df <- df %>%
  left_join(divisions, by = c("goalieteam" = "team")) %>%
  rename(div_goalie = division) %>%
  left_join(divisions, by = c("oppteam" = "team")) %>%
  rename(div_opp = division)

# Create dummy variable
df <- df %>%
  mutate(same_division = if_else(div_goalie == div_opp, 1, 0))

