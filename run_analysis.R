# run_analysis.R
# Getting and Cleaning Data - Course Project
# Builds a tidy data set from the UCI HAR Dataset.
# Input : the dataset files inside data/
# Output: tidy_data.txt (average of each variable per subject and activity)

library(tidyverse)

# Importing data --------------------------------------------------------------

# Names of the 561 features, in the same order as the columns of X_*.txt
features <- read_table("data/features.txt", 
                       col_names = c("index", "feature"))

# Lookup table: activity code (1-6) and activity name
activity_labels <- read_table("data/activity_labels.txt",
                              col_names = c("code", "activity"))

# Training data: subject IDs, measurements and activity codes
train_subject <- read_table("data/train/subject_train.txt",
                            col_names = "subject")

train_set <- read_table("data/train/X_train.txt",
                  col_names = F)

train_labels <- read_table("data/train/y_train.txt",
                           col_names = "activity")

# Test data: same structure as the training data
test_subject <- read_table("data/test/subject_test.txt",
                            col_names = "subject")

test_set <- read_table("data/test/X_test.txt",
                        col_names = F)

test_labels <- read_table("data/test/y_test.txt",
                           col_names = "activity")

# Merging data ----------------------------------------------------------------

## Train set: join columns (subject, activity, measurements)
train_data <- cbind(train_subject, train_labels, train_set)

## Test set
test_data <- cbind(test_subject, test_labels, test_set)

## Stack the rows of both sets
merged_data <- rbind(train_data, test_data)


# Keeping only mean and standard deviation ------------------------------------

# Positions of the features containing mean() or std()
mean_sd <- grep("mean\\(\\)|std\\(\\)", features$feature)

# Offset of 2 because columns 1 and 2 are subject and activity
dataset <- merged_data[, c(1, 2, mean_sd + 2)]

# Labeling activities ---------------------------------------------------------

# Replace activity codes with descriptive names
dataset$activity <- factor(dataset$activity,
                           levels = activity_labels$code,
                           labels = activity_labels$activity)

# Adding descriptive names to variables ---------------------------------------
new_names <- features$feature[mean_sd]
new_names <- gsub("^t", "Time", new_names) # time domain
new_names <- gsub("^f", "Frequency", new_names) # frequency domain
new_names <- gsub("BodyBody", "Body", new_names) # fix repeated word
new_names <- gsub("Acc", "Accelerometer", new_names)
new_names <- gsub("Gyro", "Gyroscope", new_names)
new_names <- gsub("Mag", "Magnitude", new_names)
new_names <- gsub("-mean\\(\\)", "Mean", new_names)
new_names <- gsub("-std\\(\\)", "Std", new_names)
new_names <- gsub("-", "", new_names) # remove remaining hyphens

names(dataset) <- c("subject", "activity", new_names)

# Average of each variable for each activity and subject ----------------------
final_data <- dataset %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

# Save the tidy data set
write.table(final_data, "tidy_data.txt", row.names = FALSE)