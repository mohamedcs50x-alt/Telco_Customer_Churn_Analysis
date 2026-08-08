
-- 03_customer_analysis.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. Gender distribution
SELECT Gender, COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY Gender
ORDER BY total_customers DESC;

-- 2. Senior Citizen distribution
SELECT SeniorCitizen, COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY SeniorCitizen;

-- 3. Partner distribution
SELECT Partner, COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY Partner;

-- 4. Dependents distribution
SELECT Dependents, COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY Dependents;

-- 5. Average tenure by gender
SELECT Gender,
       ROUND(AVG(Tenure),2) AS avg_tenure
FROM telco_customer_churn
GROUP BY Gender;

-- 6. Average monthly charges by gender
SELECT Gender,
       ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charges
FROM telco_customer_churn
GROUP BY Gender;

-- 7. Churn by gender
SELECT Gender,
       Churn,
       COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Gender, Churn
ORDER BY Gender;

-- 8. Churn by senior citizen
SELECT SeniorCitizen,
       Churn,
       COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY SeniorCitizen, Churn;

-- 9. Churn by partner
SELECT Partner,
       Churn,
       COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Partner, Churn;

-- 10. Churn by dependents
SELECT Dependents,
       Churn,
       COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY Dependents, Churn;
