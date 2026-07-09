SELECT
    Contract,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY Contract
ORDER BY TotalCustomers DESC;

SELECT
    Contract,
    COUNT(*) AS ChurnCustomers
FROM customers
WHERE Churn='Yes'
GROUP BY Contract
ORDER BY ChurnCustomers DESC;

SELECT
    Contract,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS ChurnCustomers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY Contract
ORDER BY ChurnRate DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY PaymentMethod
ORDER BY TotalCustomers DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS ChurnCustomers
FROM customers
WHERE Churn='Yes'
GROUP BY PaymentMethod
ORDER BY ChurnCustomers DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS ChurnCustomers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;

SELECT
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END AS CustomerSegment,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END
ORDER BY TotalCustomers DESC;

SELECT
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END AS CustomerSegment,
    COUNT(*) AS ChurnCustomers
FROM customers
WHERE Churn='Yes'
GROUP BY
    CASE
        WHEN tenure < 12 THEN 'New Customer'
        WHEN tenure < 24 THEN 'Regular Customer'
        WHEN tenure < 48 THEN 'Loyal Customer'
        ELSE 'Very Loyal Customer'
    END
ORDER BY ChurnCustomers DESC;

SELECT
    CustomerValue,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY CustomerValue;

SELECT
    COUNT(*) AS HighValueChurnCustomers
FROM customers
WHERE CustomerValue='High Value'
AND Churn='Yes';

SELECT
    ROUND(SUM(MonthlyCharges),2) AS RevenueAtRisk
FROM customers
WHERE CustomerValue='High Value'
AND Churn='Yes';

SELECT
    HealthStatus,
    COUNT(*) AS Customers
FROM customers
GROUP BY HealthStatus
ORDER BY Customers DESC;

SELECT
    HealthStatus,
    COUNT(*) AS ChurnCustomers
FROM customers
WHERE Churn='Yes'
GROUP BY HealthStatus
ORDER BY ChurnCustomers DESC;