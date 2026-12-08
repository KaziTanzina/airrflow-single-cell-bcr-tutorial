library(dowser)
library(ggplot2)

files <- list.files(
    "results/sc_from_assembled/clonal_analysis/dowser_lineages",
    pattern = "^trees_object\\.RDS$",
    recursive = TRUE,
    full.names = TRUE
)

files <- files[grepl("S2", files)]
stopifnot(length(files) == 1)

trees <- readRDS(files)
print(trees$clone_id)

plots <- plotTrees(
    trees,
    tips = "c_call",
    tipsize = 3,
    scale = 0.01,
    common_scale = TRUE
)

plots <- lapply(plots, function(p) {
    p + theme(
        legend.position = "bottom",
        legend.direction = "vertical",
        legend.text = element_text(size = 10),
        legend.title = element_text(size = 11),
        plot.title = element_text(size = 15, face = "bold"),
        plot.margin = margin(15, 20, 15, 20)
    ) +
    guides(colour = guide_legend(ncol = 1))
})

out <- "figures/lineage_trees/S2_lineage_trees_corrected.pdf"
stopifnot(!file.exists(out))

pdf(out, width = 12, height = 18)
gridExtra::grid.arrange(grobs = plots, ncol = 1)
dev.off()

cat("Trees plotted:", length(plots), "\n")
cat("Saved:", out, "\n")
