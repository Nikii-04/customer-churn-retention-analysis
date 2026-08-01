SELECT
    gender,
    COUNT(*) AS customers
FROM customer_data
GROUP BY gender;

SELECT
    gender,
    COUNT(*) AS customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY gender;

SELECT
    gender,
    COUNT(*) AS customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY gender;

SELECT
    age_group,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY age_group
ORDER BY churn_rate DESC;

SELECT
    income_group,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY income_group
ORDER BY churn_rate DESC;

SELECT
    education,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY education
ORDER BY churn_rate DESC;

SELECT
    marital_status,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY marital_status;

SELECT
    contract,
    COUNT(*) AS customers
FROM customer_data
GROUP BY contract;

SELECT
    contract,
    COUNT(*) AS customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY contract
ORDER BY churn_rate DESC;

SELECT
    contract,
    ROUND(SUM(totalcharges),2) AS revenue
FROM customer_data
GROUP BY contract
ORDER BY revenue DESC;

SELECT
    contract,
    ROUND(AVG(monthlycharges),2) AS avg_monthly_charge
FROM customer_data
GROUP BY contract;

SELECT
    contract,
    ROUND(AVG(tenure),2) AS avg_tenure
FROM customer_data
GROUP BY contract;

SELECT
    payment_method,
    COUNT(*) AS customers
FROM customer_data
GROUP BY payment_method;

SELECT
    payment_method,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY payment_method
ORDER BY churn_rate DESC;

SELECT
    payment_method,
    ROUND(SUM(totalcharges),2) AS revenue
FROM customer_data
GROUP BY payment_method;

SELECT
    payment_method,
    ROUND(AVG(monthlycharges),2) AS avg_monthly_charge
FROM customer_data
GROUP BY payment_method;

SELECT
    customer_satisfaction,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY customer_satisfaction
ORDER BY customer_satisfaction;

SELECT
    num_complaints,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY num_complaints
ORDER BY num_complaints;

SELECT
    num_service_calls,
    COUNT(*) AS customers,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY num_service_calls
ORDER BY num_service_calls;

SELECT
    num_complaints,
    ROUND(AVG(customer_satisfaction),2) AS avg_satisfaction
FROM customer_data
GROUP BY num_complaints;

SELECT
    num_service_calls,
    ROUND(AVG(customer_satisfaction),2) AS avg_satisfaction
FROM customer_data
GROUP BY num_service_calls;

SELECT
    income_group,
    ROUND(SUM(totalcharges),2) AS revenue
FROM customer_data
GROUP BY income_group;

SELECT
    age_group,
    ROUND(AVG(totalcharges),2) AS avg_revenue
FROM customer_data
GROUP BY age_group;

SELECT
    contract,
    ROUND(AVG(avg_monthly_gb),2) AS avg_data_usage
FROM customer_data
GROUP BY contract;

SELECT
    contract,
    ROUND(SUM(totalcharges),2) AS revenue_lost
FROM customer_data
WHERE churn=1
GROUP BY contract;

SELECT
    gender,
    ROUND(SUM(totalcharges),2) AS revenue_lost
FROM customer_data
WHERE churn=1
GROUP BY gender;

SELECT
    customer_id,
    monthlycharges,
    customer_satisfaction
FROM customer_data
WHERE monthlycharges >
(
    SELECT AVG(monthlycharges)
    FROM customer_data
)
AND customer_satisfaction < 3;

SELECT
    customer_id,
    num_complaints
FROM customer_data
WHERE num_complaints >
(
    SELECT AVG(num_complaints)
    FROM customer_data
);

SELECT
    customer_id,
    credit_score
FROM customer_data
WHERE credit_score < 600;

SELECT
    customer_id,
    totalcharges
FROM customer_data
ORDER BY totalcharges DESC
LIMIT 10;

SELECT
    customer_id,
    annual_income
FROM customer_data
ORDER BY annual_income DESC
LIMIT 10;
