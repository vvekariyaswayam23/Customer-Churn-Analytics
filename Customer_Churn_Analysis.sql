CREATE DATABASE ChurnAnalysisDB;

USE ChurnAnalysisDB;

CREATE TABLE CustomerSubscriptions (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    SubscriptionType VARCHAR(20),
    SubscriptionDate DATE,
    LastLoginDate DATE,
    TotalSessions INT,
    FeedbackScore INT,
    IsChurned TINYINT
);

SHOW TABLES;

DESC CustomerSubscriptions;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/CustomerSubscriptions.csv'
IGNORE
INTO TABLE CustomerSubscriptions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SHOW WARNINGS LIMIT 10;

SELECT COUNT(*) AS TotalCustomers
FROM CustomerSubscriptions;

SELECT * FROM CustomerSubscriptions
LIMIT 10;

SELECT *
FROM CustomerSubscriptions
WHERE CustomerID IS NULL
   OR Name IS NULL
   OR Age IS NULL
   OR Gender IS NULL
   OR SubscriptionType IS NULL
   OR SubscriptionDate IS NULL
   OR LastLoginDate IS NULL
   OR TotalSessions IS NULL
   OR FeedbackScore IS NULL
   OR IsChurned IS NULL;
   
SELECT CustomerID, COUNT(*) AS Total
FROM CustomerSubscriptions
GROUP BY CustomerID
HAVING COUNT(*) > 1;

SELECT *
FROM CustomerSubscriptions
WHERE IsChurned NOT IN (0, 1);

SELECT
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned = 1) AS ChurnedCustomers,
    SUM(IsChurned = 0) AS RetainedCustomers,
    ROUND(AVG(IsChurned) * 100, 2) AS ChurnRate
FROM CustomerSubscriptions;

SELECT
    SubscriptionType,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned) AS ChurnedCustomers,
    ROUND(AVG(IsChurned) * 100, 2) AS ChurnRate
FROM CustomerSubscriptions
GROUP BY SubscriptionType
ORDER BY ChurnRate DESC;

SELECT
    Gender,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned) AS ChurnedCustomers,
    ROUND(AVG(IsChurned) * 100, 2) AS ChurnRate
FROM CustomerSubscriptions
GROUP BY Gender;

SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned) AS ChurnedCustomers,
    ROUND(AVG(IsChurned) * 100, 2) AS ChurnRate
FROM CustomerSubscriptions
GROUP BY AgeGroup
ORDER BY ChurnRate DESC;

SELECT
    IsChurned,
    COUNT(*) AS TotalCustomers,
    ROUND(AVG(TotalSessions), 2) AS AvgSessions,
    ROUND(AVG(FeedbackScore), 2) AS AvgFeedback
FROM CustomerSubscriptions
GROUP BY IsChurned;

SELECT
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned = 0) AS RetainedCustomers,
    ROUND(AVG(IsChurned = 0) * 100, 2) AS RetentionRate
FROM CustomerSubscriptions;

SELECT CustomerID, Name, SubscriptionType,
    LastLoginDate,
    DATEDIFF(CURDATE(), LastLoginDate) AS InactiveDays
FROM CustomerSubscriptions
WHERE DATEDIFF(CURDATE(), LastLoginDate) > 30
AND IsChurned = 0
ORDER BY InactiveDays DESC;

SELECT CustomerID, Name, SubscriptionType,
    TotalSessions, FeedbackScore, LastLoginDate
FROM CustomerSubscriptions
WHERE IsChurned = 0
AND TotalSessions < 10
AND FeedbackScore <= 4;

SELECT
    DATE_FORMAT(SubscriptionDate, '%Y-%m') AS Month,
    COUNT(*) AS NewCustomers
FROM CustomerSubscriptions
GROUP BY Month
ORDER BY Month;

SELECT
    FeedbackScore,
    COUNT(*) AS TotalCustomers,
    SUM(IsChurned) AS ChurnedCustomers,
    ROUND(AVG(IsChurned) * 100, 2) AS ChurnRate
FROM CustomerSubscriptions
GROUP BY FeedbackScore
ORDER BY FeedbackScore;

