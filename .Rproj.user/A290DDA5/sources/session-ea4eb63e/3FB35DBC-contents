# mcAccuracy

An R package to study how increasing random draws changes Monte Carlo
integration accuracy and runtime. Created for STAT 8670 (Fall 2026).

## Installation

From the parent directory of `mcAccuracy`:

```r
install.packages("mcAccuracy", repos = NULL, type = "source")
library(mcAccuracy)
```

Alternatively, install with `devtools::install("mcAccuracy")`.

## Quick start

```r
library(mcAccuracy)
set.seed(42)
mc_integrate(function(x) x^2, n = 10000)
study <- mc_convergence(function(x) x^2,
                        n_values = c(100, 500, 1000, 5000, 10000),
                        truth = 1/3, reps = 200, seed = 42)
print(study)
plot_mc(study, "rmse")
```

## Statistical approach

For U_i independently Uniform(0,1), the integral of f from a to b is
estimated by (b-a) * mean(f(a+(b-a)*U_i)). Standard Monte Carlo RMSE is
typically proportional to N^(-1/2). The antithetic method averages
f(a+(b-a)*U) and f(a+(b-a)*(1-U)) using N/2 independent pairs, for
N total integrand evaluations. It is not guaranteed to outperform
ordinary Monte Carlo for every function.

The `se` returned by `mc_integrate` estimates the standard error of
the estimator; `rmse` from `mc_convergence` measures repeated-simulation
error against the known true integral.

## Reproduce report experiments

From the package root:

```r
install.packages(".", repos = NULL, type = "source")
source("inst/experiments/run_experiments.R")
```

This writes CSV results and PNG figures into `results/`.
The default experiment is intentionally moderate; increase `reps`
in the script for the final report. Timings vary by machine.

## Tests and checks

Install suggested packages (`testthat`, `knitr`, `rmarkdown`) then run:

```r
testthat::test_local(".")
```

From a terminal with R installed:

```sh
R CMD build mcAccuracy
R CMD check mcAccuracy_0.1.0.tar.gz
```

Keep the check log and record R version, operating system and package
commit/tag in the report.

## Example and dependencies

See `vignettes/monte-carlo-accuracy.Rmd` for a reproducible walkthrough.
The core functions use only base R and recommended R packages (`stats`,
`graphics`); `testthat`, `knitr`, and `rmarkdown` are suggested for
tests and the vignette.

## Contributors and license

Katelyn Truong and Zhe Zhong. MIT License.
The package implements the standard uniform Monte Carlo estimator and
antithetic pairing; no external code was copied.
Please verify the author email in DESCRIPTION before publishing.
