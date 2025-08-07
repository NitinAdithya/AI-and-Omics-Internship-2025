dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")

data<-read.csv(file.choose())
str(data)
#To convert gender into factor with two levels male or female
data$gender<-as.factor(data$gender)
str(data)
#To convert Diagnosis to factor (levels = c("Normal", "Cancer"))
data$diagnosis<-as.factor(data$diagnosis)
data$diagnosis<-factor(data$diagnosis, levels=c("Normal", "Cancer"))
str(data)
#Convert gender to 1 and 0(1 for female and 0 for male)
data$gender<-ifelse(data$gender=="Female", 1, 0)
str(data)
#Convert smokers to 1 and 0 (Yes=1 and No=0)
data$smoker<-ifelse(data$smoker=="Yes", 1, 0)
str(data)

#Putting Smoker in new variable smoking status
data$smoking_status<-data$smoker
str(data)

#Saving file in clean_data
write.csv(data, file="clean_data/patient_info_clean.csv")
