Customer Churn Analysis using R

Project Overview

This project focuses on analyzing customer churn using R and the Random Forest machine learning algorithm.

The objective is to understand customer churn patterns and predict customer churn using customer tenure monthly charges total charges and contract type.

Dataset

The project uses the Telco Customer Churn dataset.

Records 7043

Variables 21

Technologies Used

R Programming

Random Forest

Data Preprocessing

Data Visualization

Machine Learning

Data Preprocessing

The following preprocessing steps were performed

Handled missing values in TotalCharges

Converted TotalCharges into numeric format

Converted Contract into factor

Converted Churn into factor

Removed incomplete records

Machine Learning Model

Random Forest classification was used for customer churn prediction.

Features Used

tenure

MonthlyCharges

TotalCharges

Contract

Model Configuration

Algorithm Random Forest

Number of Trees 100

Type Classification

Model Output

The Random Forest model produced an OOB estimate of error rate of 23.19 percent.

Confusion Matrix

No 4468 695

Yes 936 933

Accuracy

The model achieved an accuracy of 76.81 percent.

Accuracy value 0.7680603

Visualizations

The project includes

Feature Importance Graph

Customer Churn Distribution

Contract Type Distribution

Tenure Distribution

Monthly Charges Distribution

Total Charges Distribution

Senior Citizen Distribution

Project Files

customer_churn_analysis.R

Customer_Churn_Analysis_Output.pdf

README.md

Conclusion

This project demonstrates the use of R and Random Forest classfication for customer churn analysis. The model uses customer tenture monthly charge total charges and
contract type to analyse and predict customers churn.

Conclusion
This project demonstrates the use of R and Rando
The model uses customer tenure monthly charges total charges and contract type to analyze and predict customer churn.
