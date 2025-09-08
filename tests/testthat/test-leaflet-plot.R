# tests/testthat/test-leaflet-plot.R
library(testthat)
library(leaflet)

test_that("leafletPlot creates leaflet map", {
  test_data <- data.frame(
    decimalLatitude = c(40.7128, 34.0522),
    decimalLongitude = c(-74.0060, -118.2437),
    locality = c("New York", "Los Angeles"),
    coordinateUncertaintyInMeters = c(100, 200),
    occurrenceStatus = c("present", "present"),
    basisOfRecord = c("observation", "specimen")
  )
  
  result <- leafletPlot(test_data)
  
  expect_s3_class(result, "leaflet")
  expect_s3_class(result, "htmlwidget")
})

test_that("leafletPlot handles single point", {
  single_point <- data.frame(
    decimalLatitude = 40.7128,
    decimalLongitude = -74.0060,
    locality = "New York",
    coordinateUncertaintyInMeters = 100,
    occurrenceStatus = "present",
    basisOfRecord = "observation"
  )
  
  result <- leafletPlot(single_point)
  expect_s3_class(result, "leaflet")
})
