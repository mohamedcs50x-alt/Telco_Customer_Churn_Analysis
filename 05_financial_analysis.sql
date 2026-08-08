
-- 05_financial_analysis.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. Average Monthly Charges
SELECT ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charges
FROM telco_customer_churn;

-- 2. Average Total Charges
SELECT ROUND(AVG(TotalCharges),2) AS avg_total_charges
FROM telco_customer_churn;

-- 3. Average Tenure
SELECT ROUND(AVG(Tenure),2) AS avg_tenure
FROM telco_customer_churn;

-- 4. Minimum and Maximum Monthly Charges
SELECT MIN(MonthlyCharges) AS min_monthly,
       MAX(MonthlyCharges) AS max_monthly
FROM telco_customer_churn;

-- 5. Minimum and Maximum Total Charges
SELECT MIN(TotalCharges) AS min_total,
       MAX(TotalCharges) AS max_total
FROM telco_customer_churn;

-- 6. Total Revenue
SELECT ROUND(SUM(TotalCharges),2) AS total_revenue
FROM telco_customer_churn;

-- 7. Average Monthly Charges by Contract
SELECT Contract,
       ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charges
FROM telco_customer_churn
GROUP BY Contract
ORDER BY avg_monthly_charges DESC;

-- 8. Average Total Charges by Contract
SELECT Contract,
       ROUND(AVG(TotalCharges),2) AS avg_total_charges
FROM telco_customer_churn
GROUP BY Contract
ORDER BY avg_total_charges DESC;

-- 9. Top 10 Customers by Total Charges
SELECT CustomerID,
       TotalCharges
FROM telco_customer_churn
ORDER BY TotalCharges DESC
LIMIT 10;

-- 10. Bottom 10 Customers by Total Charges
SELECT CustomerID,
       TotalCharges
FROM telco_customer_churn
ORDER BY TotalCharges
LIMIT 10;
