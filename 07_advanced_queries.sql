
-- 07_advanced_queries.sql
-- Project: Telco Customer Churn Analysis
-- ==========================================

-- 1. Categorize customers by Monthly Charges
SELECT CustomerID,
       MonthlyCharges,
       CASE
           WHEN MonthlyCharges < 35 THEN 'Low'
           WHEN MonthlyCharges BETWEEN 35 AND 70 THEN 'Medium'
           ELSE 'High'
       END AS charge_category
FROM telco_customer_churn;

-- 2. Categorize customers by Tenure
SELECT CustomerID,
       Tenure,
       CASE
           WHEN Tenure <= 12 THEN 'New'
           WHEN Tenure <= 48 THEN 'Regular'
           ELSE 'Loyal'
       END AS customer_segment
FROM telco_customer_churn;

-- 3. Rank customers by Total Charges
SELECT CustomerID,
       TotalCharges,
       RANK() OVER (ORDER BY TotalCharges DESC) AS customer_rank
FROM telco_customer_churn;

-- 4. Dense Rank customers
SELECT CustomerID,
       TotalCharges,
       DENSE_RANK() OVER (ORDER BY TotalCharges DESC) AS dense_rank
FROM telco_customer_churn;

-- 5. Row Number
SELECT CustomerID,
       TotalCharges,
       ROW_NUMBER() OVER (ORDER BY TotalCharges DESC) AS row_num
FROM telco_customer_churn;

-- 6. Quartiles using NTILE
SELECT CustomerID,
       TotalCharges,
       NTILE(4) OVER (ORDER BY TotalCharges DESC) AS quartile
FROM telco_customer_churn;

-- 7. Average Monthly Charges by Contract (CTE)
WITH contract_avg AS (
    SELECT Contract,
           ROUND(AVG(MonthlyCharges),2) AS avg_monthly
    FROM telco_customer_churn
    GROUP BY Contract
)
SELECT *
FROM contract_avg
ORDER BY avg_monthly DESC;

-- 8. Churn Percentage by Contract
SELECT Contract,
       ROUND(
           SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
           2
       ) AS churn_rate
FROM telco_customer_churn
GROUP BY Contract
ORDER BY churn_rate DESC;

-- 9. Top 5 customers in each Contract
SELECT *
FROM (
    SELECT CustomerID,
           Contract,
           TotalCharges,
           ROW_NUMBER() OVER(PARTITION BY Contract ORDER BY TotalCharges DESC) AS rn
    FROM telco_customer_churn
) t
WHERE rn <= 5;

-- 10. Running Total of Total Charges
SELECT CustomerID,
       TotalCharges,
       SUM(TotalCharges) OVER(ORDER BY TotalCharges DESC) AS running_total
FROM telco_customer_churn;
