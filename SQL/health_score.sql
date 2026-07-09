SELECT
    HealthStatus,
    COUNT(*) AS TotalCustomers
FROM customers
GROUP BY HealthStatus
ORDER BY TotalCustomers DESC;

SELECT
    ROUND(AVG(HealthScore),2) AS AverageHealthScore
FROM customers;

SELECT
    Churn,
    ROUND(AVG(HealthScore),2) AS AvgHealthScore
FROM customers
GROUP BY Churn;

SELECT
    HealthStatus,
    COUNT(*) AS ChurnCustomers
FROM customers
WHERE Churn='Yes'
GROUP BY HealthStatus
ORDER BY ChurnCustomers DESC;

SELECT
    HealthStatus,

    COUNT(*) AS TotalCustomers,

    SUM(
        CASE
        WHEN Churn='Yes' THEN 1
        ELSE 0
        END
    ) AS ChurnCustomers,

    ROUND(
        SUM(
            CASE
            WHEN Churn='Yes' THEN 1
            ELSE 0
            END
        ) * 100.0
        /
        COUNT(*),
        2
    ) AS ChurnRate

FROM customers

GROUP BY HealthStatus

ORDER BY ChurnRate DESC;

SELECT
    HealthStatus,

    ROUND(
        SUM(MonthlyCharges),
        2
    ) AS Revenue

FROM customers

GROUP BY HealthStatus

ORDER BY Revenue DESC;

SELECT
    ROUND(
        SUM(MonthlyCharges),
        2
    ) AS RevenueAtRisk

FROM customers

WHERE HealthStatus='High Risk';

SELECT TOP 20
    customerID,
    MonthlyCharges,
    HealthScore,
    HealthStatus

FROM customers

WHERE HealthStatus='High Risk'

ORDER BY MonthlyCharges DESC;

SELECT
    customerID,
    MonthlyCharges,
    HealthScore,
    CustomerValue

FROM customers

WHERE CustomerValue='High Value'
AND HealthStatus='High Risk'

ORDER BY MonthlyCharges DESC;

SELECT

CASE

    WHEN HealthScore >= 80
        THEN 'Excellent'

    WHEN HealthScore >= 60
        THEN 'Good'

    WHEN HealthScore >= 40
        THEN 'Average'

    ELSE 'Poor'

END AS ScoreCategory,

COUNT(*) AS Customers

FROM customers

GROUP BY

CASE

    WHEN HealthScore >= 80
        THEN 'Excellent'

    WHEN HealthScore >= 60
        THEN 'Good'

    WHEN HealthScore >= 40
        THEN 'Average'

    ELSE 'Poor'

END

ORDER BY Customers DESC;

SELECT COUNT(*) FROM customers;
GO
CREATE VIEW vw_HighRiskCustomers
AS
SELECT *
FROM customers
WHERE HealthStatus='High Risk';
GO

SELECT *
FROM vw_HighRiskCustomers;

SELECT
    COUNT(*) AS HighRiskCustomers
FROM vw_HighRiskCustomers;

WITH HighRiskRevenue AS
(
    SELECT *
    FROM customers
    WHERE HealthStatus='High Risk'
)

SELECT
    ROUND(
        SUM(MonthlyCharges),
        2
    ) AS RevenueAtRisk

FROM HighRiskRevenue;

SELECT
    RetentionRecommendation,
    COUNT(*) AS Customers

FROM customers

GROUP BY RetentionRecommendation

ORDER BY Customers DESC;

SELECT
    RetentionRecommendation,

    ROUND(
        SUM(MonthlyCharges),
        2
    ) AS Revenue

FROM customers

GROUP BY RetentionRecommendation

ORDER BY Revenue DESC;

