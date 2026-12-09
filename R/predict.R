load_model <- function() {
  readRDS(system.file(
    "extdata", "final_model.rds",
    package = "bio215q3",
    mustWork = TRUE
  ))
}

#' Create residue-window features
#' @param sequence One string of uppercase standard amino acid symbols.
#' @return An 11-column data frame with one row per residue.
#' @export
#' @examples
#' make_window_features("ACDEFG")
make_window_features <- function(sequence) {
  sequence_to_windows(sequence, list(bundle = load_model()))
}

#' Predict secondary structure classes
#' @param newdata A non-empty data frame with the 11 window columns
#'   produced by make_window_features(). Columns can be character or
#'   factor. Missing and unsupported values are rejected.
#' @return A character vector of H, E, or C labels in input row order.
#' @export
#' @examples
#' x <- make_window_features("ACDEFG")
#' predict_secondary_structure(x)
predict_secondary_structure <- function(newdata) {
  unname(predict_windows(newdata, load_model())$predicted)
}
#' Predict secondary structure vote proportions
#' @inheritParams predict_secondary_structure
#' @return A data frame with numeric columns H, E, and C in that order.
#'   Each row contains uncalibrated vote proportions that sum to one.
#' @export
#' @examples
#' x <- make_window_features("ACDEFG")
#' predict_secondary_structure_votes(x)
predict_secondary_structure_votes <- function(newdata) {
  votes <- predict_windows(newdata, load_model())
  votes[c("H", "E", "C")]
}
