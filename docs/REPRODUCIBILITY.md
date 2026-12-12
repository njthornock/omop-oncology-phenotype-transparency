# Reproducibility

## Tested Environment

The author executed the workflow in RStudio on December 11, 2026, using R 4.5.1, jsonlite 2.0.0, and macOS Sequoia 15.8.3 (x86_64). RStudio is optional; the script runs from the project root.

## Input Requirements

The repository includes the analytical scripts, input manifest, and three aggregate reference tables. The six historical cohort JSON files and detailed exclusion reference are not distributed because their redistribution permissions have not been confirmed.

Users with authorized access to matching historical files should:

1. Place the JSON files in `data/` and the original `cohort_788_exclusion_detail.csv` in `reference_outputs/`.
2. Compare file checksums against `data/input_manifest.csv`.
3. Install `jsonlite` if needed: `install.packages("jsonlite")`.
4. Execute the workflow from the project root:

   ```r
   source("run_analysis.R")
   ```

   Alternatively, run `Rscript run_analysis.R` in a shell.

## Expected Results

The workflow reports four PASS messages and a final summary when analytical values agree with the reference tables. Results and session information are written to `generated_outputs/` after validation succeeds. A failed run does not remove files saved by an earlier successful run; consult the current execution status before interpreting them.

## Scope and Restrictions

Do not substitute newer source definitions for the historical inputs when reproducing the original results. Obtain and use terminology files only under applicable permissions, and do not redistribute generated detailed extracts without authorization. The public-facing materials support code and methodology review; the full four-table test requires matching historical inputs. Manual rubric scoring and representative-example selection are outside this workflow.
