
-- 01_data_understanding.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. View all records
SELECT *
FROM telco_customer_churn;

-- 2. Total number of customers
SELECT COUNT(*) AS total_customers
FROM telco_customer_churn;

-- 3. First 10 records
SELECT *
FROM telco_customer_churn
LIMIT 10;

-- 4. Last 10 records
SELECT *
FROM telco_customer_churn
ORDER BY CustomerID DESC
LIMIT 10;

-- 5. Unique customers
SELECT COUNT(DISTINCT CustomerID) AS unique_customers
FROM telco_customer_churn;

-- 6. Gender distribution
SELECT Gender,
       COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY Gender
ORDER BY total_customers DESC;

-- 7. Contract distribution
SELECT Contract,
       COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY Contract
ORDER BY total_customers DESC;

-- 8. Internet service distribution
SELECT InternetService,
       COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY InternetService
ORDER BY total_customers DESC;

-- 9. Payment method distribution
SELECT PaymentMethod,
       COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY PaymentMethod
ORDER BY total_customers DESC;

-- 10. Churn distribution
SELECT Churn,
       COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY Churn;
