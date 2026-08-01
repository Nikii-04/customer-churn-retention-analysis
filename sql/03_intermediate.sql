SELECT *
FROM customer_data
WHERE annual_income > 100000;

SELECT customer_id, tenure
FROM customer_data
WHERE tenure BETWEEN 12 AND 36;

SELECT customer_id, contract
FROM customer_data
WHERE contract IN ('Monthly','One Year');

SELECT customer_id, payment_method
FROM customer_data
WHERE payment_method LIKE '%Credit%';

SELECT customer_id, customer_satisfaction
FROM customer_data
WHERE customer_satisfaction >=4;

SELECT customer_id
FROM customer_data
WHERE has_internet_service=1
AND has_online_security=1;

SELECT customer_id
FROM customer_data
WHERE has_internet_service=0
OR has_phone_service=0;

SELECT customer_id,gender
FROM customer_data
WHERE gender<>'Female';

SELECT
    customer_id,
    tenure,
    CASE
        WHEN tenure<12 THEN 'New Customer'
        WHEN tenure BETWEEN 12 AND 36 THEN 'Regular Customer'
        ELSE 'Loyal Customer'
    END AS customer_category
FROM customer_data;

SELECT
    customer_id,
    customer_satisfaction,
    CASE
        WHEN customer_satisfaction>=4 THEN 'High'
        WHEN customer_satisfaction=3 THEN 'Medium'
        ELSE 'Low'
    END AS satisfaction_level
FROM customer_data;

SELECT
    customer_id,
    monthlycharges,
    CASE
        WHEN monthlycharges<50 THEN 'Low'
        WHEN monthlycharges BETWEEN 50 AND 100 THEN 'Medium'
        ELSE 'High'
    END AS charge_category
FROM customer_data;

SELECT
    customer_id,
    CASE
        WHEN churn=1 THEN 'Churned'
        ELSE 'Active'
    END AS churn_status
FROM customer_data;

SELECT
    customer_id,
    credit_score,
    CASE
        WHEN credit_score<580 THEN 'Poor'
        WHEN credit_score<670 THEN 'Fair'
        WHEN credit_score<740 THEN 'Good'
        ELSE 'Excellent'
    END AS credit_category
FROM customer_data;

SELECT
    contract,
    COUNT(*) AS customers
FROM customer_data
GROUP BY contract
HAVING COUNT(*)>100000;

SELECT
    income_group,
    ROUND(AVG(churn)*100,2) AS churn_rate
FROM customer_data
GROUP BY income_group
HAVING AVG(churn)>0.25;

SELECT
    payment_method,
    SUM(totalcharges) AS revenue
FROM customer_data
GROUP BY payment_method
HAVING SUM(totalcharges)>50000000;

SELECT
    age_group,
    AVG(customer_satisfaction) AS avg_satisfaction
FROM customer_data
GROUP BY age_group
HAVING AVG(customer_satisfaction)<3;

SELECT
    contract,
    AVG(tenure) AS avg_tenure
FROM customer_data
GROUP BY contract
HAVING AVG(tenure)>24;

SELECT *
FROM customer_data
WHERE age>
(
    SELECT AVG(age)
    FROM customer_data
);

SELECT *
FROM customer_data
WHERE annual_income>
(
    SELECT AVG(annual_income)
    FROM customer_data
);

SELECT *
FROM customer_data
WHERE monthlycharges>
(
    SELECT AVG(monthlycharges)
    FROM customer_data
);

SELECT *
FROM customer_data
WHERE num_complaints>
(
    SELECT AVG(num_complaints)
    FROM customer_data
);

SELECT *
FROM customer_data
WHERE totalcharges>
(
    SELECT AVG(totalcharges)
    FROM customer_data
);

SELECT
    customer_id,
    contract,
    monthlycharges
FROM customer_data c1
WHERE monthlycharges>
(
    SELECT AVG(monthlycharges)
    FROM customer_data c2
    WHERE c1.contract=c2.contract
);

SELECT
    customer_id,
    age_group,
    customer_satisfaction
FROM customer_data c1
WHERE customer_satisfaction>
(
    SELECT AVG(customer_satisfaction)
    FROM customer_data c2
    WHERE c1.age_group=c2.age_group
);

SELECT
    customer_id,
    income_group,
    annual_income
FROM customer_data c1
WHERE annual_income>
(
    SELECT AVG(annual_income)
    FROM customer_data c2
    WHERE c1.income_group=c2.income_group
);

SELECT
    customer_id,
    UPPER(customer_id) AS upper_id,
    LENGTH(customer_id) AS id_length
FROM customer_data;

SELECT
    customer_id,
    LEFT(customer_id,4) AS first_four_characters
FROM customer_data;

SELECT
    YEAR(signup_date) AS signup_year,
    COUNT(*) AS customers
FROM customer_data
GROUP BY YEAR(signup_date)
ORDER BY signup_year;
