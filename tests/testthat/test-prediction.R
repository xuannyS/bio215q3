test_that("the highest-vote ties use H, E, C order", {
  a <- make_window_features("ACDEFGHIKLMNPQRSTVWY")
  b <- make_window_features("MGNCKHVRGPKAPSKATNHTWYEYYMGVVHWKARWAAALWEHSER")
  x <- rbind(a[18, , drop = FALSE], b[28:29, , drop = FALSE])
  votes <- predict_secondary_structure_votes(x)
  
  expect_identical(names(votes), c("H", "E", "C"))
  expect_equal(unname(as.matrix(votes)), rbind(
    c(0.24, 0.38, 0.38),
    c(0.35, 0.30, 0.35),
    c(0.38, 0.38, 0.24)
  ))
  expect_identical(predict_secondary_structure(x), c("E", "H", "H"))
})

test_that("the API preserves the example output and rejects invalid input", {
  x <- rbind(make_window_features("ACDEFG"), make_window_features("WYKL"))
  votes <- predict_secondary_structure_votes(x)
  
  expect_equal(unname(rowSums(votes)), rep(1, 10))
  expect_identical(predict_secondary_structure(x), rep("C", 10))
  expect_error(predict_secondary_structure_votes(x[-1]), "11 named window columns")
})