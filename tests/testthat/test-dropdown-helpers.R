# tests/testthat/test-dropdown-helpers.R
library(testthat)
library(shiny)

test_that("dropdownBasedOnRadioBtn returns correct selectizeInput", {
  # Test vernacular name selection
  result1 <- dropdownBasedOnRadioBtn(
    radioBtn_search_byName = "Vernacular Name",
    radioBtn_search_byNameID = "Vernacular Name",
    id1 = "ver_input", label1 = "Vernacular",
    choices1 = c("Cat", "Dog"),
    id2 = "sci_input", label2 = "Scientific",
    choices2 = c("Felis catus", "Canis lupus")
  )
  
  expect_s3_class(result1, "shiny.tag")
  expect_equal(result1$attribs$id, "ver_input")
  
  # Test scientific name selection
  result2 <- dropdownBasedOnRadioBtn(
    radioBtn_search_byName = "Scientific Name",
    radioBtn_search_byNameID = "Vernacular Name",
    id1 = "ver_input", label1 = "Vernacular",
    choices1 = c("Cat", "Dog"),
    id2 = "sci_input", label2 = "Scientific", 
    choices2 = c("Felis catus", "Canis lupus")
  )
  
  expect_s3_class(result2, "shiny.tag")
  expect_equal(result2$attribs$id, "sci_input")
})
