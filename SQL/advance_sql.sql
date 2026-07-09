SELECT
    customerID,
    tenure,
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END AS CustomerSegment
FROM customers;

WITH HighValueCustomers AS
(
    SELECT *
    FROM customers
    WHERE MonthlyCharges >= 80
)

SELECT
    COUNT(*) AS HighValueCustomerCount
FROM HighValueCustomers;

WITH HighValueCustomers AS
(
    SELECT *
    FROM customers
    WHERE MonthlyCharges >= 80
)

SELECT
    COUNT(*) AS HighValueChurnCustomers
FROM HighValueCustomers
WHERE Churn = 'Yes';

SELECT
    customerID,
    TotalCharges,

    RANK() OVER(
        ORDER BY TotalCharges DESC
    ) AS RevenueRank

FROM customers;

SELECT
    customerID,
    TotalCharges,

    DENSE_RANK() OVER(
        ORDER BY TotalCharges DESC
    ) AS RevenueRank

FROM customers;

SELECT
    customerID,
    TotalCharges,

    ROW_NUMBER() OVER(
        ORDER BY TotalCharges DESC
    ) AS RowNum

FROM customers;

SELECT
    customerID,
    TotalCharges,

    ROUND(
        TotalCharges * 100.0
        /
        SUM(TotalCharges) OVER(),
        2
    ) AS RevenueContributionPercent

FROM customers;

SELECT
    customerID,
    TotalCharges,

    SUM(TotalCharges)
    OVER(
        ORDER BY TotalCharges DESC
    ) AS RunningRevenue

FROM customers;
GO
CREATE OR ALTER VIEW vw_ExecutiveRetentionSummary
AS

SELECT
    CustomerValue,
    HealthStatus,
    COUNT(*) AS Customers,
    SUM(MonthlyCharges) AS Revenue

FROM customers

GROUP BY
    CustomerValue,
    HealthStatus;
GO
SELECT *
FROM vw_ExecutiveRetentionSummary;

WITH RankedCustomers AS
(
    SELECT
        customerID,
        CustomerValue,
        TotalCharges,

        ROW_NUMBER() OVER(
            PARTITION BY CustomerValue
            ORDER BY TotalCharges DESC
        ) AS rn

    FROM customers
)

SELECT *
FROM RankedCustomers
WHERE rn <= 5;

SELECT
    customerID,
    TotalCharges,

    AVG(TotalCharges)
    OVER() AS AverageRevenue

FROM customers;

SELECT
    customerID,
    TotalCharges,

    TotalCharges -
    AVG(TotalCharges)
    OVER() AS DifferenceFromAverage

FROM customers;

SELECT
    customerID,
    TotalCharges,

    NTILE(4)
    OVER(
        ORDER BY TotalCharges DESC
    ) AS RevenueQuartile

FROM customers;

