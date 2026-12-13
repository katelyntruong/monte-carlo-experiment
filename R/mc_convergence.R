#' Evaluate Monte Carlo convergence across sample sizes
#'
#' Repeats the same integration problem at each sample size with fresh random
#' draws. Reports empirical bias, variance, RMSE, MAE, mean MC standard error,
#' and mean elapsed seconds per replicate. `seed` is applied once at the start.
#'
#' @param f Vectorized integrand.
#' @param n_values Vector of distinct integer sample sizes >= 2.
#' @param truth Finite scalar known integral value.
#' @param reps Number of independent repetitions, at least 2.
#' @param lower,upper Integration bounds.
#' @param method Sampling method, "standard" or "antithetic".
#' @param seed Optional nonnegative integer random seed.
#' @return An object of class `mc_convergence`, a data.frame with one row per
#'   sample size, including error and timing summaries.
#' @examples
#' ans <- mc_convergence(function(x) x^2, c(100, 500), 1/3,
#'                       reps = 20, seed = 42)
#' print(ans)
#' @export
mc_convergence <- function(f, 
                           n_values, 
                           truth, 
                           reps = 100,
                           lower = 0, 
                           upper = 1,
                           method = c("standard", "antithetic"),
                           seed = NULL) {
  method <- match.arg(method)
  if (!is.numeric(n_values) || !length(n_values) ||
      any(!is.finite(n_values)) || any(n_values < 2) ||
      any(n_values != floor(n_values)) || anyDuplicated(n_values))
    stop("n_values must contain distinct integers >= 2.", call. = FALSE)
  if (method == "antithetic" && any(n_values %% 2 != 0))
    stop("All n_values must be even for antithetic sampling.", call. = FALSE)
  if (!is.numeric(reps) || length(reps) != 1L || !is.finite(reps) ||
      reps < 2 || reps != floor(reps))
    stop("reps must be an integer >= 2.", call. = FALSE)
  if (!is.numeric(truth) || length(truth) != 1L || !is.finite(truth))
    stop("truth must be a finite scalar.", call. = FALSE)
  if (!is.null(seed)) {
    if (!is.numeric(seed) || length(seed) != 1L || !is.finite(seed) ||
        seed < 0 || seed != floor(seed) || seed > .Machine$integer.max)
      stop("seed must be a nonnegative integer.", call. = FALSE)
    set.seed(seed)
  }
  rows <- lapply(n_values, function(n) {
    estimates <- ses <- times <- numeric(reps)
    for (i in seq_len(reps)) {
      out <- mc_integrate(f, n, lower, upper, method)
      estimates[i] <- out$estimate
      ses[i] <- out$se
      times[i] <- out$elapsed
    }
    metrics <- mc_accuracy(estimates, truth)
    data.frame(n = n, method = method, reps = reps,
               mean_estimate = unname(metrics["mean_estimate"]),
               bias = unname(metrics["bias"]),
               variance = unname(metrics["variance"]),
               rmse = unname(metrics["rmse"]),
               mae = unname(metrics["mae"]),
               mean_mc_se = mean(ses), mean_elapsed = mean(times))
  })
  structure(do.call(rbind, rows), class = c("mc_convergence", "data.frame"))
}

#' @export
print.mc_convergence <- function(x, ...) {
  print.data.frame(x, row.names = FALSE, ...)
  invisible(x)
}
