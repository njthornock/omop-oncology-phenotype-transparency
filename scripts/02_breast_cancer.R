# Preserve the original final keyword patterns and first-match category precedence.
# Categories are descriptive review groups, not validated clinical classifications.
cohort_788 <- load_cohort(788)
stopifnot(length(cohort_788$ConceptSets) == 1L)
concepts_788 <- extract_concepts(cohort_788)
excluded_788 <- subset(concepts_788, is_excluded)
stopifnot(nrow(concepts_788) == 254L, nrow(excluded_788) == 253L,
          !anyDuplicated(excluded_788$concept_id), !anyNA(excluded_788))
patterns <- c(
  "leukemia|lymphoma|lymphoproliferative|myeloma|myeloid|myeloproliferative|histiocytosis|histiocytic",
  "sarcoma", "neuroendocrine|minen", "in situ", "secondary|metastatic",
  "recurrence|recurrent", "melanoma"
)
categories <- c("Hematologic, myeloid, or histiocytic-related", "Other sarcoma",
  "Neuroendocrine-related", "In situ disease", "Secondary or metastatic malignancy",
  "Recurrence", "Melanoma")
label <- rep(NA_character_, nrow(excluded_788))
for (i in seq_along(patterns)) {
  hit <- is.na(label) & grepl(patterns[i], tolower(excluded_788$concept_name))
  label[hit] <- categories[i]
}
label[is.na(label)] <- "Other specific carcinoma or invasion"
excluded_788$review_category <- label
summary_788 <- as.data.frame(table(label), stringsAsFactors = FALSE)
names(summary_788) <- c("review_category", "concept_rows")
summary_788 <- summary_788[order(-summary_788$concept_rows, summary_788$review_category), ]
summary_788$percent_of_exclusions <- round(100 * summary_788$concept_rows / nrow(excluded_788), 1)
stopifnot(sum(summary_788$concept_rows) == nrow(excluded_788))
results <- list(cohort_788_exclusion_detail = excluded_788,
                cohort_788_exclusion_category_summary = summary_788)
