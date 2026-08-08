
-- 06_churn_analysis.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. Churn Distribution
SELECT Churn,
       COUNT(*) AS customers,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM telco_customer_churn),2) AS churn_percentage
FROM telco_customer_churn
GROUP BY Churn;

-- 2. Churn by Gender
SELECT Gender, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Gender, Churn
ORDER BY Gender;

-- 3. Churn by Senior Citizen
SELECT SeniorCitizen, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY SeniorCitizen, Churn;

-- 4. Churn by Contract
SELECT Contract, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Contract, Churn
ORDER BY Contract;

-- 5. Churn by Payment Method
SELECT PaymentMethod, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod;

-- 6. Churn by Internet Service
SELECT InternetService, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY InternetService, Churn;

-- 7. Churn by Tech Support
SELECT TechSupport, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY TechSupport, Churn;

-- 8. Churn by Online Security
SELECT OnlineSecurity, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY OnlineSecurity, Churn;

-- 9. Average Monthly Charges by Churn
SELECT Churn,
       ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charges
FROM telco_customer_churn
GROUP BY Churn;

-- 10. Average Tenure by Churn
SELECT Churn,
       ROUND(AVG(Tenure),2) AS avg_tenure
FROM telco_customer_churn
GROUP BY Churn;
