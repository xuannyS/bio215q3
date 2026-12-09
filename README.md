
# bio215q3

Developed for the BIO215 Capstone Project by Group 06.

`bio215q3` predicts protein secondary structure at the residue level
using the same trained random forest as our [Shiny
app](https://experiencingsetbacksinemotions.shinyapps.io/BIO215_Shiny/).
It returns one label per residue: H for helix, E for extended strand, or
C for coil.

## Installation

``` r
install.packages("remotes")
remotes::install_github("xuannyS/bio215q3")
```

## Example

``` r
library(bio215q3)

x <- make_window_features("ACDEFG")
y <- make_window_features("WYKL")

predict_secondary_structure(x[1, , drop = FALSE])
```

    ## [1] "C"

``` r
predict_secondary_structure(rbind(x, y))
```

    ##  [1] "C" "C" "C" "C" "C" "C" "C" "C" "C" "C"

`make_window_features()` converts each protein chain into a data frame
with 11 window features. `predict_secondary_structure()` returns a
character vector in the same order as the input rows. The example
returns one label for the first call and ten labels for the second.

### Example with all three classes

This example shows the predicted class and the forest vote proportions
for three residues.

``` r
windows <- make_window_features("ACDEFGHIKLMNPQRSTVWY")
positions <- c(1, 5, 18)
selected <- windows[positions, , drop = FALSE]

data.frame(
  position = positions,
  predicted = predict_secondary_structure(selected),
  predict_secondary_structure_votes(selected),
  row.names = NULL
)
```

    ##   position predicted    H    E    C
    ## 1        1         C 0.16 0.11 0.73
    ## 2        5         H 0.44 0.17 0.39
    ## 3       18         E 0.24 0.38 0.38

At position 18, E and C both receive 0.38 of the votes. The package
returns E because E comes before C in the tie-breaking order.

## Model details

| Item | Details |
|----|----|
| Model version | Phase 2.4 frozen random forest with 100 trees and `mtry = 3` |
| Training data | August 2022 PISCES PC25 / 2.5 Å subset, Scenario B |
| Feature order | `AA_-5`, `AA_-4`, `AA_-3`, `AA_-2`, `AA_-1`, `AA_0`, `AA_+1`, `AA_+2`, `AA_+3`, `AA_+4`, `AA_+5` |
| Class order | `H`, `E`, `C`. If classes tie for the highest vote, the model selects the first tied class in this order. |
| Model file | `inst/extdata/final_model.rds` (25,657,079 bytes) |
| SHA-256 | `fc98d74649d7f6e709e2daa2b4913be3ce4321daf6e554d0cbd061c425abad00` |

## Model performance

| Held-out metric                  |  Value |
|----------------------------------|-------:|
| Accuracy                         | 61.98% |
| Majority-class baseline accuracy | 42.70% |
| Macro-F1                         | 0.5662 |
| Balanced accuracy                | 56.51% |
| Extended-strand recall           | 26.73% |

The model was trained on the August 2022 PC25 / 2.5 Å PISCES subset and
evaluated on a PDB-entry-grouped hold-out set. The short sequences above
demonstrate the package interface.
