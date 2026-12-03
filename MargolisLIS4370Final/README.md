
# statpulse

<!-- badges: start -->
<!-- badges: end -->

The goal of statpulse is to ...

## Installation

You can install the development version of statpulse like so:

``` r
# install.packages("devtools")
devtools::install_github("AdamM-at-USF/statpulse")```

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(statpulse)
quick_summary(sample_scores$quiz_score)

rep_obj <- as_summary_report(sample_scores$quiz_score, label = "Quiz Scores")
print(rep_obj)
```

No Generative AI was used in the completion of this assignment.

