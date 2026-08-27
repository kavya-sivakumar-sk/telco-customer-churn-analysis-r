# Customer Churn Analysis using R

# Step 1: Set directory
setwd("C:/Users/KAVYA/Documents/Customer Churn Analysis")

# Step 2: List files
list.files()
list.files("churn")

# Step 3: Install Package
install.packages("randomForest")

# Step 4: Load Library
library(randomForest)

# Step 5: Import Dataset
customer_data <- read.csv("churn/WA_Fn-UseC_-Telco-Customer-Churn.csv")

# Step 6: View Dataset
View(customer_data)

# Step 7: Check Dataset Structure
str(customer_data)

# Step 8: Data Preprocessing
customer_data$TotalCharges <- trimws(customer_data$TotalCharges)
customer_data$TotalCharges[customer_data$TotalCharges == ""] <- NA
customer_data$TotalCharges <- as.numeric(customer_data$TotalCharges)
customer_data$Contract <- as.factor(customer_data$Contract)
customer_data$Churn <- as.factor(customer_data$Churn)
customer_data <- customer_data[complete.cases(customer_data), ]

# Step 9: Build Random Forest Model
model <- randomForest(
  Churn ~ tenure + MonthlyCharges + TotalCharges + Contract,
  data = customer_data,
  ntree = 100,
  importance = TRUE
)

# Step 10: Model Output
print(model)

# Step 11: Feature Importance Graph
varImpPlot(model)

# Step 12: Prediction
prediction <- predict(model)

# Step 13: Actual vs Predicted Table
result <- data.frame(
  Actual = customer_data$Churn,
  Predicted = prediction
)
print(result)

# Step 14: Accuracy
accuracy <- mean(prediction == customer_data$Churn)
accuracy

# Graph 1 – Churn Distribution
barplot(
  table(customer_data$Churn),
  main = "Customer Churn Distribution",
  xlab = "Churn",
  ylab = "Number of Customers",
  col = c("lightblue", "orange")
)

# Graph 2 – Contract Distribution
barplot(
  table(customer_data$Contract),
  main = "Contract Type Distribution",
  xlab = "Contract",
  ylab = "Number of Customers",
  col = c("lightgreen", "pink", "skyblue")
)

# Graph 3 – Tenure Distribution
hist(
  customer_data$tenure,
  main = "Tenure Distribution",
  xlab = "Tenure",
  col = "lightgreen"
)

# Graph 4 – Monthly Charges Distribution
hist(
  customer_data$MonthlyCharges,
  main = "Monthly Charges Distribution",
  xlab = "Monthly Charges",
  col = "lightblue"
)

# Graph 5 – Total Charges Distribution
hist(
  customer_data$TotalCharges,
  main = "Total Charges Distribution",
  xlab = "Total Charges",
  col = "orange"
)

# Graph 6 – Senior Citizen Distribution
barplot(
  table(customer_data$SeniorCitizen),
  main = "Senior Citizen Distribution",
  xlab = "Senior Citizen (0 = No, 1 = Yes)",
  ylab = "Number of Customers",
  col = c("cyan", "magenta")
)
