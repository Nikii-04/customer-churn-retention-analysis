# Power Query Documentation

## Project
Customer Churn & Retention Analysis

---

# Objective

The purpose of Power Query was to clean, transform, and prepare the customer churn dataset before creating dashboards in Excel and Power BI.

---

# Data Source

- Source: Customer Churn Dataset (1 Million Records)
- File Type: CSV
- Records: 1,000,000
- Columns: 37

---

# Power Query Steps

## Step 1: Import Dataset

- Open Excel
- Data → Get Data → From Text/CSV
- Select customer_churn_1M.csv
- Click Transform Data

---

## Step 2: Verify Data Types

Changed data types for all columns.

Examples:

| Column | Data Type |
|---------|-----------|
| customer_id | Text |
| signup_date | Date/Time |
| age | Whole Number |
| annual_income | Decimal Number |
| monthlycharges | Decimal Number |
| totalcharges | Decimal Number |
| churn | Whole Number |

---

## Step 3: Remove Duplicate Records

Duplicate records were checked using Customer ID.

Action:

Remove Rows → Remove Duplicates

No duplicate customer IDs were found.

---

## Step 4: Handle Missing Values

Checked all columns for missing values.

Handled missing values as follows:

| Column | Action |
|---------|--------|
| annual_income | Median |
| customer_satisfaction | Median |
| credit_score | Median |
| avg_monthly_gb | Median |
| num_complaints | Replaced with 0 |

---

## Step 5: Clean Text Columns

Applied the following transformations:

- Trim
- Clean
- Proper Case

Applied on:

- gender
- education
- contract
- payment_method
- marital_status

---

## Step 6: Validate Data

Validated:

- Age between 18 and 100
- Monthly Charges greater than 0
- Total Charges not negative
- Credit Score within valid range

No invalid records found.

---

## Step 7: Create Age Group

Created Age Group column.

Rules:

18–30 → Young Adult

31–50 → Adult

51–60 → Senior Adult

60+ → 60+

---

## Step 8: Create Income Group

Created Income Group column.

Rules:

0–30,000 → Low

30,001–60,000 → Medium

60,001–90,000 → High

Above 90,000 → Very High

---

## Step 9: Date Transformations

Extracted from signup_date:

- Signup Year
- Signup Month
- Month Name
- Quarter

---

## Step 10: Load Cleaned Dataset

Loaded cleaned dataset into Excel for:

- Pivot Tables
- Dashboard
- Power BI

---

# Output

The cleaned dataset was used for:

- Exploratory Data Analysis (Python)
- SQL Analysis
- Excel Dashboard
- Power BI Dashboard

---

# Benefits of Power Query

- Automated data cleaning
- Consistent transformations
- Faster data refresh
- Reduced manual effort
- Improved data quality

---

# Summary

Power Query was used to prepare the customer churn dataset by cleaning missing values, validating records, creating categorical columns, transforming date fields, and producing a reliable dataset for further analysis and dashboard development.