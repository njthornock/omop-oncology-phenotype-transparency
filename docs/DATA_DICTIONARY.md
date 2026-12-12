# Data dictionary and source-to-target mapping
Grain: explicit concept-set item, not patient or expanded descendant. Across multiple concept sets a concept may occur more than once. The flattened extraction does not preserve concept-set ID; concept_id is unique in the 788 exclusion detail only and must not be assumed globally unique.

| Field | Type | Source / derivation |
|---|---|---|
| concept_id | integer | item.concept.CONCEPT_ID |
| concept_name | character | item.concept.CONCEPT_NAME |
| vocabulary | character | item.concept.VOCABULARY_ID |
| domain | character | item.concept.DOMAIN_ID |
| concept_class | character | item.concept.CONCEPT_CLASS_ID |
| is_excluded | logical | item.isExcluded |
| include_descendants | logical | item.includeDescendants; flag only |
| include_mapped | logical | item.includeMapped; flag only |
| review_category | character | first matching ordered regex rule; residual group if unmatched |
| concept_rows | integer | count of excluded entries per review_category |
| percent_of_exclusions | numeric | 100 × category count / total exclusions, rounded to one decimal |
| cohort | integer | source cohort ID |
| concept_sets | integer | length of ConceptSets |
| total_item_entries | integer | number of flattened concept-set items |
| unique_concepts | integer | distinct concept_id count |
| included_entries | integer | count of items with is_excluded FALSE |
| excluded_entries | integer | count of items with is_excluded TRUE |
| additional_criteria_branches | integer | length of AdditionalCriteria.CriteriaList (top-level only; not total recursive rules) |
| domains_represented | integer | distinct extracted domain count |

JSON path: ConceptSets[].expression.items[]. The broad reference table omits domains_represented; rare reference table omits additional_criteria_branches to preserve historical schemas. Cross-case score table: cohort ID, phenotype, applicable criteria, earned points, maximum points, percentage (manual rubric, not R-derived).
