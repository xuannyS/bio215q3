sequence_to_windows <-
function (sequence, handoff) 
{
    if (!is.character(sequence) || length(sequence) != 1L || 
        is.na(sequence) || !nzchar(sequence)) {
        stop("Supply one non-empty character sequence without NA.", 
            call. = FALSE)
    }
    residues <- strsplit(sequence, "", fixed = TRUE)[[1L]]
    invalid <- which(!residues %in% setdiff(handoff$bundle$supported, 
        "<PAD>"))
    if (length(invalid)) {
        position <- invalid[1L]
        stop("Unsupported residue ", encodeString(residues[position], 
            quote = "'"), " at position ", position, ". Use the 20 uppercase standard amino acids.", 
            call. = FALSE)
    }
    padded <- c(rep("<PAD>", 5L), residues, rep("<PAD>", 5L))
    positions <- seq_along(residues)
    columns <- lapply(0:10, function(offset) {
        factor(padded[positions + offset], levels = handoff$bundle$levels)
    })
    names(columns) <- handoff$bundle$features
    as.data.frame(columns, check.names = FALSE)
}
