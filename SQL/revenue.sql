SELECT
    ROUND(SUM(MonthlyCharges),2) AS TotalRevenue
FROM customers;

SELECT
    Contract,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customers
GROUP BY Contract
ORDER BY Revenue DESC;

SELECT
    PaymentMethod,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customers
GROUP BY PaymentMethod
ORDER BY Revenue DESC;

SELECT
    CustomerValue,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customers
GROUP BY CustomerValue
ORDER BY Revenue DESC;

SELECT
    HealthStatus,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customers
GROUP BY HealthStatus
ORDER BY Revenue DESC;

SELECT
    ROUND(SUM(MonthlyCharges),2) AS RevenueAtRisk
FROM customers
WHERE HealthStatus='High Risk';

SELECT
    ROUND(SUM(MonthlyCharges),2) AS RevenueLost
FROM customers
WHERE Churn='Yes';

SELECT
    ROUND(SUM(MonthlyCharges),2) AS HighValueRevenueLost
FROM customers
WHERE CustomerValue='High Value'
AND Churn='Yes';

SELECT TOP 10
    customerID,
    MonthlyCharges,
    TotalCharges
FROM customers
ORDER BY TotalCharges DESC;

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

    ROUND(
        TotalCharges * 100.0 /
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

SELECT
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END AS CustomerSegment,

    ROUND(SUM(MonthlyCharges),2) AS Revenue

FROM customers

GROUP BY
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END

ORDER BY Revenue DESC;

SELECT
    Contract,
    ROUND(SUM(MonthlyCharges),2) AS RevenueLost

FROM customers

WHERE Churn='Yes'

GROUP BY Contract

ORDER BY RevenueLost DESC;

