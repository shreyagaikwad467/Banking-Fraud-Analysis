USE banking_fraud_analysis;

-- Total number of transactions
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- Total number of unique customers
SELECT COUNT(DISTINCT customer) AS unique_customers
FROM transactions;

-- Total number of unique merchants
SELECT COUNT(DISTINCT merchant) AS unique_merchants
FROM transactions;

-- Total transaction amount
SELECT ROUND(SUM(amount), 2) AS total_transaction_amount
FROM transactions;

-- Average transaction amount
SELECT ROUND(AVG(amount), 2) AS average_transaction_amount
FROM transactions;

-- Minimum and maximum transaction amount
SELECT
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount
FROM transactions;

-- Transaction time-step range
SELECT
    MIN(step) AS first_step,
    MAX(step) AS last_step
FROM transactions;

-- Total legitimate and fraudulent transactions
SELECT
    CASE
        WHEN fraud = 1 THEN 'Fraudulent'
        ELSE 'Legitimate'
    END AS transaction_type,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY fraud;

-- Fraud percentage
SELECT
    ROUND(
        SUM(CASE WHEN fraud = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions;

-- Average transaction amount by fraud status
SELECT
    CASE
        WHEN fraud = 1 THEN 'Fraudulent'
        ELSE 'Legitimate'
    END AS transaction_type,
    ROUND(AVG(amount), 2) AS average_amount
FROM transactions
GROUP BY fraud;

-- Total transaction amount by fraud status
SELECT
    CASE
        WHEN fraud = 1 THEN 'Fraudulent'
        ELSE 'Legitimate'
    END AS transaction_type,
    ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY fraud;

-- Highest fraudulent transaction
SELECT
    customer,
    merchant,
    category,
    amount
FROM transactions
WHERE fraud = 1
ORDER BY amount DESC
LIMIT 1;

-- Total transactions by category
SELECT
    category,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY category
ORDER BY total_transactions DESC;

-- Fraudulent transactions by category
SELECT
    category,
    COUNT(*) AS fraudulent_transactions
FROM transactions
WHERE fraud = 1
GROUP BY category
ORDER BY fraudulent_transactions DESC;

-- Fraud percentage by category
SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY category
ORDER BY fraud_percentage DESC;

-- Total fraudulent transaction amount by category
SELECT
    category,
    ROUND(
        SUM(CASE
            WHEN fraud = 1 THEN amount
            ELSE 0
        END), 2
    ) AS fraudulent_amount
FROM transactions
GROUP BY category
ORDER BY fraudulent_amount DESC;

-- Total transactions by merchant
SELECT
    merchant,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY merchant
ORDER BY total_transactions DESC;

-- Fraudulent transactions by merchant
SELECT
    merchant,
    COUNT(*) AS fraudulent_transactions
FROM transactions
WHERE fraud = 1
GROUP BY merchant
ORDER BY fraudulent_transactions DESC;

-- Fraud percentage by merchant
SELECT
    merchant,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY merchant
ORDER BY fraud_percentage DESC;

-- Top 10 merchants with the highest fraud counts
SELECT
    merchant,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY merchant
ORDER BY fraudulent_transactions DESC
LIMIT 10;

-- Total fraudulent transaction amount by merchant
SELECT
    merchant,
    ROUND(
        SUM(CASE
            WHEN fraud = 1 THEN amount
            ELSE 0
        END), 2
    ) AS fraudulent_amount
FROM transactions
GROUP BY merchant
ORDER BY fraudulent_amount DESC;

-- Total transactions by customer
SELECT
    customer,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY customer
ORDER BY total_transactions DESC
LIMIT 10;

-- Customers with the highest fraud counts
SELECT
    customer,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY customer
ORDER BY fraudulent_transactions DESC
LIMIT 10;

-- Customers with the highest fraud percentages
-- Considering only customers with at least 10 transactions
SELECT
    customer,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY customer
HAVING COUNT(*) >= 10
ORDER BY fraud_percentage DESC
LIMIT 10;

-- Average transaction amount by customer
SELECT
    customer,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount), 2) AS average_amount
FROM transactions
GROUP BY customer
ORDER BY average_amount DESC
LIMIT 10;

-- Total fraudulent transaction amount by customer
SELECT
    customer,
    COUNT(*) AS fraudulent_transactions,
    ROUND(SUM(amount), 2) AS fraudulent_amount
FROM transactions
WHERE fraud = 1
GROUP BY customer
ORDER BY fraudulent_amount DESC
LIMIT 10;

-- Transaction distribution by age group
SELECT
    age,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY age
ORDER BY age;

-- Fraud analysis by age group
SELECT
    age,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY age
ORDER BY fraud_percentage DESC;

-- Transaction distribution by gender
SELECT
    gender,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY gender
ORDER BY total_transactions DESC;

-- Fraud analysis by gender
SELECT
    gender,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY gender
ORDER BY fraud_percentage DESC;

-- Average transaction amount by age and gender
SELECT
    age,
    gender,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount), 2) AS average_amount
FROM transactions
GROUP BY age, gender
ORDER BY age, gender;

-- Transaction volume by time step
SELECT
    step,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY step
ORDER BY step;

-- Fraudulent transactions by time step
SELECT
    step,
    SUM(fraud) AS fraudulent_transactions
FROM transactions
GROUP BY step
ORDER BY step;

-- Fraud rate by time step
SELECT
    step,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY step
ORDER BY step;

-- Top 10 time steps by transaction volume
SELECT
    step,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY step
ORDER BY total_transactions DESC
LIMIT 10;

-- Top 10 time steps by fraud rate
SELECT
    step,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY step
ORDER BY fraud_percentage DESC
LIMIT 10;

-- Transaction amount statistics by fraud status
SELECT
    fraud,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount), 2) AS average_amount,
    ROUND(MIN(amount), 2) AS minimum_amount,
    ROUND(MAX(amount), 2) AS maximum_amount,
    ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY fraud;

-- Transaction distribution by amount range
SELECT
    CASE
        WHEN amount < 50 THEN 'Below 50'
        WHEN amount < 100 THEN '50-99.99'
        WHEN amount < 500 THEN '100-499.99'
        WHEN amount < 1000 THEN '500-999.99'
        ELSE '1000 and above'
    END AS amount_range,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraudulent_transactions,
    ROUND(
        SUM(fraud) * 100.0 / COUNT(*), 2
    ) AS fraud_percentage
FROM transactions
GROUP BY amount_range
ORDER BY
    CASE amount_range
        WHEN 'Below 50' THEN 1
        WHEN '50-99.99' THEN 2
        WHEN '100-499.99' THEN 3
        WHEN '500-999.99' THEN 4
        ELSE 5
    END;

-- Fraudulent transaction amounts by range
SELECT
    CASE
        WHEN amount < 50 THEN 'Below 50'
        WHEN amount < 100 THEN '50-99.99'
        WHEN amount < 500 THEN '100-499.99'
        WHEN amount < 1000 THEN '500-999.99'
        ELSE '1000 and above'
    END AS amount_range,
    COUNT(*) AS fraudulent_transactions,
    ROUND(SUM(amount), 2) AS total_fraud_amount
FROM transactions
WHERE fraud = 1
GROUP BY amount_range
ORDER BY total_fraud_amount DESC;