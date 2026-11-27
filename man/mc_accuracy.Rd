\name{mc_accuracy}
\alias{mc_accuracy}
\title{Summarize repeated Monte Carlo estimates}
\description{Summarize repeated Monte Carlo estimates.}
\usage{mc_accuracy(estimates, truth)}
\arguments{
\item{estimates}{Finite numeric replicate estimates.}\item{truth}{Finite reference value.}
}
\value{Named vector containing mean_estimate, bias, variance, rmse, and mae.}
\examples{
mc_accuracy(c(0.3, 0.34, 0.35), 1/3)
}
