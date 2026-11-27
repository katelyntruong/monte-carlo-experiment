\name{mc_convergence}
\alias{mc_convergence}
\title{Study convergence over sample sizes}
\description{Study convergence over sample sizes.}
\usage{mc_convergence(f, n_values, truth, reps = 100, lower = 0, upper = 1, method = c("standard", "antithetic"), seed = NULL)}
\arguments{
\item{f}{Vectorized integrand.}\item{n_values}{Distinct integer sample sizes.}\item{truth}{Known integral.}\item{reps}{Replications per sample size.}\item{lower, upper}{Integration bounds.}\item{method}{Sampling method.}\item{seed}{Optional random seed.}
}
\value{Data frame of sample sizes, empirical accuracy metrics and mean elapsed time.}
\examples{
mc_convergence(function(x) x^2, c(100, 500), 1/3, reps = 20, seed = 42)
}
