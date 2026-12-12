# Evaluating Terminology Transparency in OMOP-Based Oncology Cohort Definitions

*A structured assessment across broad, common, and rare cancer phenotypes*

**Natalie Thornock**

Master of Science in Health Informatics (MSHI)  
Concentration: Health Data Analytics  
George Mason University | August 2026

## Research Summary

Researchers use rules and standardized medical codes to identify groups of patients for healthcare studies. This study examined whether those rules also explain why particular codes were chosen and what limitations researchers should consider when reusing them. Across the three oncology cohort definitions reviewed, the rules were generally easier to inspect than the reasoning behind them. Better documentation could help researchers decide whether a definition is appropriate for a new study.

## Research Materials

- [Research poster (PDF)](Capstone%20Poster_HAP796.pdf) — a one-page visual summary of the methodology and findings.
- [Full capstone report (PDF)](Capstone%20Project%20Report_HAP796_NatalieThornock.pdf) — the complete research report, including the literature review, methods, results, references, and V2 assessment rubric in Appendix A.

## Research Question

How clearly and traceably do OMOP-based oncology cohort definitions represent terminology choices across broad, common, and rare cancer phenotypes?

## Methodology

- Selected three cohort definitions from the OHDSI Phenotype Library through structured candidate screening.
- Reviewed catalog metadata, computable JSON definitions, and concept-set characteristics.
- Used R to summarize and verify terminology structure.
- Applied an evidence-informed, revised pilot rubric (31 criteria across nine domains) using a 0/1/2/N/A scoring framework.
- Compared overall, domain-level, and criterion-level results.

## Key Findings

| Phenotype | OHDSI cohort ID | Descriptive transparency score |
| --- | ---: | ---: |
| Breast cancer (common) | 788 | 46.0% |
| Malignant neoplasm (broad) | 945 | 54.0% |
| Waldenström macroglobulinemia (rare) | 1012 | 47.9% |

Across the three reviewed cases, computable transparency exceeded explanatory transparency. Technical artifacts made concept identifiers, hierarchy and descendant settings, inclusion/exclusion logic, and entry-event definitions comparatively visible. Documentation was weaker for concept-selection rationale, source-data context, information loss, validation, portability, and reuse guidance.

## Implications for Healthcare Research

Understanding what a cohort definition does is not the same as understanding why it was designed that way or whether it is appropriate for a new research question. More explicit terminology rationale, provenance, mapping limitations, validation evidence, and reuse guidance may help researchers evaluate fitness for purpose when reusing oncology phenotypes in healthcare analytics.

## Scope and Limitations

This was a descriptive, three-case graduate capstone. The rubric is a structured starting point for assessing terminology transparency, not a validated assessment instrument. The assessment was conducted by a single reviewer and limited to the public materials reviewed in August 2026. Missing documentation does not establish that the underlying practice was absent. The reported percentages describe documentation and transparency in the materials reviewed; they do not measure clinical accuracy, phenotype validity, or model performance.

## Analytical Workflow and Reproducibility

The original R-based analytical workflow was subsequently modularized to improve maintainability, transparency, and reproducibility. Enhancements included reusable data extraction functions, input integrity verification, standardized analytical outputs, and automated validation against historical reference data.

All four core analytical tables matched their historical reference values in a clean R environment. Positive and negative testing demonstrated that the validation workflow could confirm consistent results and detect an intentionally introduced discrepancy.

- [Research methodology and rubric guidance](docs/METHODOLOGY.md) — the final V2 rubric is in Appendix A of the report.
- [R execution script](run_analysis.R) and [reusable helper functions](scripts/01_helpers.R).
- [Reproducibility instructions](docs/REPRODUCIBILITY.md) and [validation record](docs/VALIDATION.md).
- [Data dictionary](docs/DATA_DICTIONARY.md) and [source provenance](docs/DATA_PROVENANCE.md).
- [Cross-case scores](outputs/cross_case_transparency.csv), [breast exclusion summary](reference_outputs/cohort_788_exclusion_category_summary.csv), [broad candidate comparison](reference_outputs/broad_candidate_summary.csv), and [rare candidate comparison](reference_outputs/rare_candidate_summary.csv).
- [Change log](CHANGELOG.md) and [third-party notices](THIRD_PARTY_NOTICES.md).

**Reproducibility scope:** The repository provides analytical code, documentation, and aggregate reference tables. Historical JSON inputs and detailed terminology extracts are not distributed because redistribution permissions have not been confirmed. Running all four validation tests requires authorized access to the matching historical inputs and detailed reference table. Automated testing does not reproduce manual rubric judgments or representative-example selection and does not establish clinical validity.

## Technical and Research Competencies

**Health informatics:** OMOP CDM, OHDSI, clinical terminology, SNOMED CT, ICD-O-3, computable phenotyping, and concept-set review.

**Research and evaluation:** Literature synthesis, assessment framework development, pilot testing, evidence abstraction, and comparative analysis.

**Data analytics and governance:** R, JSON parsing, rule-based categorization, metadata documentation, data provenance, integrity checks, and automated reference-output validation.

## Generative AI Disclosure

As disclosed in the final capstone report, generative AI supported selected planning, literature-note organization, rubric wording, portions of R code, output organization, and writing and editing. AI was not used as an independent evidence source. Scholarly claims and analytic outputs were reviewed, and the author made the final methodological, scoring, interpretation, and writing decisions.

After the capstone was completed, generative AI assisted with the December 2026 code refactoring and documentation. The author reviewed the revised scripts, executed the workflow in RStudio, and examined the positive and negative validation results. The original research scores and conclusions were not changed. See the [change log](CHANGELOG.md) for the development history.

## Resources

- [OHDSI Phenotype Library](https://data.ohdsi.org/PhenotypeLibrary/)
- [OMOP Common Data Model](https://ohdsi.github.io/CommonDataModel/)
- [The Book of OHDSI](https://ohdsi.github.io/TheBookOfOhdsi/)

## Citation

Thornock, N. (2026). *Evaluating terminology transparency in OMOP-based oncology cohort definitions: A structured assessment across broad, common, and rare cancer phenotypes* [Master's capstone project]. George Mason University.
