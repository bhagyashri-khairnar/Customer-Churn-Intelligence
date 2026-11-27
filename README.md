# Customer Churn Intelligence & Predictive Retention System

## 1. Project Overview

The Customer Churn Intelligence & Predictive Retention System is a data analytics and machine learning project developed to identify customer churn patterns and predict customers who are likely to leave a telecommunications company.

The project combines Python, SQL, exploratory data analysis, data visualization, and machine learning to generate actionable business insights and support customer retention strategies.

## 2. Business Problem

Customer churn is a major challenge for telecommunications companies because losing customers can affect revenue and long-term business growth.

The objective of this project is to:
- Analyze customer churn patterns.
- Identify customer segments with high churn rates.
- Understand factors associated with customer churn.
- Predict potential customer churn.
- Categorize customers into low, medium, and high-risk groups.
- Recommend data-driven customer retention strategies.

## 3. Dataset Information

**Dataset:** IBM Telco Customer Churn

**Source:** IBM Telco Customer Churn Dataset

**Records:** 7,043 customers

**Features:** 21 columns

The dataset includes customer demographics, account information, services, contract types, payment methods, monthly charges, total charges, and churn status.

## 4. Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- SQL (SQLite)
- Jupyter Notebook
- Joblib
- VS Code

## 5. Project Workflow

### Data Collection and Cleaning
- Imported the telecom customer dataset.
- Checked data types, missing values, and duplicate records.
- Converted TotalCharges into numeric format.
- Handled 11 missing values created during conversion by replacing them with zero because those records had zero tenure.

### Exploratory Data Analysis
- Analyzed customer churn distribution.
- Examined churn by contract type.
- Examined churn by payment method.
- Analyzed customer tenure and monthly charges.
- Created a numerical correlation heatmap.

### SQL Analysis
Performed business analysis using:
- SELECT, WHERE, and ORDER BY
- GROUP BY and aggregate functions
- CASE WHEN statements
- Common Table Expressions (CTEs)
- Subqueries
- Window functions and RANK()
- Revenue-at-risk analysis

### Machine Learning
Developed and evaluated two classification models:
1. Logistic Regression
2. Random Forest Classifier

Applied:
- Train-test split
- One-hot encoding
- Feature scaling
- Class balancing
- Model evaluation

### Customer Risk Prediction
Generated customer-level predictions and classified customers into:
- Low Risk
- Medium Risk
- High Risk

### Feature Importance
Identified the top 10 features used by the Random Forest model for predicting customer churn.

## 6. Key Business Findings

- Overall customer churn rate: 26.54%.
- Month-to-month contract churn rate: 42.71%.
- One-year contract churn rate: 11.27%.
- Two-year contract churn rate: 2.83%.
- Electronic check payment churn rate: 45.29%.
- Customer tenure was the most influential feature in the Random Forest model.

## 7. Machine Learning Model Performance

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | 73.81% | 75.80% |
| Precision | 50.43% | 53.08% |
| Recall | 78.34% | 75.94% |
| F1-Score | 61.36% | 62.49% |
| ROC-AUC | 84.16% | 83.73% |

**Selected Model:** Random Forest Classifier

Random Forest was selected as the primary model because it achieved better accuracy, precision, and F1-score. Logistic Regression achieved slightly higher recall and ROC-AUC.

## 8. Customer Risk Distribution

The test dataset contained 1,409 customers.

| Risk Category | Customer Count | Percentage |
|---|---:|---:|
| High Risk | 422 | 29.95% |
| Medium Risk | 334 | 23.70% |
| Low Risk | 653 | 46.34% |

## 9. Business Recommendations

1. Develop targeted retention campaigns for month-to-month contract customers.
2. Investigate the customer experience of electronic check payment users.
3. Introduce onboarding programs for customers with shorter tenure.
4. Prioritize high-risk customers for proactive retention support.
5. Review online security and technical support services to identify possible improvements.

## 10. Project Structure

```text
Customer_Churn_Intelligence/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── data_download/
│   └── download_data.py
│
├── notebooks/
│   └── customer_churn_analysis.ipynb
│
├── sql/
│   └── churn_analysis.sql
│
├── outputs/
│   ├── charts/
│   ├── model/
│   ├── churn.db
│   └── customer_churn_predictions.csv
│
├── README.md
└── requirements.txt
```

## 11. How to Run the Project

1. Clone or download this repository.
2. Create and activate a Python virtual environment.
3. Install dependencies:

```bash
pip install -r requirements.txt
```

4. Download the dataset using the provided data download script, if the raw dataset is not already present.
5. Open the Jupyter Notebook:

```bash
jupyter notebook
```

6. Open `notebooks/customer_churn_analysis.ipynb` and run the cells in order.

## 12. Project Limitations

- Model performance depends on the quality and characteristics of the available dataset.
- The dataset represents historical customer information.
- Risk categories use analyst-defined probability thresholds.
- Feature importance indicates model reliance, not causal relationships.
- Model predictions should be validated before being used for real customer retention decisions.

## 13. Conclusion
This project demonstrates how Python, SQL, data analysis, and visualization can be used to understand customer churn patterns, identify high-risk customers, and generate insights that support better customer retention strategies. It provided practical experience in data cleaning, SQL analysis, visualization, and building a complete data analytics project.
## 14. Project Visualizations

### 1. Customer Churn Distribution
![Churn Distribution](outputs/charts/churn_distribution.png)

### 2. Contract-Wise Churn Analysis
![Contract Wise Churn](outputs/charts/contract_wise_churn.png)

### 3. Payment Method Churn Analysis
![Payment Method Churn](outputs/charts/payment_method_churn.png)

### 4. Customer Correlation Heatmap
![Correlation Heatmap](outputs/charts/customer_correlation_heatmap.png)

### 5. Machine Learning Model Performance
![Model Performance](outputs/charts/model_performance_comparison.png)

### 6. Customer Churn Risk Distribution
![Churn Risk Distribution](outputs/charts/churn_risk_distribution.png)

### 7. Top 10 Feature Importance
![Feature Importance](outputs/charts/top_10_feature_importance.png)