library(testthat)
library(monpackage)

test_that("has_engine returns logical", {
  expect_type(has_engine(), "logical")
})

test_that("get_engine stops if engine missing", {
  skip_if(has_engine(), "Engine present, skipping")
  expect_error(get_engine(), "Engine not found")
})
