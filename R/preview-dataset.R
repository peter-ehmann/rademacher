library(dplyr)
library(gt)

preview_dataset <- function(simulated_data) {

  ########### >>> FOR DEBUGGING ONLY <<< ############

  if (FALSE) {

    simulated_data <- tar_read(simulate_dataset_)

  }

  ############ >>> FOR DEBUGGING ONLY <<< ############

  df <- simulated_data |>
    select(y, x1:x10) |>
    head(10) |>
    gt() |>
    tab_header(
      title = md("**Simulated Dataset**")
    ) |>
    tab_options(quarto.disable_processing = TRUE)

  return(df)

}