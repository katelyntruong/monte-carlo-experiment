\name{mc_integrate}
\alias{mc_integrate}
\title{Estimate an integral by Monte Carlo sampling}
\description{Estimate an integral by Monte Carlo sampling.}
\usage{mc_integrate(f, n, lower = 0, upper = 1, method = c("standard", "antithetic"))}
\arguments{
\item{f}{Vectorized numeric integrand.}\item{n}{Number of function evaluations, integer at least 2; even for antithetic.}\item{lower, upper}{Finite integration bounds, lower less than upper.}\item{method}{Standard or antithetic uniform sampling.}
}
\value{List with estimate, Monte Carlo standard error, n, method, bounds, and elapsed time.}
\examples{
mc_integrate(function(x) x^2, 10000)
}
