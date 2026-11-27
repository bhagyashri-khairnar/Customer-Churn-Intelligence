-- Customer Churn Intelligence Project
-- SQL analysis queries extracted from the project's Jupyter notebook.
-- Run these queries after creating the SQLite database and the 'customers' table.

-- 1) SQL Analytics using SQLite
SELECT
    Contract,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Contract
ORDER BY Total_Customers DESC;

-- 2)Churn Rate Analysis by Contract Type
SELECT
    Contract,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Churned_Customers,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS Churn_Rate

FROM customers
GROUP BY Contract
ORDER BY Churn_Rate DESC;

-- 3)Churn Analysis by Payment Method
SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Churned_Customers,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS Churn_Rate

FROM customers
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- 4)Monthly Revenue at Risk from Churned Customers
SELECT
    COUNT(*) AS Churned_Customers,

    ROUND(SUM(MonthlyCharges), 2)
        AS Monthly_Revenue_At_Risk,

    ROUND(AVG(MonthlyCharges), 2)
        AS Average_Monthly_Charge,

    ROUND(AVG(TotalCharges), 2)
        AS Average_Total_Charges

FROM customers
WHERE Churn = 'Yes';

-- 5)Customer Churn Analysis Using SQL CTE
WITH CustomerSegments AS (
    SELECT
        customerID,
        MonthlyCharges,
        Churn,

        CASE
            WHEN MonthlyCharges < 35 THEN 'Low Charges'
            WHEN MonthlyCharges < 70 THEN 'Medium Charges'
            ELSE 'High Charges'
        END AS Charge_Segment

    FROM customers
)

SELECT
    Charge_Segment,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
    ) AS Churned_Customers,

    ROUND(
        100.0 * SUM(
            CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS Churn_Rate

FROM CustomerSegments
GROUP BY Charge_Segment
ORDER BY Churn_Rate DESC;

-- 6)Customer Churn Analysis Using SQL Subquery
SELECT
    CASE
        WHEN MonthlyCharges > (
            SELECT AVG(MonthlyCharges)
            FROM customers
        )
        THEN 'Above Average Charges'
        ELSE 'Average or Below Average Charges'
    END AS Charge_Category,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
    ) AS Churned_Customers,

    ROUND(
        100.0 * SUM(
            CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS Churn_Rate

FROM customers
GROUP BY Charge_Category
ORDER BY Churn_Rate DESC;

-- 7)Customer Churn Ranking Using SQL Window Functions
WITH ContractChurn AS (
    SELECT
        Contract,
        COUNT(*) AS Total_Customers,

        SUM(
            CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
        ) AS Churned_Customers,

        ROUND(
            100.0 * SUM(
                CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
            ) / COUNT(*), 2
        ) AS Churn_Rate

    FROM customers
    GROUP BY Contract
)

SELECT
    Contract,
    Total_Customers,
    Churned_Customers,
    Churn_Rate,

    RANK() OVER (
        ORDER BY Churn_Rate DESC
    ) AS Churn_Risk_Rank

FROM ContractChurn;

-- 8)Customer Revenue at Risk by Contract Type
SELECT
    Contract,
    COUNT(*) AS Churned_Customers,
    ROUND(SUM(MonthlyCharges), 2) AS Monthly_Revenue_At_Risk,
    ROUND(AVG(MonthlyCharges), 2) AS Average_Monthly_Charge
FROM customers
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY Monthly_Revenue_At_Risk DESC;

