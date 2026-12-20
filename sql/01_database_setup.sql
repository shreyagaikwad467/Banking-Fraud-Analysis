-- Create the project database
CREATE DATABASE banking_fraud_analysis;

-- Select the database
USE banking_fraud_analysis;

-- Display the selected database
SELECT DATABASE();

-- Select the project database
USE banking_fraud_analysis;

-- Create the transactions table
CREATE TABLE transactions (
    step INT,
    customer VARCHAR(20),
    age VARCHAR(5),
    gender VARCHAR(5),
    merchant VARCHAR(20),
    category VARCHAR(50),
    amount DECIMAL(12, 2),
    fraud TINYINT
);

-- Display table structure
DESCRIBE transactions;