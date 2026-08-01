USE customer_churn;

SELECT COUNT(*) AS Total_Customers
FROM customer_data;
SELECT VERSION();
USE customer_churn;

SHOW TABLES;

-- ==========================================
-- Customer Churn & Retention Analysis
-- File: 03_import_data.sql
-- Purpose: Import cleaned CSV data into MySQL
-- ==========================================

USE customer_churn;

-- Verify table is empty before import
SELECT COUNT(*) AS total_rows
FROM customer_data;

-- Import is performed using Python (import_mysql.py)
-- because LOAD DATA LOCAL INFILE was restricted
-- and the dataset contains 1,000,000 records.

-- Verify successful import
SELECT COUNT(*) AS total_rows
FROM customer_data;

-- Preview imported data
SELECT *
FROM customer_data
LIMIT 10;

-- Verify column names
DESCRIBE customer_data;

-- Check data types
SHOW COLUMNS
FROM customer_data;

-- Check NULL values
SELECT
SUM(customer_id IS NULL) customer_id,
SUM(signup_date IS NULL) signup_date,
SUM(age IS NULL) age,
SUM(gender IS NULL) gender,
SUM(annual_income IS NULL) annual_income,
SUM(churn IS NULL) churn
FROM customer_data;

-- Verify duplicate customer IDs
SELECT customer_id,
COUNT(*)
FROM customer_data
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS active_customers
FROM customer_data
WHERE churn = 0;

SELECT
    COUNT(*) AS churned_customers
FROM customer_data
WHERE churn = 1;

SELECT
    ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM customer_data;

SELECT
    ROUND((1 - AVG(churn)) * 100, 2) AS retention_rate
FROM customer_data;


SELECT
    ROUND(SUM(totalcharges), 2) AS total_revenue
FROM customer_data;


SELECT
    ROUND(SUM(totalcharges), 2) AS revenue_lost
FROM customer_data
WHERE churn = 1;

SELECT
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charges
FROM customer_data;

SELECT
    ROUND(AVG(totalcharges), 2) AS avg_total_charges
FROM customer_data;

SELECT
    ROUND(AVG(tenure), 2) AS avg_tenure
FROM customer_data;

SELECT
    ROUND(AVG(annual_income), 2) AS avg_annual_income
FROM customer_data;

SELECT
    ROUND(AVG(customer_satisfaction), 2) AS avg_customer_satisfaction
FROM customer_data;

SELECT
    ROUND(AVG(credit_score), 2) AS avg_credit_score
FROM customer_data;

SELECT
    ROUND(AVG(avg_monthly_gb), 2) AS avg_monthly_data_usage
FROM customer_data;

SELECT
    ROUND(AVG(num_service_calls), 2) AS avg_service_calls
FROM customer_data;
