# Install required development packages if not already installed
install.packages(c("devtools", "usethis", "roxygen2", "testthat", "rmarkdown", "knitr"))

library(devtools)
library(usethis)
library(roxygen2)
library(testthat)

# Create package skeleton
usethis::create_package("~/statpulse")

# Configure license, dependencies, docs, vignette, and tests
usethis::use_mit_license("Adam Margolis")
usethis::use_package("stats", type = "Imports")
usethis::use_package("knitr", type = "Suggests")
usethis::use_package("rmarkdown", type = "Suggests")
usethis::use_readme_md()
usethis::use_vignette("introduction", title = "Getting Started with statpulse")
usethis::use_testthat()

# Generate Rd documentation and NAMESPACE from roxygen2 comments
devtools::document()

# Load package in memory and run R CMD check
devtools::load_all()
devtools::check()

# Install package locally
devtools::install()

# Initialize Git and push to GitHub
usethis::use_git()
usethis::use_github()
