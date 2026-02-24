packages <- c("dplyr", "fable", "tsibble", "lubridate", "distributional", "feasts")

to_install <- packages[!packages %in% installed.packages()[, "Package"]]

if (length(to_install) > 0) {
  message("Installing: ", paste(to_install, collapse = ", "))
  install.packages(to_install, repos = "https://cloud.r-project.org")
} else {
  message("All packages already installed.")
}
