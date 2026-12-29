README
======

Project overview
----------------
This R script combines training and test data, extracts measurements whose feature names contain "mean" or "std", assigns descriptive activity labels and variable names, and produces a tidy summary dataset containing the average of each selected measurement for each subject and activity.

Requirements
------------
- R with the dplyr package installed.
- The following objects already loaded into the R environment: subject_train, y_train, X_train, subject_test, y_test, X_test, features, and activity_labels.
- features must contain feature names in its V2 column; activity_labels must contain activity codes in V1 and descriptive labels in V2.
- Within each training or test split, subject IDs, activity codes, and measurement rows must be aligned.

Processing steps
----------------
1. Merge training and test datasets
   bind_cols() combines subject identifiers, activity codes, and measurement columns within each split. bind_rows() then appends the test rows to the training rows in merged.

2. Select mean and standard deviation measurements
   grep("mean|std", features$V2) identifies feature names containing either substring. Because the merged dataset starts with subject and activity columns, the script adds 2 to these feature positions when selecting columns. The original indices are retained for naming the selected features.

3. Apply descriptive activity labels
   The second column of merged is converted to a factor using activity_labels$V1 as the activity codes and activity_labels$V2 as the corresponding descriptive names.

4. Assign descriptive column names
   The first two columns are renamed subject and activity. The remaining columns receive the matching names from features$V2, using the original feature indices.

5. Create a tidy summary dataset
   The data is grouped by subject and activity. For each group, summarise(across(everything(), mean)) calculates the arithmetic mean of every selected measurement column. The grouping is then removed with .groups = "drop".

6. Export the result
   write.table() writes the tidy dataset to tidy_data.txt in the current R working directory, without row numbers. By default, write.table() uses space-separated fields and quotes character fields.

Output
------
File: tidy_data.txt
Each row represents one subject-activity combination present in the data. The first two columns identify the subject and activity, followed by the mean of each selected measurement for that combination.

Important notes
---------------
- The pattern "mean|std" matches any feature name containing either substring, including names such as meanFreq(). To select only names containing mean() or std(), use grep("mean\\(\\)|std\\(\\)", features$V2) in R source code (with doubled backslashes as shown).
- This script assumes the input data objects have already been imported; it does not load the raw files.
- The exported file is a summary dataset, not the full merged observation-level dataset.
