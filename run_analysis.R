library (dplyr)

#Note: This script assumes the input data objects have already been imported

# 1. Merges the training and the test sets to create one data set
train<-bind_cols(subject_train, y_train, X_train)
test<-bind_cols(subject_test,y_test, X_test)

merged<- bind_rows(train,test)

# 2. Extracts only the measurements on the mean and standard deviation for each measurement
indici<-c(grep("mean|std", features$V2))
merged<-select(merged, 1,2, all_of(indici+2))

# 3. Uses descriptive activity names to name the activities in the data set
merged[[2]] <- factor(merged[[2]], levels=activity_labels$V1,labels=activity_labels$V2)

# 4. Appropriately labels the data set with descriptive variable names
nomi<- c("subject","activity",features$V2[indici])
names(merged)<-nomi

# 5.  From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject
tidy<-merged%>%
  group_by(subject,activity)%>%
  summarise(across(everything(),mean), .groups="drop")

#final table
write.table(tidy, "tidy_data.txt", row.names=FALSE)