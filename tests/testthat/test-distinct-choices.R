# tests/testthat/test-distinct-choices.R
library(testthat)

# Mock the load_bd_data function for testing
mock_bd_data <- function() {
  data.frame(
    scientificName = c("Felis catus", "Canis lupus", "Felis catus"),
    vernacularName = c("Cat", "Wolf", "House Cat")
  )
}

# You'll need to temporarily replace load_bd_data during tests
test_that("DistinctChoices returns unique scientific names for vernacular", {
  # Mock load_bd_data
  original_fun <- load_bd_data
  assignInNamespace("load_bd_data", mock_bd_data, "BiodiversityDashboard")
  
  result <- DistinctChoices(
    filteredNameID = "Cat",
    searchColumnName = "vernacularName", 
    selectedColumnName = "scientificName"
  )
  
  expect_type(result, "character")
  expect_equal(result, "Felis catus")
  
  # Restore original function
  assignInNamespace("load_bd_data", original_fun, "BiodiversityDashboard")
})
