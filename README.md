# Customer Churn & Retention Analysis

# Dataset

The datasets are not included in this repository because GitHub has a file size limit of 100 MB.

You can download them using the links below.

## Raw Dataset

- **customer_churn_1M.csv**
- Download: https://drive.google.com/file/d/1fNXoRwI1fNwmlHzym6dT8aSty7-I2p5P/view?usp=sharing

## Cleaned Dataset

- **customer_churn_clean_python.csv**
- Download: https://drive.google.com/file/d/yyyyyyyy/view?usp=sharing

## Power BI Dashboard

https://drive.google.com/file/d/1EC62qGx5BQWebucE9bC8S1PVK48EhJrC/view?usp=sharing

## Excel work

https://docs.google.com/spreadsheets/d/1oJVGdfeWSn8CdxpU7ZMv-pFBH6eDCzAo/edit?usp=sharing&ouid=111211087307115383838&rtpof=true&sd=true

## Project Overview

This project analyzes customer churn using Python, MySQL, Excel, and Power BI. The objective is to identify factors affecting customer retention, perform exploratory data analysis, generate business insights, and build interactive dashboards for decision-making.

---

## Problem Statement

Customer churn directly impacts business revenue and customer retention. This project analyzes customer behavior, service usage, contract types, payment methods, customer satisfaction, and other factors to identify patterns associated with churn.

---

## Dataset

- Dataset: Customer Churn Dataset
- Records: 1,000,000
- Features: 37
- Format: CSV

The dataset contains customer demographic information, subscription details, service usage, billing information, complaints, customer satisfaction, and churn status.

---

# Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- Microsoft Excel
- Power Query
- Power BI
- Git
- GitHub
- VS Code
- Jupyter Notebook

---

# Project Workflow

```
Dataset
    │
    ▼
Data Cleaning (Excel + Power Query)
    │
    ▼
SQL Analysis (MySQL)
    │
    ▼
Python EDA & Statistics
    │
    ▼
Business Insights
    │
    ▼
Excel Dashboard
    │
    ▼
Power BI Dashboard
```

---

# Repository Structure

```
customer-churn-retention-analysis/

│
├── data/
│
├── excel/
│   ├── customer_churn.xlsx
│   └── Power_Query_Steps.md
│
├── images/
│
├── notebooks/
│   ├── 01_data_loading.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_eda.ipynb
│   ├── 04_statistics.ipynb
│   ├── 05_feature_engineering.ipynb
│   ├── 06_machine_learning.ipynb
│   └── 07_model_evaluation.ipynb
│
├── powerbi/
│   └── Customer_Churn.pbix
│
├── reports/
│   └── Project_Report.docx
│
├── sql/
│   ├── 01_basic.sql
│   ├── 02_business_analysis.sql
│   └── 03_intermediate_sql.sql
│
└── README.md
```

---

# Data Cleaning

The dataset was cleaned using Power Query and Python.

Cleaning steps included:

- Verified data types
- Checked missing values
- Removed duplicate records
- Created Age Groups
- Created Income Groups
- Extracted Year, Month and Quarter from Signup Date
- Validated business rules
- Exported cleaned dataset

---

# SQL Analysis

Performed SQL analysis using MySQL.

Covered concepts:

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- CASE Statements
- Joins
- Subqueries
- Window Functions
- Common Table Expressions (CTEs)

---

# Exploratory Data Analysis (Python)

Performed EDA using Pandas, Matplotlib, and Seaborn.

Analysis included:

- Summary statistics
- Missing value analysis
- Distribution plots
- Count plots
- Histograms
- Boxplots
- Scatter plots
- Correlation analysis
- Crosstab analysis

---

# Statistical Analysis

Calculated and interpreted:

- Mean
- Median
- Mode
- Variance
- Standard Deviation
- Quartiles
- Interquartile Range (IQR)
- Skewness
- Kurtosis
- Correlation

---

# Excel Dashboard

The Excel dashboard includes:

- KPI Cards
- Pivot Tables
- Interactive Charts
- Slicers
- Revenue Analysis
- Customer Segmentation
- Contract Analysis
- Payment Method Analysis

Documentation for Power Query transformations is available in:

```
excel/Power_Query_Steps.md
```

---

# Power BI Dashboard

The Power BI dashboard contains:

- Executive KPI Dashboard
- Churn Analysis
- Revenue Analysis
- Customer Demographics
- Contract Analysis
- Customer Satisfaction
- Complaint Analysis
- Interactive Filters

---

# Key Business Insights

- Customers with month-to-month contracts have higher churn compared to long-term contracts.
- Customers with lower satisfaction scores are more likely to churn.
- Higher complaint counts are associated with increased churn.
- Long-tenure customers generally show better retention.
- Revenue is concentrated among customers on longer contract plans.
- Payment methods and contract types influence customer retention.

---

# Dashboard Screenshots

## Excel Dashboard

![Excel Dashboard](images/excel_dashboard.png)

---

## Power BI Dashboard

### Executive Dashboard

![Power BI Page 1](images/powerbi_dashboard_page1.png)

### Customer Analysis

![Power BI Page 2](images/powerbi_dashboard_page2.png)

### Revenue Analysis

![Power BI Page 3](images/powerbi_dashboard_page3.png)

### Customer Segmentation

![Power BI Page 4](images/powerbi_dashboard_page4.png)

---

# Future Improvements

- Build predictive churn models
- Compare multiple machine learning algorithms
- Deploy the model using Streamlit
- Automate dashboard refresh
- Connect dashboards directly to MySQL

---

# Author

**Nikita Magar**

Final-Year Electronics and Computer Engineering Student

Interested in Data Analytics, Business Intelligence, Python, SQL, Excel, and Power BI.

GitHub: https://github.com/Nikii-04