library(readr)
library(dplyr)
library(pROC)
library(caret)

heart <- read_csv("data/raw/heart.csv",show_col_types = FALSE)
heart <- as.data.frame(heart)

head(heart)

remove_outliers <- function(df) {
  num_df <- heart[, sapply(df, is.numeric)]

  clean_vector <- function(x) {
    Q1 <- quantile(x, 0.25, na.rm = TRUE)
    Q3 <- quantile(x, 0.75, na.rm = TRUE)
    IQR <- Q3 - Q1
    lower <- Q1 - 1.5 * IQR
    upper <- Q3 + 1.5 * IQR
    return(x >= lower & x <= upper)
  }
  
  keep <- apply(num_df, 1, function(row) all(mapply(clean_vector, as.list(row))))
  
  return(heart[keep, ])
}

heart <- remove_outliers(heart)

# Séparer train/test
set.seed(123) 
train_index <- createDataPartition(heart$output, p = 0.8, list = FALSE)


train <- heart[train_index, ]
test  <- heart[-train_index, ]


dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)

write.csv(train, "data/processed/train.csv", row.names = FALSE)
write.csv(test,  "data/processed/test.csv",  row.names = FALSE)




