#' Summarize a numeric vector
#'
#' Computes basic location and spread metrics for a numeric vector after
#' removing missing values when requested.
#'
#' @param x A numeric vector.
#' @param na.rm Logical indicating whether missing values should be removed
#'   before computation. Defaults to `TRUE`.
#' @return A named numeric vector containing the `mean`, `median`, and `sd`.
#' @examples
#' quick_summary(mtcars$mpg)
#' quick_summary(c(10, 20, NA, 30), na.rm = TRUE)
#' @export
quick_summary <- function(x, na.rm = TRUE) {
  if (!is.numeric(x)) {
    stop("`x` must be a numeric vector.", call. = FALSE)
  }
  if (!is.logical(na.rm) || length(na.rm) != 1L || is.na(na.rm)) {
    stop("`na.rm` must be a single non-missing logical value.", call. = FALSE)
  }

  c(
    mean = mean(x, na.rm = na.rm),
    median = stats::median(x, na.rm = na.rm),
    sd = stats::sd(x, na.rm = na.rm)
  )
}
