# tests/testthat/test-error-handling.R
library(testthat)

test_that("functions handle NULL inputs gracefully", {
  expect_error(
    selected_bd_data(
      data = NULL,
      radio_btn_search_by_name = "test",
      radio_btn_search_by_name_id = "test", 
      search_by_ver_or_sci_name = "test",
      selected_by_ver_or_sci_name = "test"
    )
  )
})

test_that("functions handle empty strings", {
  test_data <- data.frame(
    vernacularName = character(0),
    scientificName = character(0)
  )
  
  result <- selected_bd_data(
    data = test_data,
    radio_btn_search_by_name = "vernacular",
    radio_btn_search_by_name_id = "vernacular",
    search_by_ver_or_sci_name = "nonexistent", 
    selected_by_ver_or_sci_name = "also_nonexistent"
  )
  
  expect_equal(nrow(result), 0)
})
