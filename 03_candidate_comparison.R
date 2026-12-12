# Candidate comparisons use derived counts, including top-level additional criteria.
broad <- do.call(rbind, lapply(c(31L, 608L, 945L), summarize_cohort))
rare <- do.call(rbind, lapply(c(633L, 1012L), summarize_cohort))
results$broad_candidate_summary <- broad[setdiff(names(broad), "domains_represented")]
results$rare_candidate_summary <- rare[setdiff(names(rare), "additional_criteria_branches")]
