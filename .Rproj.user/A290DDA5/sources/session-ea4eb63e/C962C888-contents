# Run from the package root after installing mcAccuracy.
library(mcAccuracy)
dir.create("results", showWarnings = FALSE)
reps <- 300L
n_values <- c(100L, 500L, 1000L, 5000L, 10000L)
cases <- list(
  polynomial = list(f = function(x) x^2, truth = 1/3),
  exponential = list(f = function(x) exp(-x^2),
                     truth = stats::integrate(function(x) exp(-x^2), 0, 1)$value),
  oscillating = list(f = function(x) sin(10*x),
                     truth = (1-cos(10))/10)
)
all_results <- list()
idx <- 0L
for (case_name in names(cases)) {
  case <- cases[[case_name]]
  for (method in c("standard", "antithetic")) {
    idx <- idx + 1L
    x <- mc_convergence(case$f, n_values, case$truth,
                        reps = reps, method = method, seed = 2026 + idx)
    x$case <- case_name
    all_results[[idx]] <- x
  }
}
results <- do.call(rbind, all_results)
utils::write.csv(results, "results/monte_carlo_results.csv", row.names = FALSE)

for (case_name in names(cases)) {
  sub <- results[results$case == case_name, ]
  png(filename = paste0("results/", case_name, "_rmse.png"),
      width = 900, height = 650)
  ylim <- range(sub$rmse)
  graphics::plot(NA, xlim = range(n_values), ylim = ylim, log = "xy",
                 xlab = "Number of function evaluations (N)",
                 ylab = "Empirical RMSE",
                 main = paste("Monte Carlo accuracy:", case_name))
  for (method in c("standard", "antithetic")) {
    z <- sub[sub$method == method, ]
    graphics::lines(z$n, z$rmse, type = "b", pch = if (method == "standard") 16 else 17,
                    lty = if (method == "standard") 1 else 2)
  }
  graphics::legend("topright", legend = c("Standard", "Antithetic"),
                   pch = c(16,17), lty = c(1,2), bty = "n")
  grDevices::dev.off()
}
print(results)
cat("R version:", R.version.string, "\n")
cat("Platform:", R.version$platform, "\n")
