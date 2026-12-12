# Compare values by unique keys, not row order or CSV formatting.
compare_reference <- function(name, actual, key) {
  expected <- read.csv(file.path("reference_outputs", paste0(name, ".csv")),
                       stringsAsFactors = FALSE, fileEncoding = "UTF-8")
  stopifnot(identical(names(actual), names(expected)),
            !anyDuplicated(actual[[key]]), !anyDuplicated(expected[[key]]),
            setequal(actual[[key]], expected[[key]]))
  actual <- actual[match(expected[[key]], actual[[key]]), , drop = FALSE]
  rownames(actual) <- rownames(expected) <- NULL
  comparison <- all.equal(expected, actual, check.attributes = FALSE, tolerance = 1e-10)
  if (!isTRUE(comparison)) stop(paste(name, paste(comparison, collapse = "; ")))
  message("PASS: ", name)
}
compare_reference("cohort_788_exclusion_detail", results$cohort_788_exclusion_detail, "concept_id")
compare_reference("cohort_788_exclusion_category_summary", results$cohort_788_exclusion_category_summary, "review_category")
compare_reference("broad_candidate_summary", results$broad_candidate_summary, "cohort")
compare_reference("rare_candidate_summary", results$rare_candidate_summary, "cohort")
