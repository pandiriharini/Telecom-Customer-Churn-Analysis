CREATE DATABASE telecom_churn;
USE telecom_churn;
CREATE TABLE customers (
    customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    OnlineBackup VARCHAR(20),
    DeviceProtection VARCHAR(20),
    TechSupport VARCHAR(20),
    StreamingTV VARCHAR(20),
    StreamingMovies VARCHAR(20),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges_Clean DECIMAL(10,2),
    Churn VARCHAR(5),
    SeniorCitizen_label VARCHAR(20),
    Tenure_group VARCHAR(20),
    Monthlycharges_band VARCHAR(20),
    Churn_flag INT
);
SHOW DATABASES;
SHOW TABLES;
USE telecom_churn;

SELECT *
FROM customers
LIMIT 10;

DESCRIBE customers;

SHOW WARNINGS;

USE telecom_churn;


-- QUESTION 1: How many total customers are present in the dataset?
SELECT COUNT(*)
FROM customers;


-- QUESTION 2: How many customers have churned, and how many have stayed?
SELECT Churn_flag,count(*)
FROM customers
group by Churn_flag;


-- QUESTION 3: What is the overall customer churn rate (in percentage)?
SELECT Churn_flag,count(*)*100/(select count(*) from customers)
FROM customers
where Churn_flag=1;


-- QUESTION 4: What is the average customer tenure in months?
select avg(tenure)
from customers;



-- QUESTION 5: What is the average monthly charge paid by customers?
select round(avg(MonthlyCharges),2) as avg_monthly_charges
from customers;


-- QUESTION 6: Which contract type has the highest customer churn rate?

WITH cte AS (
    SELECT
        Contract,
        SUM(Churn_flag) AS sum_churn_flag,
        COUNT(Churn_flag) AS count_churn_flag
    FROM customers
    GROUP BY Contract
)
SELECT
    Contract,
    ROUND(sum_churn_flag * 100.0 / count_churn_flag, 2) AS churn_rate
FROM cte
ORDER BY churn_rate DESC;

-- QUESTION 7: Which payment method has the highest customer churn rate?
WITH cte AS (
    SELECT
        PaymentMethod,
        SUM(Churn_flag) AS sum_churn_flag,
        COUNT(Churn_flag) AS count_churn_flag
    FROM customers
    GROUP BY PaymentMethod
)
SELECT
    PaymentMethod,
    ROUND(sum_churn_flag * 100.0 / count_churn_flag, 2) AS churn_rate
FROM cte
ORDER BY churn_rate DESC;



-- QUESTION 8: Which tenure group has the highest customer churn rate?
WITH cte AS (
    SELECT
        Tenure_group,
        SUM(Churn_flag)*100.0/COUNT(*) AS churn_rate_tenuregrp
    FROM customers
    GROUP BY Tenure_group
)
SELECT
    Tenure_group,churn_rate_tenuregrp
FROM cte
ORDER BY churn_rate_tenuregrp DESC;


-- QUESTION 9: How does customer churn differ across internet service types?
WITH cte AS (
    SELECT
        InternetService,
        SUM(Churn_flag)*100/COUNT(*) AS churn_rate_InternetService
    FROM customers
    GROUP BY InternetService
)
SELECT
    InternetService,ROUND(churn_rate_InternetService, 2) AS churn_rate
FROM cte
ORDER BY churn_rate_InternetService DESC;


-- QUESTION 10: Are senior citizens more likely to churn than non-senior citizens?
select SeniorCitizen_label,sum(Churn_flag)*100/count(*) as churn_rate
from customers
group by SeniorCitizen_label
order by churn_rate desc;



-- QUESTION 11: What is the average monthly charge for customers who churned compared with customers who stayed?
SELECT Churn,COUNT(*) AS total_customers,ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM customers
GROUP BY Churn;



-- QUESTION 12: What is the average tenure of customers who churned compared with customers who stayed?
SELECT Churn,ROUND(AVG(tenure), 2) AS average_tenure
FROM customers
GROUP BY Churn;




/* =====================================================
   KEY FINDINGS FROM SQL ANALYSIS
   =====================================================

   QUESTION 1: Total customers = 7032

   QUESTION 2: Stayed = 5,163; Churned = 1,869

   QUESTION 3: Overall churn rate = 26.57%

   QUESTION 4: Average tenure = 32.42 months

   QUESTION 5: Average monthly charges = 64.80

   QUESTION 6: Month-to-month contract has the highest
               churn rate = 42.71%

   QUESTION 7: Electronic check has the highest
               churn rate = 45.29%

   QUESTION 8: 0-1 Year tenure group has the highest
               churn rate = 48.54%

   QUESTION 9: Fiber optic customers have the highest
               churn rate = 41.89%

   QUESTION 10: Senior citizens have a higher churn
                rate = 41.68%

   QUESTION 11: Churned customers average monthly
                charges = 74.44

   QUESTION 12: Churned customers average tenure =
                17.98 months

   =====================================================
   END OF SQL ANALYSIS
   ===================================================== */