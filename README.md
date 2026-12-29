# Getting and Cleaning Data Course Project

This repository contains the R script, code book, and documentation for the Johns Hopkins Coursera *Getting and Cleaning Data* course project using the UCI Human Activity Recognition Using Smartphones Dataset.

## Repository Files

* **`run_analysis.R`** — Self-contained R script that loads, merges, cleans, and summarizes the UCI HAR Dataset to produce `tidy_data.txt`.
* **`CodeBook.md`** — Describes the source data, all variables in `tidy_data.txt`, units, and every transformation performed.
* **`README.md`** — Explains how the files are organized and how to reproduce the analysis.

## How `run_analysis.R` Works

1. **Data Check:** Verifies whether the `UCI HAR Dataset` folder exists in the working directory; if not, it unzips `getdata_projectfiles_UCI HAR Dataset.zip` (downloading it first if needed).
2. **Merge:** Reads `X_train.txt`, `y_train.txt`, `subject_train.txt` and `X_test.txt`, `y_test.txt`, `subject_test.txt`, then merges them with `rbind()` and `cbind()`.
3. **Extract:** Subsets only the 66 columns measuring mean (`-mean()`) and standard deviation (`-std()`).
4. **Descriptive Activities:** Maps numeric activity codes (`1`–`6`) to their descriptive labels from `activity_labels.txt`.
5. **Descriptive Variable Names:** Expands abbreviations (`t` → `Time`, `f` → `Frequency`, `Acc` → `Accelerometer`, `Gyro` → `Gyroscope`, `Mag` → `Magnitude`, `BodyBody` → `Body`) and removes parentheses and hyphens.
6. **Summarize & Export:** Aggregates the mean of each measurement grouped by `subject` and `activity` (180 rows × 68 columns) and writes the result to `tidy_data.txt` via `write.table(..., row.name = FALSE)`.

## How to Run

1. Place `run_analysis.R` in your R working directory alongside the `UCI HAR Dataset` folder (or `getdata_projectfiles_UCI HAR Dataset.zip`).
2. Run `source("run_analysis.R")` in R or RStudio.
3. To inspect the output in R, run:
   ```r
   data <- read.table("tidy_data.txt", header = TRUE)
   View(data)
