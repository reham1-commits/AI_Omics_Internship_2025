
R version 4.4.1 (2024-06-14) -- "Race for Your Life"
Copyright (C) 2024 The R Foundation for Statistical Computing
Platform: aarch64-apple-darwin20

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

> dir.create("raw_data")
> dir.create("clean_data")
> dir.create("scripts")
> dir.create("results")
> dir.create("plots")
> url <- "https://raw.githubusercontent.com/AI-Biotechnology-Bioinformatics/AI_and_Omics_Research_Internship_2025/main/patient_info.csv"
> 
  > # Download the file to your raw_data folder
  > download.file(url, destfile = "raw_data/patient_info.csv", method = "curl")
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
100   825  100   825    0     0   2384      0 --:--:-- --:--:-- --:--:--  2391
> 
  > # Load the dataset
  > df <- read.csv("raw_data/patient_info.csv", stringsAsFactors = FALSE)
> 
  > # Inspect
  > str(df)
'data.frame':	20 obs. of  6 variables:
  $ patient_id: chr  "P001" "P002" "P003" "P004" ...
$ age       : int  34 28 45 39 50 30 41 36 55 29 ...
$ gender    : chr  "Male" "Female" "Female" "Male" ...
$ diagnosis : chr  "Cancer" "Normal" "Cancer" "Normal" ...
$ bmi       : num  22.5 20.3 26.7 23.8 27.1 21.9 25.4 24.2 28.6 19.8 ...
$ smoker    : chr  "Yes" "No" "Yes" "No" ...
> head(df)
patient_id age gender diagnosis  bmi smoker
1       P001  34   Male    Cancer 22.5    Yes
2       P002  28 Female    Normal 20.3     No
3       P003  45 Female    Cancer 26.7    Yes
4       P004  39   Male    Normal 23.8     No
5       P005  50 Female    Cancer 27.1    Yes
6       P006  30   Male    Normal 21.9     No
> 
  > # Define the GitHub raw link
  > url <- "https://raw.githubusercontent.com/AI-Biotechnology-Bioinformatics/AI_and_Omics_Research_Internship_2025/main/patient_info.csv"
> 
  > # Download the CSV file into the raw_data folder
  > download.file(url, destfile = "raw_data/patient_info.csv", method = "curl")
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
100   825  100   825    0     0   4975      0 --:--:-- --:--:-- --:--:--  5000
> 
  > # Load the data from the downloaded file
  > df <- read.csv("raw_data/patient_info.csv", stringsAsFactors = FALSE)
> 
  > # Inspect structure and summary
  > str(df)
'data.frame':	20 obs. of  6 variables:
  $ patient_id: chr  "P001" "P002" "P003" "P004" ...
$ age       : int  34 28 45 39 50 30 41 36 55 29 ...
$ gender    : chr  "Male" "Female" "Female" "Male" ...
$ diagnosis : chr  "Cancer" "Normal" "Cancer" "Normal" ...
$ bmi       : num  22.5 20.3 26.7 23.8 27.1 21.9 25.4 24.2 28.6 19.8 ...
$ smoker    : chr  "Yes" "No" "Yes" "No" ...
> summary(df)
patient_id             age           gender           diagnosis              bmi       
Length:20          Min.   :26.00   Length:20          Length:20          Min.   :19.80  
Class :character   1st Qu.:32.50   Class :character   Class :character   1st Qu.:22.40  
Mode  :character   Median :38.50   Mode  :character   Mode  :character   Median :24.25  
Mean   :38.95                                         Mean   :24.32  
3rd Qu.:45.25                                         3rd Qu.:26.25  
Max.   :55.00                                         Max.   :28.60  
smoker         
Length:20         
Class :character  
Mode  :character  



> head(df)
patient_id age gender diagnosis  bmi smoker
1       P001  34   Male    Cancer 22.5    Yes
2       P002  28 Female    Normal 20.3     No
3       P003  45 Female    Cancer 26.7    Yes
4       P004  39   Male    Normal 23.8     No
5       P005  50 Female    Cancer 27.1    Yes
6       P006  30   Male    Normal 21.9     No
> 
  > names(df)
[1] "patient_id" "age"        "gender"     "diagnosis"  "bmi"        "smoker"    
> 
  > # Convert age to numeric (if not already)
  > df$age <- as.numeric(df$age)
> 
  > # Convert gender to factor
  > df$gender <- as.factor(df$gender)
> 
  > # Create binary smoking variable: 1 for "Yes", 0 for "No"
  > df$smoker_binary <- ifelse(df$smoker == "Yes", 1, 0)
> df$smoker_binary <- as.factor(df$smoker_binary)
> 
  > write.csv(df, "clean_data/patient_info_clean.csv", row.names = FALSE)