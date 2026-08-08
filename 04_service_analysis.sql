
-- 04_service_analysis.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. Phone Service distribution
SELECT PhoneService, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY PhoneService;

-- 2. Multiple Lines distribution
SELECT MultipleLines, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY MultipleLines;

-- 3. Internet Service distribution
SELECT InternetService, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY InternetService;

-- 4. Online Security distribution
SELECT OnlineSecurity, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY OnlineSecurity;

-- 5. Online Backup distribution
SELECT OnlineBackup, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY OnlineBackup;

-- 6. Device Protection distribution
SELECT DeviceProtection, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY DeviceProtection;

-- 7. Tech Support distribution
SELECT TechSupport, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY TechSupport;

-- 8. Streaming TV distribution
SELECT StreamingTV, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY StreamingTV;

-- 9. Streaming Movies distribution
SELECT StreamingMovies, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY StreamingMovies;

-- 10. Churn by Internet Service
SELECT InternetService, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY InternetService, Churn
ORDER BY InternetService;

-- 11. Churn by Tech Support
SELECT TechSupport, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY TechSupport, Churn;

-- 12. Churn by Online Security
SELECT OnlineSecurity, Churn, COUNT(*) AS customers
FROM telco_customer_churn
GROUP BY OnlineSecurity, Churn;
