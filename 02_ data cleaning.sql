
-- 02_data_cleaning.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. Check missing values in TotalCharges
SELECT COUNT(*) AS missing_totalcharges
FROM telco_customer_churn
WHERE TotalCharges IS NULL;

-- 2. Check duplicate CustomerID
SELECT CustomerID, COUNT(*) AS duplicate_count
FROM telco_customer_churn
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- 3. Validate Gender values
SELECT DISTINCT Gender
FROM telco_customer_churn;

-- 4. Validate Contract values
SELECT DISTINCT Contract
FROM telco_customer_churn;

-- 5. Validate InternetService values
SELECT DISTINCT InternetService
FROM telco_customer_churn;

-- 6. Validate PaymentMethod values
SELECT DISTINCT PaymentMethod
FROM telco_customer_churn;

-- 7. Validate Churn values
SELECT DISTINCT Churn
FROM telco_customer_churn;

-- 8. Check negative MonthlyCharges
SELECT *
FROM telco_customer_churn
WHERE MonthlyCharges < 0;

-- 9. Check negative TotalCharges
SELECT *
FROM telco_customer_churn
WHERE TotalCharges < 0;

-- 10. Check invalid tenure
SELECT *
FROM telco_customer_churn
WHERE Tenure < 0;
