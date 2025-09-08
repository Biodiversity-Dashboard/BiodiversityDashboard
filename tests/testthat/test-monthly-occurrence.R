# tests/testthat/test-monthly-occurrence.R
library(testthat)
library(dplyr)

test_that("monthlyOccurence returns correct monthly counts", {
  # Create test data with known dates
  test_data <- data.frame(
    eventDate = c("2023-01-15", "2023-01-20", "2023-02-10", "2023-03-05"),
    species = c("A", "B", "C", "D")
  )
  
  result <- monthlyOccurence(test_data)
  
  expect_s3_class(result, "data.frame")
  expect_true("event_month" %in% colnames(result))
  expect_true("n" %in% colnames(result))
  expect_equal(nrow(result), 3) # Jan, Feb, Mar
})

test_that("monthlyOccurence handles empty data", {
  empty_data <- data.frame(eventDate = character(0))
  
  expect_message(
    result <- monthlyOccurence(empty_data),
    "please enter non-null data"
  )
})

test_that("monthlyOccurence handles invalid date formats", {
  bad_data <- data.frame(eventDate = c("not-a-date", "also-invalid"))
  
  expect_message(
    result <- monthlyOccurence(bad_data),
    "please enter non-null data"
  )
})

test_that("monthlyOccurence sorts months chronologically", {
  test_data <- data.frame(
    eventDate = c("2023-12-01", "2023-01-01", "2023-06-01")
  )
  
  result <- monthlyOccurence(test_data)
  
  # Should be ordered January, June, December
  expect_equal(result$event_month[1], "January")
  expect_equal(result$event_month[2], "June")
  expect_equal(result$event_month[3], "December")
})
