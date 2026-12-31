# ProgrammingAssigment3
Repository for the Getting and Cleaning Data Course Project

This repository contains an R project that builds a tidy data set from the UCI HAR Dataset.
 
## Repository contents
- `data/`: raw data (UCI HAR Dataset), included in the repository.
- `run_analysis.R`: the only script. It reads the raw data, cleans it and writes the result.
- `CodeBook.md`: describes the data, variables and transformations.
- `tidy_data.txt`: output of the script.
 
## Data used by the script
```
data/
├── features.txt
├── activity_labels.txt
├── train/
│   ├── subject_train.txt
│   ├── X_train.txt
│   └── y_train.txt
└── test/
    ├── subject_test.txt
    ├── X_test.txt
    └── y_test.txt
```
 
## How to run
1. Clone this repository. The data is already included, so no download is needed.
2. Open the R project (`.Rproj` file) in RStudio. This sets the working directory to the repository root.
3. Install the dependency if needed: `install.packages("tidyverse")`.
4. Run `source("run_analysis.R")`.
 
## What the script does
1. Reads the feature names, activity labels, and the training and test sets.
2. Merges the training and test sets (subject, activity and 561 features).
3. Keeps only the `mean()` and `std()` measurements.
4. Replaces activity codes with activity names.
5. Gives the variables descriptive names.
6. Writes the average of each variable for each subject and activity to `tidy_data.txt`.
 
## Reading the result
```r
tidy_data <- read.table("tidy_data.txt", header = TRUE)
```
```
