#' Create an S3 summary_report object
#'
#' Constructs a `summary_report` object from a numeric vector and an optional
#' label so it can be formatted with `print()` and `summary()`.
#'
#' @param x A numeric vector.
#' @param label Optional character label describing the variable. Defaults to
#'   the deparsed name of `x`.
#' @param na.rm Logical passed to [quick_summary()]. Defaults to `TRUE`.
#' @return An object of class `"summary_report"`.
#' @examples
#' rep_obj <- as_summary_report(mtcars$mpg, label = "Miles Per Gallon")
#' print(rep_obj)
#' summary(rep_obj)
#' @export
as_summary_report <- function(x, label = NULL, na.rm = TRUE) {
  if (!is.numeric(x)) {
    stop("`x` must be a numeric vector.", call. = FALSE)
  }
  if (is.null(label)) {
    label <- paste(deparse(substitute(x)), collapse = " ")
  }
  if (!is.character(label) || length(label) != 1L || !nzchar(label)) {
    stop("`label` must be a non-empty character string.", call. = FALSE)
  }

  stats_vec <- quick_summary(x, na.rm = na.rm)
  n_total <- length(x)
  n_missing <- sum(is.na(x))

  structure(
    list(
      label = label,
      stats = stats_vec,
      n_total = n_total,
      n_missing = n_missing
    ),
    class = "summary_report"
  )
}

#' Print a summary_report object
#'
#' @param x An object of class `"summary_report"`.
#' @param digits Number of decimal places to display. Defaults to 2.
#' @param ... Additional arguments (unused).
#' @return Invisibly returns `x`.
#' @export
print.summary_report <- function(x, digits = 2, ...) {
  cat("Summary Report:", x$label, "\n")
  cat("  Mean  :", round(x$stats[["mean"]], digits = digits), "\n")
  cat("  Median:", round(x$stats[["median"]], digits = digits), "\n")
  cat("  SD    :", round(x$stats[["sd"]], digits = digits), "\n")
  invisible(x)
}

#' Summarize a summary_report object
#'
#' @param object An object of class `"summary_report"`.
#' @param ... Additional arguments (unused).
#' @return A list containing the label, summary statistics, and observation counts.
#' @export
summary.summary_report <- function(object, ...) {
  out <- list(
    label = object$label,
    n_total = object$n_total,
    n_valid = object$n_total - object$n_missing,
    n_missing = object$n_missing,
    stats = object$stats
  )
  class(out) <- "summary.summary_report"
  out
}

