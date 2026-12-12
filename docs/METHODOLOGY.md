# Research Methodology
Natalie Thornock | George Mason University | HAP 796 | August 2026

## Study Design and Evidence Sources
Descriptive, purposive three-case assessment of publicly inspectable OMOP oncology phenotype artifacts. The [final report](../Capstone%20Project%20Report_HAP796_NatalieThornock.pdf) (pp. 8–10) is authoritative. Two breast cancer candidates were compared; cohort 788 was selected for relevance and inspectable terminology structure. Broad candidate 945 provided multiple concept sets and qualifying logic. No assessable chondrosarcoma definition was identified in the reviewed library, so the predefined rare-phenotype fallback led to comparison of two Waldenström macroglobulinemia definitions and selection of cohort 1012 before V2 scoring. Selection was based on relevance and assessability, not anticipated scores.

Catalog metadata, JSON logic, concept sets, entry criteria, observation requirements and exit logic were reviewed. R assisted extraction and structural checks. Evidence inventories distinguished explicit, partial, absent/not located and inapplicable evidence. Eight peer-reviewed studies informed nine rubric domains. V1 was piloted on 788; V2 clarified wording and scoring while retaining 31 criteria across nine domains. The final rubric and criterion-specific guidance appear in Appendix A of the report (pp. 19–24). The report contains the literature synthesis and references.

## Assessment and Scoring
0 = not documented or not determinable; 1 = partial; 2 = explicit and clear; N/A = criterion does not apply. Missing documentation alone is not N/A. Overall and domain percentages = earned points / (2 × applicable criteria) × 100. Manual evidence assessment is separate from the R structural analysis. Scores are descriptive, not estimates of clinical validity or quality.

## Analytical Workflow and Reproducibility
The December 2026 AI-assisted modularization preserved the original final keyword patterns, first-match precedence and residual category. One row represents one explicit concept-set item; no descendant expansion or patient-level cohort execution is performed. Counts are derived from JSON and compared to historical reference values. The extraction does not include every field reviewed in August (e.g., standard-concept status), nor does it retain concept-set identifiers in the flattened table. The 991 preliminary candidate, representative-example selection and manual rubric judgments are not reproduced by this workflow.

## Limitations
Three selected definitions, single reviewer, unvalidated rubric, public artifacts only, no independent clinical assessment, no patient data. Missing evidence does not show that underlying practices did not occur. Rule-based groups are descriptive, not validated clinical classifications. The original report discloses AI use (p. 16); December refactoring and documentation were also AI-assisted and reviewed with the author.
