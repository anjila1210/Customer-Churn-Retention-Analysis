SELECT
    customerID,
    MonthlyCharges,
    HealthScore,
    HealthStatus,
    RetentionRecommendation
FROM customers
WHERE CustomerValue = 'High Value'
AND HealthStatus = 'High Risk'
ORDER BY MonthlyCharges DESC;

SELECT
    ROUND(SUM(MonthlyCharges),2) AS RecoverableRevenue
FROM customers
WHERE CustomerValue = 'High Value'
AND HealthStatus = 'High Risk';

SELECT TOP 20
    customerID,
    MonthlyCharges,
    HealthScore,
    RetentionRecommendation
FROM customers
WHERE HealthStatus = 'High Risk'
ORDER BY MonthlyCharges DESC;

SELECT
    RetentionRecommendation,
    COUNT(*) AS Customers
FROM customers
GROUP BY RetentionRecommendation
ORDER BY Customers DESC;

SELECT
    RetentionRecommendation,
    ROUND(SUM(MonthlyCharges),2) AS Revenue
FROM customers
GROUP BY RetentionRecommendation
ORDER BY Revenue DESC;

SELECT
    Contract,
    COUNT(*) AS HighRiskCustomers
FROM customers
WHERE HealthStatus = 'High Risk'
GROUP BY Contract
ORDER BY HighRiskCustomers DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS HighRiskCustomers
FROM customers
WHERE HealthStatus = 'High Risk'
GROUP BY PaymentMethod
ORDER BY HighRiskCustomers DESC;

SELECT
    CustomerValue,
    HealthStatus,
    COUNT(*) AS Customers
FROM customers
GROUP BY
    CustomerValue,
    HealthStatus
ORDER BY
    CustomerValue,
    HealthStatus;

SELECT
    COUNT(*) AS HighValueChurnCustomers,
    ROUND(SUM(MonthlyCharges),2) AS RevenueLost
FROM customers
WHERE CustomerValue='High Value'
AND Churn='Yes';

WITH RetentionPriority AS
(
    SELECT
        customerID,
        MonthlyCharges,
        HealthScore,

        CASE
            WHEN CustomerValue='High Value'
             AND HealthStatus='High Risk'
            THEN 'Priority 1'

            WHEN HealthStatus='High Risk'
            THEN 'Priority 2'

            WHEN HealthStatus='Medium Risk'
            THEN 'Priority 3'

            ELSE 'Priority 4'
        END AS PriorityLevel

    FROM customers
)

SELECT *
FROM RetentionPriority
ORDER BY MonthlyCharges DESC;
GO
CREATE OR ALTER VIEW vw_ExecutiveRetentionSummary
AS

SELECT
    CustomerValue,
    HealthStatus,
    RetentionRecommendation,
    COUNT(*) AS Customers,
    SUM(MonthlyCharges) AS Revenue
FROM customers
GROUP BY
    CustomerValue,
    HealthStatus,
    RetentionRecommendation;
GO
SELECT *
FROM vw_ExecutiveRetentionSummary;


