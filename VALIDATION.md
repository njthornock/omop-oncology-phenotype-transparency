# Computational Validation

**Test date:** December 11, 2026. Results are based on the author's RStudio execution and inspection of console and data-viewer outputs.

| Check | Observed result |
|---|---|
| Breast exclusion detail | PASS; 253 rows |
| Breast category summary | PASS; eight categories |
| Broad candidate summary | PASS; three candidates |
| Rare candidate summary | PASS; two candidates |
| Restarted clean R session | all four PASS again |
| Exclusion counts | 253; rounded percentages 100.1%; anyNA FALSE for summary |
| Vocabulary totals | ICDO3 247; SNOMED 6 |
| Keyword overlap | 41 sarcoma matches; 39 assigned Other sarcoma; two myeloid matches assigned by earlier rule |
| Negative test | 5 changed to 999 in temporary copy; validation rejected total_item_entries; original 5, 1, 75 unchanged |

Validation checks identical ordered column names, key uniqueness and set equality, aligns by key, then compares values using all.equal with tolerance 1e-10 and check.attributes FALSE. This is regression testing against historical references, not independent ground truth, exhaustive schema/type validation or clinical validation. The test does not explicitly assert nonmissing keys in compare_reference; current upstream extraction checks cover the tested data. Historical inputs are verified against local MD5 manifest. One deliberate incorrect-value test was performed; other negative scenarios were not tested. An AI-assisted independent comparison in Python also matched the four historical references. Session information was generated on the author's Mac; it is not copied into this repository.
