# 1. Unzip (or download) the UCI HAR Dataset if not already in the working directory
zip_file <- "getdata_projectfiles_UCI HAR Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (!dir.exists(data_dir)) {
  if (!file.exists(zip_file)) {
    download.file(
      "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip",
      destfile = zip_file,
      mode = "wb"
    )
  }
  unzip(zip_file)
}

# 2. Read metadata (features and activity labels)
features <- read.table(file.path(data_dir, "features.txt"),
                       col.names = c("index", "name"),
                       stringsAsFactors = FALSE)
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"),
                              col.names = c("code", "activity"),
                              stringsAsFactors = FALSE)

# 3. Read training and test datasets
x_train <- read.table(file.path(data_dir, "train", "X_train.txt"))
y_train <- read.table(file.path(data_dir, "train", "y_train.txt"), col.names = "activity")
subject_train <- read.table(file.path(data_dir, "train", "subject_train.txt"), col.names = "subject")

x_test <- read.table(file.path(data_dir, "test", "X_test.txt"))
y_test <- read.table(file.path(data_dir, "test", "y_test.txt"), col.names = "activity")
subject_test <- read.table(file.path(data_dir, "test", "subject_test.txt"), col.names = "subject")

# Step 1: Merge the training and test sets to create one data set
x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
subject_all <- rbind(subject_train, subject_test)
colnames(x_all) <- features$name

# Step 2: Extract only the measurements on the mean and standard deviation
mean_std_cols <- grep("-(mean|std)\\(\\)", features$name)
x_mean_std <- x_all[, mean_std_cols]

# Step 3: Use descriptive activity names to name the activities in the data set
y_all$activity <- factor(y_all$activity,
                         levels = activity_labels$code,
                         labels = activity_labels$activity)

# Combine subject, activity, and extracted measurements
merged_data <- cbind(subject_all, y_all, x_mean_std)

# Step 4: Appropriately label the data set with descriptive variable names
clean_names <- colnames(merged_data)
clean_names <- gsub("^t", "Time", clean_names)
clean_names <- gsub("^f", "Frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
clean_names <- gsub("-mean\\(\\)", "Mean", clean_names)
clean_names <- gsub("-std\\(\\)", "STD", clean_names)
clean_names <- gsub("-", "", clean_names)
colnames(merged_data) <- clean_names

# Step 5: Create a second, independent tidy data set with the average of each
# variable for each activity and each subject
tidy_data <- aggregate(. ~ subject + activity, data = merged_data, FUN = mean)
tidy_data <- tidy_data[order(tidy_data$subject, tidy_data$activity), ]

# Write the tidy data set to a text file using row.name = FALSE
write.table(tidy_data, file = "tidy_data.txt", row.name = FALSE)