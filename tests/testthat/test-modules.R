# tests/testthat/test-modules.R
library(testthat)
library(shiny)

test_that("mod01_loadInputs_server updates inputList correctly", {
  # Mock data for testing
  mock_data <- data.frame(
    scientificName = c("Felis catus", "Canis lupus"),
    vernacularName = c("Cat", "Wolf")
  )
  
  # Mock load_bd_data
  assignInNamespace("load_bd_data", function() mock_data, "BiodiversityDashboard")
  
  testServer(mod01_loadInputs_server, args = list(inputList = reactiveValues()), {
    # Test radio button update
    session$setInputs(search_byName = "Vernacular Name")
    expect_equal(inputList$radioBtn_searchByName, "Vernacular Name")
    
    # Test vernacular name selection
    session$setInputs(ver_name = "Cat")
    expect_equal(inputList$searchByVerOrSciName, "Cat")
  })
})
