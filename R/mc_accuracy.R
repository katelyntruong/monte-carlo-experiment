#' Summarize repeated Monte Carlo estimates against a known answer
#'
#' @param estimates Finite numeric vector of independent replicate estimates.
#' @param truth Finite scalar reference value.
#' @return Named numeric vector of bias, variance, RMSE, mean absolute error,
#'   and mean estimate. Variance is NA for one replicate.
#' @examples
#' mc_accuracy(c(0.3, 0.34, 0.35), truth = 1 / 3)
#' @export
mc_accuracy <- function(estimates, truth) {
  if (!is.numeric(estimates) || length(estimates) < 1L ||
      any(!is.finite(estimates)))
    stop("estimates must be a nonempty finite numeric vector.", call. = FALSE)
  if (!is.numeric(truth) || length(truth) != 1L || !is.finite(truth))
    stop("truth must be one finite numeric value.", call. = FALSE)
  error <- estimates - truth
  c(mean_estimate = mean(estimates),
    bias = mean(error),
    variance = if (length(estimates) > 1L) stats::var(estimates) else NA_real_,
    rmse = sqrt(mean(error^2)),
    mae = mean(abs(error)))
}
