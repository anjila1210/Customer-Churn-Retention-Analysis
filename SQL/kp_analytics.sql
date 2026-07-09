SELECT COUNT(*) AS TotalCustomers
FROM customers;

SELECT COUNT(*) AS ActiveCustomers
FROM customers
WHERE Churn = 'No';

SELECT COUNT(*) AS ChurnCustomers
FROM customers
WHERE Churn = 'Yes';

SELECT
ROUND(
SUM(
CASE
WHEN Churn='Yes' THEN 1
ELSE 0
END
)*100.0/COUNT(*),2
) AS ChurnRate
FROM customers;

SELECT
ROUND(
SUM(
CASE
WHEN Churn='No' THEN 1
ELSE 0
END
)*100.0/COUNT(*),2
) AS RetentionRate
FROM customers;

SELECT
ROUND(AVG(MonthlyCharges),2)
AS AvgMonthlyRevenue
FROM customers;

SELECT
ROUND(SUM(MonthlyCharges),2)
AS TotalMonthlyRevenue
FROM customers;

SELECT
ROUND(SUM(MonthlyCharges),2)
AS RevenueLost
FROM customers
WHERE Churn='Yes';

SELECT
ROUND(SUM(MonthlyCharges),2)
AS RevenueAtRisk
FROM customers
WHERE HealthStatus='High Risk';

SELECT
HealthStatus,
COUNT(*) AS Customers
FROM customers
GROUP BY HealthStatus;