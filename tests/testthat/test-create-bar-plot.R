# tests/testthat/test-create-bar-plot.R
library(testthat)
library(echarts4r)

test_that("create_bar_plot returns echarts4r object", {
  test_data <- data.frame(
    event_month = c("January", "February", "March"),
    n = c(10, 15, 8)
  )
  
  result <- create_bar_plot(
    data = test_data,
    xaxisLabel = "Month",
    yaxisLabel = "Count", 
    title = "Test Plot",
    flg_darkMode = FALSE
  )
  
  expect_s3_class(result, "echarts4r")
  expect_s3_class(result, "htmlwidget")
})

test_that("create_bar_plot handles dark mode", {
  test_data <- data.frame(
    event_month = c("January", "February"),
    n = c(5, 10)
  )
  
  light_plot <- create_bar_plot(
    data = test_data,
    xaxisLabel = "Month",
    yaxisLabel = "Count",
    title = "Light Mode",
    flg_darkMode = FALSE
  )
  
  dark_plot <- create_bar_plot(
    data = test_data,
    xaxisLabel = "Month", 
    yaxisLabel = "Count",
    title = "Dark Mode",
    flg_darkMode = TRUE
  )
  
  expect_s3_class(light_plot, "echarts4r")
  expect_s3_class(dark_plot, "echarts4r")
})
