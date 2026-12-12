# December 2026 working refactor of the August 2026 capstone.
# Open Capstone.Rproj, then source this file from the project root.
# This workflow reads local recovered definitions; it does not download or overwrite them.
if (!requireNamespace("jsonlite", quietly = TRUE)) {
  stop("Install jsonlite first: install.packages('jsonlite')", call. = FALSE)
}
if (!file.exists("scripts/01_helpers.R")) stop("Run from the project root.")
source("scripts/01_helpers.R", encoding = "UTF-8")
verify_inputs()
source("scripts/02_breast_cancer.R", encoding = "UTF-8")
source("scripts/03_candidate_comparison.R", encoding = "UTF-8")
source("scripts/04_validate.R", encoding = "UTF-8")
# Write only after all reference comparisons pass.
dir.create("generated_outputs", showWarnings = FALSE)
for (nm in names(results)) {
  write.csv(results[[nm]], file.path("generated_outputs", paste0(nm, ".csv")),
            row.names = FALSE, fileEncoding = "UTF-8")
}
writeLines(capture.output(sessionInfo()), "generated_outputs/session_info.txt")
message("PASS: four core output tables match the recovered reference values.")
