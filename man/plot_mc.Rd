\name{plot_mc}
\alias{plot_mc}
\title{Plot Monte Carlo convergence}
\description{Plot Monte Carlo convergence.}
\usage{plot_mc(x, metric = c("rmse", "mae", "variance", "bias", "mean_elapsed"), log_x = TRUE)}
\arguments{
\item{x}{mc_convergence output.}\item{metric}{Metric to plot.}\item{log_x}{Use log x-axis.}
}
\value{Invisibly returns x and draws a base graphics plot.}
\examples{
plot_mc(mc_convergence(function(x) x^2, c(100,500), 1/3, reps=20, seed=42))
}
