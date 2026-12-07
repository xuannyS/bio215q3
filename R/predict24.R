predict_windows <- function(newdata, bundle) {
  if (!requireNamespace("randomForest",quietly=TRUE)) stop("randomForest is required.")
  if (!is.data.frame(newdata) || !nrow(newdata) || anyDuplicated(names(newdata)) ||
      !setequal(names(newdata), bundle$features)) stop("Supply exactly the 11 named window columns.")
  x <- as.data.frame(newdata)[bundle$features]
  for (f in names(x)) {
    v <- x[[f]]
    if ((!is.character(v) && !is.factor(v)) || anyNA(v)) stop("Invalid or missing value: ", f)
    if (is.factor(v) && any(!levels(v) %in% bundle$levels)) stop("Unsupported factor level: ", f)
    if (any(!v %in% bundle$supported)) stop("Unsupported or unobserved symbol: ", f)
    if (f=="AA_0" && any(v=="<PAD>")) stop("Center cannot be padding")
    x[[f]] <- factor(v, levels=bundle$levels)
  }
  p <- stats::predict(bundle$model,x,type="prob")[,bundle$classes,drop=FALSE]
  stopifnot(!anyNA(p),max(abs(rowSums(p)-1))<1e-10)
  data.frame(predicted=bundle$classes[max.col(p,ties.method="first")],p,check.names=FALSE)
}
