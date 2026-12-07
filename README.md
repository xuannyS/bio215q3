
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
remotes::install_github("file.edit(path.expand("xuannyS/bio215q3")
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
