# Created by use_targets().
# Follow the comments below to fill in this target script.
# Then follow the manual to check and run the pipeline:
#   https://books.ropensci.org/targets/walkthrough.html#inspect-the-pipeline

# Load packages required to define the pipeline
library(quarto)
library(qs2)
library(targets)
library(tarchetypes)

# Set target options
tar_option_set(format = "qs")

# Set a global pipeline seed (defaults to 0 if omitted)
tar_option_set(seed = 123)

# source helper functions in R/
tar_source()

# Replace the target list below with your own:
list(
  tar_target(
    name = simulate_dataset_,
    command = simulate_dataset()
  ),
  tar_target(
    name = preview_dataset_,
    command = preview_dataset(simulate_dataset_)
  ),
  tar_quarto(
    name = quarto_report_,
    path = "index.qmd"
  )
)
