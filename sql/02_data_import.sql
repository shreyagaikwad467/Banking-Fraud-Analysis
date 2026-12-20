USE banking_fraud_analysis;

-- Check how many records have been imported
SELECT COUNT(*) AS imported_records
FROM transactions;

-- Check whether local CSV imports are enabled
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- Enable local CSV imports
SET GLOBAL local_infile = 1;

-- Verify the setting
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- Remove the incomplete imported records
TRUNCATE TABLE transactions;

-- Verify that the table is empty
SELECT COUNT(*) AS remaining_records
FROM transactions;

LOAD DATA LOCAL INFILE 'D:/Banking-Fraud-Analysis/data/banksim_analysis_ready.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(step, customer, age, gender, merchant, category, amount, fraud);

-- Total number of transactions
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- Check the first 10 records
SELECT *
FROM transactions
LIMIT 10;

-- Check for missing values
SELECT
    SUM(step IS NULL) AS missing_step,
    SUM(customer IS NULL) AS missing_customer,
    SUM(age IS NULL) AS missing_age,
    SUM(gender IS NULL) AS missing_gender,
    SUM(merchant IS NULL) AS missing_merchant,
    SUM(category IS NULL) AS missing_category,
    SUM(amount IS NULL) AS missing_amount,
    SUM(fraud IS NULL) AS missing_fraud
FROM transactions;

-- Check fraud distribution
SELECT
    fraud,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY fraud;