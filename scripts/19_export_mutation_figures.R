library(ggplot2)

files <- list.files(
    "results/sc_from_assembled",
    pattern = "^mutation_frequency.*\\.RData$",
    recursive = TRUE,
    full.names = TRUE
)

stopifnot(length(files) == 2)

for (f in files) {
    e <- new.env()
    load(f, envir = e)

    for (n in ls(e)) {
        p <- e[[n]]
        if (inherits(p, "ggplot")) {
            out <- file.path(
                "figures/mutation_frequency",
                sub("\\.RData$", ".pdf", basename(f))
            )

            stopifnot(!file.exists(out))

            ggsave(out, plot = p, width = 14, height = 9)
            cat("Saved:", out, "\n")
        }
    }
}
