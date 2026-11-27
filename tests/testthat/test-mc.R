test_that("known polynomial integral is estimated accurately", {
  set.seed(123)
  ans <- mc_integrate(function(x) x^2, 100000)
  expect_lt(abs(ans$estimate - 1/3), 0.01)
  expect_true(ans$se > 0)
  expect_equal(ans$n, 100000L)
})

test_that("constant integrand is exact and has zero MC SE", {
  ans <- mc_integrate(function(x) rep(5, length(x)), 100, -2, 3)
  expect_equal(ans$estimate, 25)
  expect_equal(ans$se, 0)
})

test_that("antithetic linear integrand is exact", {
  ans <- mc_integrate(function(x) x, 200, method = "antithetic")
  expect_equal(ans$estimate, 0.5, tolerance = 1e-12)
  expect_lt(ans$se, 1e-12)
})

test_that("convergence is reproducible for a fixed seed", {
  a <- mc_convergence(function(x) x^2, c(100, 500), 1/3,
                      reps = 10, seed = 11)
  b <- mc_convergence(function(x) x^2, c(100, 500), 1/3,
                      reps = 10, seed = 11)
  expect_equal(a$rmse, b$rmse)
  expect_equal(a$bias, b$bias)
  expect_true(all(a$rmse >= 0))
})

test_that("invalid inputs are rejected", {
  expect_error(mc_integrate(1, 100), "function")
  expect_error(mc_integrate(function(x) x, 1), "integer")
  expect_error(mc_integrate(function(x) x, 3, method = "antithetic"), "even")
  expect_error(mc_integrate(function(x) NaN, 10), "finite")
  expect_error(mc_integrate(function(x) x, 10, 1, 0), "Bounds")
  expect_error(mc_convergence(function(x) x, c(10, 10), 0.5), "distinct")
  expect_error(mc_accuracy(numeric(), 0), "nonempty")
})
