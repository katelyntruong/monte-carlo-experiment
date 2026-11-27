#' Estimate a definite integral by Monte Carlo sampling
#'
#' Draws independent uniform samples over [lower, upper], or uses antithetic
#' pairs U and 1-U. The integrand must be vectorized and return one finite
#' numeric value for each input.
#'
#' @param f Vectorized function to integrate.
#' @param n Positive integer number of function evaluations (draws).
#' @param lower,upper Finite scalar integration bounds, lower < upper.
#' @param method Either "standard" or "antithetic".
#' @return An object of class `mc_integral` with estimate, standard error,
#'   sample size, method and elapsed time in seconds.
#' @examples
#' set.seed(42)
#' mc_integrate(function(x) x^2, n = 10000)
#' @export
mc_integrate <- function(f, n, lower = 0, upper = 1,
                         method = c("standard", "antithetic")) {
  method <- match.arg(method)
  if (!is.function(f)) stop("f must be a function.", call. = FALSE)
  if (!is.numeric(n) || length(n) != 1L || is.na(n) ||
      !is.finite(n) || n < 2 || n != floor(n))
    stop("n must be an integer >= 2.", call. = FALSE)
  if (!is.numeric(lower) || length(lower) != 1L || !is.finite(lower) ||
      !is.numeric(upper) || length(upper) != 1L || !is.finite(upper) ||
      lower >= upper)
    stop("Bounds must be finite scalars with lower < upper.", call. = FALSE)
  if (method == "antithetic" && n %% 2 != 0)
    stop("n must be even for antithetic sampling.", call. = FALSE)

  start <- proc.time()[["elapsed"]]
  width <- upper - lower
  if (method == "standard") {
    u <- stats::runif(n)
    values <- f(lower + width * u)
    if (!is.numeric(values) || length(values) != n ||
        any(!is.finite(values)))
      stop("f must return n finite numeric values.", call. = FALSE)
    estimate <- width * mean(values)
    se <- width * stats::sd(values) / sqrt(n)
  } else {
    u <- stats::runif(n / 2)
    v1 <- f(lower + width * u)
    v2 <- f(lower + width * (1 - u))
    if (!is.numeric(v1) || !is.numeric(v2) ||
        length(v1) != n / 2 || length(v2) != n / 2 ||
        any(!is.finite(v1)) || any(!is.finite(v2)))
      stop("f must return finite numeric values for every draw.", call. = FALSE)
    pairs <- (v1 + v2) / 2
    estimate <- width * mean(pairs)
    # Paired observations are independent; within-pair evaluations are not.
    se <- width * stats::sd(pairs) / sqrt(n / 2)
  }
  elapsed <- proc.time()[["elapsed"]] - start
  structure(list(estimate = estimate, se = se, n = as.integer(n),
                 method = method, lower = lower, upper = upper,
                 elapsed = elapsed), class = "mc_integral")
}

#' @export
print.mc_integral <- function(x, ...) {
  cat(sprintf("Monte Carlo integral: %.8f (MC SE %.8f)\n",
              x$estimate, x$se))
  cat(sprintf("Method: %s | Evaluations: %d | Time: %.5fs\n",
              x$method, x$n, x$elapsed))
  invisible(x)
}
