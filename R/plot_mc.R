#' Plot convergence metrics using base R
#'
#' @param x Output of mc_convergence().
#' @param metric One of "rmse", "mae", "variance", "bias", "mean_elapsed".
#' @param log_x Whether to use a log scale for sample size.
#' @return Invisibly returns x; draws a base R plot.
#' @examples
#' result <- mc_convergence(function(x) x^2, c(100, 500), 1/3,
#'                          reps = 20, seed = 42)
#' plot_mc(result)
#' @export
plot_mc <- function(x, metric = c("rmse", "mae", "variance",
                                  "bias", "mean_elapsed"),
                    log_x = TRUE) {
  if (!inherits(x, "mc_convergence"))
    stop("x must be returned by mc_convergence().", call. = FALSE)
  metric <- match.arg(metric)
  o <- order(x$n)
  graphics::plot(x$n[o], x[[metric]][o], type = "b", pch = 19,
                 log = if (log_x) "x" else "",
                 xlab = "Number of function evaluations (N)",
                 ylab = metric,
                 main = paste("Monte Carlo convergence:", metric))
  invisible(x)
}
