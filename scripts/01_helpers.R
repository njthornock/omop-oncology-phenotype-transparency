# Shared data extraction and structural summaries.
verify_inputs <- function() {
  manifest <- read.csv("data/input_manifest.csv", colClasses = "character")
  paths <- file.path("data", manifest$file)
  if (!all(file.exists(paths))) stop("One or more historical JSON inputs are missing.")
  if (!identical(unname(tools::md5sum(paths)), manifest$md5)) {
    stop("Input checksum mismatch. Use the recovered files, not a current download.")
  }
}
load_cohort <- function(id) {
  jsonlite::fromJSON(file.path("data", paste0(id, ".json")), simplifyVector = FALSE)
}
extract_concepts <- function(cohort) {
  rows <- lapply(cohort$ConceptSets, function(cs) {
    lapply(cs$expression$items, function(item) {
      data.frame(
        concept_id = item$concept$CONCEPT_ID,
        concept_name = item$concept$CONCEPT_NAME,
        vocabulary = item$concept$VOCABULARY_ID,
        domain = item$concept$DOMAIN_ID,
        concept_class = item$concept$CONCEPT_CLASS_ID,
        is_excluded = item$isExcluded,
        include_descendants = item$includeDescendants,
        include_mapped = item$includeMapped,
        stringsAsFactors = FALSE
      )
    })
  })
  do.call(rbind, unlist(rows, recursive = FALSE))
}
summarize_cohort <- function(id) {
  cohort <- load_cohort(id)
  items <- extract_concepts(cohort)
  stopifnot(nrow(items) > 0, !anyNA(items))
  data.frame(cohort = id, concept_sets = length(cohort$ConceptSets),
    total_item_entries = nrow(items), unique_concepts = length(unique(items$concept_id)),
    included_entries = sum(!items$is_excluded), excluded_entries = sum(items$is_excluded),
    additional_criteria_branches = length(cohort$AdditionalCriteria$CriteriaList),
    domains_represented = length(unique(items$domain)))
}
