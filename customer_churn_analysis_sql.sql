-- ==========================================
-- PROJECT: CUSTOMER CHURN ANALYSIS
-- PHASE 1: DATA EXPLORATION
-- TASK 1: UNDERSTANDING DATASET STRUCTURE
-- ==========================================

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Customer_Churn_Cleaned'
ORDER BY ORDINAL_POSITION;

-- ==========================================
-- TASK 2: VIEW SAMPLE CUSTOMER RECORDS
-- ==========================================

SELECT TOP 5 *
FROM dbo.Customer_Churn_Cleaned;

-- ==========================================
--TASK 3: COUNT TOTAL CUSTOMERS
-- ==========================================
SELECT COUNT(customerID)
FROM dbo.customer_churn_cleaned;

-- ==========================================
-- TASK 4: IDENTIFY UNIQUE CHURN VALUES
-- ==========================================
SELECT DISTINCT(churn)
FROM dbo.customer_churn_cleaned;

-- ==========================================
-- TASK 5: COUNT CHURNED CUSTOMERS
-- ==========================================
SELECT COUNT(churn) AS churned_customers
FROM dbo.customer_churn_cleaned
WHERE churn = 1;

-- ==========================================
-- TASK 6: COUNT RETAINED CUSTOMERS
-- ==========================================
SELECT COUNT(churn) AS retained_customers
FROM dbo.customer_churn_cleaned
WHERE churn = 0

-- ==========================================
-- TASK 7: CALCULATE OVERALL CHURN RATE
-- ==========================================
SELECT SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned;
 
 -- ==========================================
-- TASK 8: CALCULATE OVERALL RETENTION RATE
-- ==========================================
SELECT SUM(CASE WHEN churn = 0 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS retention_rate
FROM dbo.customer_churn_cleaned;

-- ==========================================
-- TASK 9: COMPARE CHURNED VS RETAINED CUSTOMERS
-- ==========================================
SELECT SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn =0 THEN 1 ELSE 0 END) AS retained_customers
FROM dbo.Customer_Churn_Cleaned;

-- ==========================================
-- TASK 10: ANALYZE CHURN BY CONTRACT TYPE
-- ==========================================
SELECT contract,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customer,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.Customer_Churn_Cleaned
GROUP BY contract;

-- ==========================================
-- TASK 11: ANALYZE CHURN BY PAYMENT METHOD
-- ==========================================
SELECT paymentmethod,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.Customer_Churn_Cleaned
GROUP BY paymentmethod;

-- ==========================================
-- TASK 12: ANALYZE CHURN BY INTERNET SERVICE
-- ==========================================
SELECT internetservice,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END )*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY internetservice;

-- ==========================================
-- TASK 13: ANALYZE CHURN BY SENIOR CITIZEN STATUS
-- ==========================================
SELECT seniorcitizen,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY seniorcitizen;

-- ==========================================
-- TASK 14: ANALYZE CHURN BY ONLINE SECURITY
-- ==========================================
SELECT  onlinesecurity,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY  onlinesecurity;

-- ==========================================
-- TASK 15: ANALYZE CHURN BY TECH SUPPORT
-- ==========================================
SELECT techsupport,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY techsupport;

-- ==========================================
-- TASK 16: ANALYZE CHURN BY PAPERLESS BILLING
-- ==========================================
SELECT  paperlessbilling,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY paperlessbilling;

-- ==========================================
-- TASK 17: ANALYZE AVERAGE MONTHLY CHARGES BY CHURN STATUS
-- ==========================================
SELECT
churn,
COUNT(customerID) AS total_customers,
AVG(monthlycharges) AS avg_montlycharges
FROM dbo.customer_churn_cleaned
GROUP BY churn;

-- ==========================================
-- TASK 18: ANALYZE AVERAGE TENURE BY CHURN STATUS
-- ==========================================
SELECT
churn,
COUNT(customerID) AS total_customers,
AVG(tenure) AS average_tenure
FROM dbo.customer_churn_cleaned
GROUP BY churn;

-- ==========================================
-- TASK 19: ANALYZE CHURN BY GENDER
-- ==========================================
SELECT
gender,COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY gender;

-- ==========================================
-- TASK 20: ANALYZE CHURN BY CONTRACT AND INTERNET SERVICE
-- ==========================================
SELECT 
contract,
internetservice,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn= 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn= 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY contract, internetservice;

-- ==========================================
-- TASK 21: ANALYZE CHURN BY TENURE GROUPS
-- ==========================================
SELECT
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate,
CASE
    WHEN tenure <= 12 THEN 'New Customers'
    WHEN tenure <= 24 THEN 'Early Customers'
    WHEN tenure <=48 THEN 'Mid-Term Customers'
    ELSE 'Long-Term Customers'
END AS tenure_group
FROM dbo.customer_churn_cleaned
GROUP BY CASE
    WHEN tenure <= 12 THEN 'New Customers'
    WHEN tenure <= 24 THEN 'Early Customers'
    WHEN tenure <=48 THEN 'Mid-Term Customers'
    ELSE 'Long-Term Customers'
END
ORDER BY tenure_group;

-- ==========================================
-- TASK 22: ANALYZE CHURN BY MONTHLY CHARGES
-- ==========================================
SELECT
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate,
CASE
    WHEN monthlycharges <=35 THEN 'Low Charges'
    WHEN monthlycharges <=70 THEN 'Medium Charges'
    ELSE 'High Charges'
END AS monthlycharges_group
FROM dbo.customer_churn_cleaned
GROUP BY CASE
    WHEN monthlycharges <=35 THEN 'Low Charges'
    WHEN monthlycharges <=70 THEN 'Medium Charges'
    ELSE 'High Charges'
END
ORDER BY monthlycharges_group;

-- ==========================================
-- TASK 23: IDENTIFY HIGH-RISK CUSTOMERS
-- ==========================================
SELECT
COUNT(customerID) AS total_customers
FROM dbo.Customer_Churn_Cleaned
WHERE contract = 'month-to-month' AND tenure <= 12 AND monthlycharges > 70;

-- ==========================================
-- TASK 24: CTE-BASED CHURN ANALYSIS
 WITH contractanalysis AS
 (SELECT
 contract,
 COUNT(customerID) AS total_customers,
 SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers
 FROM  dbo.customer_churn_cleaned
 GROUP BY contract)
 SELECT
 contract,
 total_customers,
 churned_customers,
 churned_customers*100.0/total_customers AS churn_rate
 FROM contractanalysis;

 -- ==========================================
-- TASK 25: RANK CONTRACT TYPES BY CHURN RATE
-- ==========================================
WITH contractanalysis AS 
(SELECT
contract,
COUNT(customerID) AS total_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END) AS churned_customers,
SUM(CASE WHEN churn = 1 THEN 1 ELSE 0 END)*100.0/COUNT(customerID) AS churn_rate
FROM dbo.customer_churn_cleaned
GROUP BY contract)
SELECT
contract,
total_customers,
churned_customers,
churn_rate,
RANK() OVER(ORDER BY churn_rate DESC) AS churn_rank
FROM contractanalysis;
