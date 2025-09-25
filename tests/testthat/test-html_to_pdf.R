test_that("html_to_pdf fails gracefully without engine", {
  skip_if(has_engine(), "Engine present, skipping")
  expect_error(html_to_pdf("<h1>Test</h1>"), "Engine not found")
})
