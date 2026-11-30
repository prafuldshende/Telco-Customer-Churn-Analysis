-- Q.1 How Many Total Customers Are Present In The Dataset
SELECT 
    COUNT(*) AS Total_Csutomers
FROM
    customer_churn_analysis;
-- Q.2 How Many Customers Have Churned
SELECT 
    COUNT(*) AS Churned_Customers
FROM
    customer_churn_analysis
WHERE
    Churn = 'Yes';
-- Q.3 How Many Customers Have Not Churned
SELECT 
    COUNT(*) AS Retained_Customers
FROM
    customer_churn_analysis
WHERE
    Churn = 'No';
-- Q.4 What Are The Different Type Of Contracts Available In The Dataset
SELECT DISTINCT
    Contract
FROM
    customer_churn_analysis;
-- Q.5 How Many Male And Female Customers Are Present In The Dataset
SELECT 
    Gender, COUNT(*) AS Total_Customer
FROM
    customer_churn_analysis
GROUP BY Gender;
-- Q.6 How Many Senior Citizen And Non-Senior Citizens Are Present
SELECT 
    SeniorCitizen_Status, COUNT(*)
FROM
    customer_churn_analysis
GROUP BY SeniorCitizen_Status;
-- Q.7 What Is The Average Monthly Charges Of All Customers
SELECT 
    AVG(Monthly_Charges) AS Average_Monthly_Charges
FROM
    customer_churn_analysis;
-- Q.8 WHat Are The Maximum And Minimum Tenture Value Of Customers
SELECT 
    MAX(Tenure) AS Maximum_Tenure, MIN(Tenure) AS Minimum_Tenure
FROM
    customer_churn_analysis;
-- Q.9 How Many Customers Have Churned Under Each Contract Type
SELECT 
    Contract, COUNT(*) AS Churned_Customers
FROM
    customer_churn_analysis
WHERE
    Churn = 'Yes'
GROUP BY Contract;
-- Q.10 What Is The Churn Rate For Each Contract Type
SELECT 
    `Contract`,
    SUM(CASE
        WHEN `Churn` = 'Yes' THEN 1
        ELSE 0
    END) * 100 / COUNT(*) AS Churn_Rate
FROM
  customer_churn_analysis
GROUP BY `Contract`;
-- Q.11 How Many Male And Female Customers Have Churned 
SELECT 
    Gender, COUNT(*)
FROM
    customer_churn_analysis
WHERE
    Churn = 'Yes'
GROUP BY Gender;
-- Q.12 What Is The Churn Rate Among Senior Citizen And Non-Senior Citizen
SELECT 
    SeniorCitizen_Status,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) * 100 / COUNT(*) AS Churn_Rate
FROM
    customer_churn_analysis
GROUP BY SeniorCitizen_Status;
-- Q.13 Which Payment Method Has The Highest Customer Churn Rate
SELECT 
    Payment_Method,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS Churn_Rate
FROM
   customer_churn_analysis
GROUP BY Payment_Method
ORDER BY Churn_Rate ASC;
-- Q.14 How Many Customers Have Churned Under Each Internet Service Type
SELECT 
    Internet_Service, COUNT(*) AS Churned_Customers
FROM
   customer_churn_analysis
WHERE
    Churn = 'Yes'
GROUP BY Internet_Service
ORDER BY Churned_Customers DESC; 
-- Q.15 How Many Customers Have Churned In Each Tenure Group
SELECT 
    CASE
        WHEN Tenure <= 12 THEN ' 0-12 Months'
        WHEN Tenure <= 24 THEN ' 13-24 Months'
        WHEN Tenure <= 48 THEN ' 25-48 Months'
        ELSE ' 49-72 Months'
    END AS Tenure_Group,
    COUNT(*) AS Churned_Customers
FROM
   customer_churn_analysis
WHERE
    Churn = 'Yes'
GROUP BY Tenure_Group
ORDER BY Tenure_Group ASC;
-- Q.16 How Does Customer Churn Vary Based On Partner And Dependents Status
SELECT 
    Partner, Dependents, COUNT(*) AS Churned_Customers
FROM
  customer_churn_analysis
WHERE
    Churn = 'Yes'
GROUP BY Partner , Dependents;
-- Q.17 Categorize Customers Into Low, Medium, And High Monthly Charges
SELECT 
    CASE
        WHEN Monthly_Charges < 35 THEN 'Low'
        WHEN Monthly_Charges < 70 THEN 'Medium'
        ELSE 'High'
    END AS Charge_Category,
    COUNT(*) AS Total_Customers
FROM
    customer_churn_analysis
GROUP BY Charge_Category;
-- Q.18 Which Are The Top 5 Contract And Internet Service Combination With The Highest Churn Rates
SELECT 
    Contract,
    Internet_Service,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) * 100 / COUNT(*) AS Churn_Rate
FROM
   customer_churn_analysis
GROUP BY Contract , Internet_Service
HAVING COUNT(*) >= 10
ORDER BY Churn_Rate DESC
LIMIT 5;

-- Q.19 What Is The Overall Customer Churn Rate In The Dataset
SELECT 
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) * 100 / COUNT(*) AS Overall_Churn_Rate
FROM
    customer_churn_analysis;
    
-- Q.20 Categorize Customer Based On Monthly_charges Using SQL Case Statements
SELECT 
    customer_ID,
    Monthly_Charges,
    CASE
        WHEN Monthly_Charges < 35 THEN 'Low'
        WHEN Monthly_Charges < 70 THEN 'Medium'
        ELSE 'High'
    END AS Charge_Category
FROM
customer_churn_analysis ;
