create database EV;
use EV;
TRUNCATE TABLE EV.EV_DATASET;
SET GLOBAL LOCAL_INFILE = 1;
SET session SQL_MODE='';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/EV_Dataset_With_Null.csv'
INTO TABLE EV.EV_DATASET
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
Ignore 1 rows
(
	@id,
    @Age,
    @Annual_Income_USD,
    @Daily_Commute_km,
    @Number_of_Cars_Owned,
    @Charging_Stations_Near_Home,
    @Charging_Stations_Near_Work,
    @Environmental_Concern_Level,
    @Gender,
    @City_Type,
    @Current_Car_Type,
    @Home_Charging_Possible,
    @Subsidy_Available,
    @Range_Anxiety_Level,
    @Will_Buy_EV
)

SET
    id = NULLIF(TRIM(@id), ''),
    Age = NULLIF(TRIM(@Age), ''),
    Annual_Income_USD = NULLIF(TRIM(@Annual_Income_USD), ''),
    Daily_Commute_km = NULLIF(TRIM(@Daily_Commute_km), ''),
    Number_of_Cars_Owned = NULLIF(TRIM(@Number_of_Cars_Owned), ''),
    Charging_Stations_Near_Home = NULLIF(TRIM(@Charging_Stations_Near_Home), ''),
    Charging_Stations_Near_Work = NULLIF(TRIM(@Charging_Stations_Near_Work), ''),
    Environmental_Concern_Level = NULLIF(TRIM(@Environmental_Concern_Level), ''),
    Gender = NULLIF(TRIM(@Gender), ''),
    City_Type = NULLIF(TRIM(@City_Type), ''),
    Current_Car_Type = NULLIF(TRIM(@Current_Car_Type), ''),
    Home_Charging_Possible = NULLIF(TRIM(@Home_Charging_Possible), ''),
    Subsidy_Available = NULLIF(TRIM(@Subsidy_Available), ''),
    Range_Anxiety_Level = NULLIF(TRIM(@Range_Anxiety_Level), ''),
    Will_Buy_EV = NULLIF(TRIM(@Will_Buy_EV), '');
    
select * from ev_dataset ;

CREATE TABLE EV_Manufacturer
(
    Manufacturer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Current_Car_Type VARCHAR(50),
    Manufacturer_Name VARCHAR(100),
    Country VARCHAR(50),
    EV_Model VARCHAR(100)
);
INSERT INTO EV_Manufacturer
(
    Current_Car_Type,
    Manufacturer_Name,
    Country,
    EV_Model
)
VALUES
('Sedan', 'Tesla', 'USA', 'Model 3'),
('Sedan', 'Hyundai', 'South Korea', 'IONIQ 6'),
('SUV', 'Tata Motors', 'India', 'Nexon EV'),
('SUV', 'Hyundai', 'South Korea', 'IONIQ 5'),
('Hatchback', 'Tata Motors', 'India', 'Tiago EV'),
('Hatchback', 'MG Motor', 'China', 'Comet EV'),
('Truck', 'Ford', 'USA', 'F-150 Lightning'),
('Truck', 'Rivian', 'USA', 'R1T');

SELECT COUNT(*) AS Total_Records
FROM EV_Manufacturer;

SELECT *
FROM EV_Manufacturer;

-- QUERY 1
-- BUSINESS INSIGHT: Understand the total number of customers in the dataset.
SELECT COUNT(*) AS Total_Customers
FROM EV_DATASET;

-- QUERY 2
-- SQL CONCEPT: SELECT and LIMIT
-- BUSINESS INSIGHT: Preview customer records before starting analysis.
SELECT *
FROM EV_DATASET
LIMIT 10;


-- QUERY 3
-- SQL CONCEPT: DESCRIBE
-- BUSINESS INSIGHT: Understand column names and data types before analysis.
DESCRIBE EV_DATASET;


-- QUERY 4
-- SQL CONCEPT: DISTINCT
-- BUSINESS INSIGHT: Identify the different gender categories in the dataset.
SELECT DISTINCT Gender
FROM EV_DATASET;


-- QUERY 5
-- SQL CONCEPT: GROUP BY
-- BUSINESS INSIGHT: Understand the distribution of customers across city types.
SELECT
    City_Type,
    COUNT(*) AS Customer_Count
FROM EV_DATASET
GROUP BY City_Type;


-- QUERY 6
-- SQL CONCEPT: MAX()
-- BUSINESS INSIGHT: Identify the highest annual income among customers.
SELECT MAX(Annual_Income_USD) AS Highest_Income
FROM EV_DATASET;


-- QUERY 7
-- SQL CONCEPT: WHERE
-- BUSINESS INSIGHT: Identify customers who own more than two cars.
SELECT *
FROM EV_DATASET
WHERE Number_of_Cars_Owned > 2;


-- QUERY 8
-- SQL CONCEPT: Conditional Aggregation
-- BUSINESS INSIGHT: Identify which columns have missing data.
SELECT
    SUM(id IS NULL) AS Null_ID,
    SUM(Age IS NULL) AS Null_Age,
    SUM(Annual_Income_USD IS NULL) AS Null_Income,
    SUM(Daily_Commute_km IS NULL) AS Null_Commute,
    SUM(Number_of_Cars_Owned IS NULL) AS Null_Cars,
    SUM(Charging_Stations_Near_Home IS NULL) AS Null_Home_Stations,
    SUM(Charging_Stations_Near_Work IS NULL) AS Null_Work_Stations,
    SUM(Environmental_Concern_Level IS NULL) AS Null_Concern,
    SUM(Gender IS NULL) AS Null_Gender,
    SUM(City_Type IS NULL) AS Null_City,
    SUM(Current_Car_Type IS NULL) AS Null_Car_Type,
    SUM(Home_Charging_Possible IS NULL) AS Null_Home_Charging,
    SUM(Subsidy_Available IS NULL) AS Null_Subsidy,
    SUM(Range_Anxiety_Level IS NULL) AS Null_Range_Anxiety,
    SUM(Will_Buy_EV IS NULL) AS Null_Purchase
FROM EV_DATASET;


-- QUERY 9
-- SQL CONCEPT: IS NULL and OR
-- BUSINESS INSIGHT: Identify customer records that need data cleaning.
SELECT *
FROM EV_DATASET
WHERE id IS NULL
   OR Age IS NULL
   OR Annual_Income_USD IS NULL
   OR Daily_Commute_km IS NULL
   OR Number_of_Cars_Owned IS NULL
   OR Charging_Stations_Near_Home IS NULL
   OR Charging_Stations_Near_Work IS NULL
   OR Environmental_Concern_Level IS NULL
   OR Gender IS NULL
   OR City_Type IS NULL
   OR Current_Car_Type IS NULL
   OR Home_Charging_Possible IS NULL
   OR Subsidy_Available IS NULL
   OR Range_Anxiety_Level IS NULL
   OR Will_Buy_EV IS NULL;


-- QUERY 10
-- SQL CONCEPT: HAVING
-- BUSINESS INSIGHT: Detect duplicate customer IDs that may affect analysis.
SELECT
    id,
    COUNT(*) AS Duplicate_Count
FROM EV_DATASET
WHERE id IS NOT NULL
GROUP BY id
HAVING COUNT(*) > 1;

-- QUERY 11
-- SQL CONCEPT: Conditional Aggregation with AVG()
-- BUSINESS INSIGHT: Compare customer profiles of EV buyers and non-buyers.

SELECT
    Will_Buy_EV,
    COUNT(*) AS Customer_Count,
    ROUND(AVG(Age), 2) AS Average_Age,
    ROUND(AVG(Annual_Income_USD), 2) AS Average_Income,
    ROUND(AVG(Daily_Commute_km), 2) AS Average_Commute
FROM EV_DATASET
WHERE Will_Buy_EV IS NOT NULL
GROUP BY Will_Buy_EV;

-- QUERY 12
-- SQL CONCEPT: ROW_NUMBER() and Window Functions
-- BUSINESS INSIGHT: Identify the median income of EV-interested customers.

WITH Income_Ranking AS (
    SELECT
        Annual_Income_USD,
        ROW_NUMBER() OVER (
            ORDER BY Annual_Income_USD
        ) AS Row_Num,
        COUNT(*) OVER () AS Total_Rows
    FROM EV_DATASET
    WHERE Will_Buy_EV = 'Yes'
      AND Annual_Income_USD IS NOT NULL
)
SELECT
    AVG(Annual_Income_USD) AS Median_Buyer_Income
FROM Income_Ranking
WHERE Row_Num IN (
    FLOOR((Total_Rows + 1) / 2),
    FLOOR((Total_Rows + 2) / 2)
);

-- QUERY 13
-- SQL CONCEPT: Common Table Expression (CTE) with ROW_NUMBER()
-- BUSINESS INSIGHT: Identify the typical daily commute distance of customers.

WITH Commute_Ranking AS (
    SELECT
        Daily_Commute_km,
        ROW_NUMBER() OVER (
            ORDER BY Daily_Commute_km
        ) AS Row_Num,
        COUNT(*) OVER () AS Total_Rows
    FROM EV_DATASET
    WHERE Daily_Commute_km IS NOT NULL
)
SELECT
    AVG(Daily_Commute_km) AS Median_Commute_km
FROM Commute_Ranking
WHERE Row_Num IN (
    FLOOR((Total_Rows + 1) / 2),
    FLOOR((Total_Rows + 2) / 2)
);

-- QUERY 14
-- SQL CONCEPT: NTILE()
-- BUSINESS INSIGHT: Identify which income quartile has the highest EV purchase intention.

WITH Income_Groups AS (
    SELECT
        id,
        Will_Buy_EV,
        NTILE(4) OVER (
            ORDER BY Annual_Income_USD
        ) AS Income_Quartile
    FROM EV_DATASET
    WHERE Annual_Income_USD IS NOT NULL
      AND Will_Buy_EV IS NOT NULL
)
SELECT
    Income_Quartile,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM Income_Groups
GROUP BY Income_Quartile
ORDER BY Income_Quartile;

-- QUERY 15
-- SQL CONCEPT: CASE WHEN
-- BUSINESS INSIGHT: Identify the age segment with the strongest EV purchase intention.

SELECT
    CASE
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        WHEN Age BETWEEN 55 AND 64 THEN '55-64'
        ELSE '65+'
    END AS Age_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Age IS NOT NULL
  AND Will_Buy_EV IS NOT NULL
GROUP BY Age_Group
ORDER BY Purchase_Rate DESC;

-- QUERY 16
-- SQL CONCEPT: CASE with GROUP BY
-- BUSINESS INSIGHT: Identify which daily commute segment shows stronger EV purchase intention.

SELECT
    CASE
        WHEN Daily_Commute_km < 15 THEN 'Short Commute'
        WHEN Daily_Commute_km BETWEEN 15 AND 35 THEN 'Medium Commute'
        ELSE 'Long Commute'
    END AS Commute_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Daily_Commute_km IS NOT NULL
  AND Will_Buy_EV IS NOT NULL
GROUP BY Commute_Group
ORDER BY Purchase_Rate DESC;

-- QUERY 17
-- SQL CONCEPT: GROUP BY Multiple Columns
-- BUSINESS INSIGHT: Understand customer purchase intention across city and gender combinations.

SELECT
    City_Type,
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Will_Buy_EV IS NOT NULL
GROUP BY City_Type, Gender
ORDER BY City_Type, Purchase_Rate DESC;

-- QUERY 18
-- SQL CONCEPT: Multi-dimensional Aggregation
-- BUSINESS INSIGHT: Identify high-interest customer segments based on city and existing vehicle type.

SELECT
    City_Type,
    Current_Car_Type,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Will_Buy_EV IS NOT NULL
GROUP BY City_Type, Current_Car_Type
ORDER BY Purchase_Rate DESC;

-- QUERY 19
-- SQL CONCEPT: Multiple-column GROUP BY with Conditional Aggregation
-- BUSINESS INSIGHT: Understand the combined relationship between charging access, subsidies and EV purchase intention.

SELECT
    Home_Charging_Possible,
    Subsidy_Available,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Will_Buy_EV IS NOT NULL
GROUP BY Home_Charging_Possible, Subsidy_Available
ORDER BY Purchase_Rate DESC;

-- QUERY 20
-- SQL CONCEPT: Multi-dimensional GROUP BY
-- BUSINESS INSIGHT: Identify customers whose environmental attitudes and range anxiety are associated with EV purchase intention.

SELECT
    Environmental_Concern_Level,
    Range_Anxiety_Level,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Environmental_Concern_Level IS NOT NULL
  AND Range_Anxiety_Level IS NOT NULL
  AND Will_Buy_EV IS NOT NULL
GROUP BY Environmental_Concern_Level, Range_Anxiety_Level
ORDER BY Purchase_Rate DESC;

-- QUERY 21
-- SQL CONCEPT: IF()
-- BUSINESS INSIGHT: Identify records that may need
-- further validation in home charging information.

SELECT
    id,
    Home_Charging_Possible,
    Charging_Stations_Near_Home,

    IF(
        Home_Charging_Possible = 'No'
        AND Charging_Stations_Near_Home > 0,
        'Review Required',
        'Check Passed'
    ) AS Data_Validation_Status

FROM EV_DATASET;

-- QUERY 22
-- SQL CONCEPT: ABS()
-- BUSINESS INSIGHT: Measure the difference between home
-- and workplace charging infrastructure.

SELECT
    id,
    Charging_Stations_Near_Home,
    Charging_Stations_Near_Work,

    ABS(
        Charging_Stations_Near_Home -
        Charging_Stations_Near_Work
    ) AS Charging_Station_Gap

FROM EV_DATASET
WHERE Charging_Stations_Near_Home IS NOT NULL
  AND Charging_Stations_Near_Work IS NOT NULL
ORDER BY Charging_Station_Gap DESC
LIMIT 10;

-- QUERY 23
-- CONCEPT: SCALAR SUBQUERY
-- INSIGHT: Identify customers earning above the overall average.

SELECT
    id,
    Age,
    Annual_Income_USD,
    City_Type,
    Will_Buy_EV
FROM EV_DATASET
WHERE Annual_Income_USD > (
    SELECT AVG(Annual_Income_USD)
    FROM EV_DATASET
);

-- QUERY 24
-- SQL CONCEPT: CASE WHEN, GROUP BY, Conditional Aggregation
-- BUSINESS QUESTION:
-- Does home charging station availability relate to EV purchase intention?

SELECT

    
    CASE
        WHEN Charging_Stations_Near_Home = 0 THEN 'No Stations'
        WHEN Charging_Stations_Near_Home = 1 THEN '1 Station'
        WHEN Charging_Stations_Near_Home BETWEEN 2 AND 3 THEN '2-3 Stations'
        ELSE '4+ Stations'
    END AS Home_Station_Group,

   
    COUNT(*) AS Total_Customers,

   
    SUM(
        CASE
            WHEN Will_Buy_EV = 'Yes' THEN 1
            ELSE 0
        END
    ) AS Interested_Customers,

   
    ROUND(
        SUM(
            CASE
                WHEN Will_Buy_EV = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate

FROM EV_DATASET


WHERE Charging_Stations_Near_Home IS NOT NULL
  AND Will_Buy_EV IS NOT NULL


GROUP BY Home_Station_Group


ORDER BY Purchase_Rate DESC;

-- Concept: CASE WHEN and Conditional Aggregation
-- Query Number: 25
-- Business Question: How does workplace charging station availability affect EV purchase intention?

SELECT
    CASE
        WHEN Charging_Stations_Near_Work = 0 THEN 'No Stations'
        WHEN Charging_Stations_Near_Work BETWEEN 1 AND 3 THEN '1-3 Stations'
        ELSE '4+ Stations'
    END AS Work_Charging_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Charging_Stations_Near_Work IS NOT NULL
  AND Will_Buy_EV IS NOT NULL
GROUP BY Work_Charging_Group
ORDER BY Purchase_Rate DESC;

-- Concept: CASE WHEN and GROUP BY
-- Query Number: 26
-- Business Question: Which car ownership group has the highest EV purchase intention?

SELECT
    CASE
        WHEN Number_of_Cars_Owned = 1 THEN 'One Car'
        WHEN Number_of_Cars_Owned = 2 THEN 'Two Cars'
        ELSE 'More Than Two Cars'
    END AS Car_Ownership_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Number_of_Cars_Owned IS NOT NULL
  AND Will_Buy_EV IS NOT NULL
GROUP BY Car_Ownership_Group
ORDER BY Purchase_Rate DESC;

-- Concept: GROUP BY and Conditional Aggregation
-- Query Number: 27
-- Business Question: How does range anxiety influence customers' EV purchase intention?

SELECT
    Range_Anxiety_Level,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers,
    ROUND(
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Purchase_Rate
FROM EV_DATASET
WHERE Range_Anxiety_Level IS NOT NULL
  AND Will_Buy_EV IS NOT NULL
GROUP BY Range_Anxiety_Level
ORDER BY Purchase_Rate DESC;

-- Concept: WHERE, GROUP BY and HAVING
-- Query Number: 28
-- Business Question: Which city types have more than 100 environmentally concerned customers who are not interested in buying EVs?

SELECT
    City_Type,
    COUNT(*) AS Non_Interested_Customers
FROM EV_DATASET
WHERE Environmental_Concern_Level >= 4
  AND Will_Buy_EV = 'No'
GROUP BY City_Type
HAVING COUNT(*) > 100
ORDER BY Non_Interested_Customers DESC;

-- Concept: Correlated Subquery
-- Query Number: 29
-- Business Question: Which customers earn more than the average income of their own city type?
SELECT
    E1.id,
    E1.City_Type,
    E1.Annual_Income_USD,
    E1.Will_Buy_EV
FROM EV_DATASET E1
WHERE E1.Annual_Income_USD > (
    SELECT AVG(E2.Annual_Income_USD)
    FROM EV_DATASET E2
    WHERE E2.City_Type = E1.City_Type
);

-- Concept: CTE and RANK()
-- Query Number: 30
-- Business Question: Which city type ranks highest in EV purchase intention?

WITH City_Analysis AS (
    SELECT
        City_Type,
        COUNT(*) AS Total_Customers,
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
            AS Interested_Customers,
        ROUND(
            SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS Purchase_Rate
    FROM EV_DATASET
    WHERE Will_Buy_EV IS NOT NULL
    GROUP BY City_Type
)
SELECT
    *,
    RANK() OVER (ORDER BY Purchase_Rate DESC) AS City_Rank
FROM City_Analysis;

-- Concept: ROW_NUMBER() and PARTITION BY
-- Query Number: 31
-- Business Question: Who are the top 3 highest-income EV-interested customers in each city type?

WITH Customer_Ranking AS (
    SELECT
        id,
        City_Type,
        Annual_Income_USD,
        ROW_NUMBER() OVER (
            PARTITION BY City_Type
            ORDER BY Annual_Income_USD DESC
        ) AS Income_Rank
    FROM EV_DATASET
    WHERE Will_Buy_EV = 'Yes'
      AND Annual_Income_USD IS NOT NULL
)
SELECT *
FROM Customer_Ranking
WHERE Income_Rank <= 3;

-- Concept: DENSE_RANK() and PARTITION BY
-- Query Number: 32
-- Business Question: Which EV-interested customers have the longest daily commute distances in each city?

WITH Commute_Ranking AS (
    SELECT
        id,
        City_Type,
        Daily_Commute_km,
        DENSE_RANK() OVER (
            PARTITION BY City_Type
            ORDER BY Daily_Commute_km DESC
        ) AS Commute_Rank
    FROM EV_DATASET
    WHERE Will_Buy_EV = 'Yes'
      AND Daily_Commute_km IS NOT NULL
)
SELECT *
FROM Commute_Ranking
WHERE Commute_Rank <= 3;

-- Concept: NTILE(), LAG() and LEAD()
-- Query Number: 33
-- Business Question: How does EV purchase intention change between income quartiles?

WITH Income_Groups AS (
    SELECT
        id,
        Will_Buy_EV,
        NTILE(4) OVER (
            ORDER BY Annual_Income_USD
        ) AS Income_Quartile
    FROM EV_DATASET
    WHERE Annual_Income_USD IS NOT NULL
      AND Will_Buy_EV IS NOT NULL
),
Quartile_Analysis AS (
    SELECT
        Income_Quartile,
        COUNT(*) AS Total_Customers,
        ROUND(
            SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS Purchase_Rate
    FROM Income_Groups
    GROUP BY Income_Quartile
)
SELECT
    *,
    LAG(Purchase_Rate) OVER (
        ORDER BY Income_Quartile
    ) AS Previous_Quartile_Rate,
    LEAD(Purchase_Rate) OVER (
        ORDER BY Income_Quartile
    ) AS Next_Quartile_Rate
FROM Quartile_Analysis;

-- Concept: FIRST_VALUE() Window Function
-- Query Number: 34
-- Business Question: How does each city's purchase rate compare with the highest-performing city?

WITH City_Analysis AS (
    SELECT
        City_Type,
        COUNT(*) AS Total_Customers,
        ROUND(
            SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS Purchase_Rate
    FROM EV_DATASET
    WHERE Will_Buy_EV IS NOT NULL
    GROUP BY City_Type
)
SELECT
    City_Type,
    Total_Customers,
    Purchase_Rate,
    FIRST_VALUE(City_Type) OVER (
        ORDER BY Purchase_Rate DESC
    ) AS Highest_Rate_City,
    FIRST_VALUE(Purchase_Rate) OVER (
        ORDER BY Purchase_Rate DESC
    ) AS Highest_Purchase_Rate
FROM City_Analysis;

-- Concept: DENSE_RANK() and PARTITION BY
-- Query Number: 35
-- Business Question: What is the third-highest distinct income among EV-interested customers in each city?

WITH Income_Ranking AS (
    SELECT
        id,
        City_Type,
        Annual_Income_USD,
        DENSE_RANK() OVER (
            PARTITION BY City_Type
            ORDER BY Annual_Income_USD DESC
        ) AS Income_Rank
    FROM EV_DATASET
    WHERE Will_Buy_EV = 'Yes'
      AND Annual_Income_USD IS NOT NULL
)
SELECT
    id,
    City_Type,
    Annual_Income_USD
FROM Income_Ranking
WHERE Income_Rank = 3;

-- Concept: PERCENT_RANK()
-- Query Number: 36
-- Business Question: What is the relative income position of each EV-interested customer within their city?

SELECT
    id,
    City_Type,
    Annual_Income_USD,
    ROUND(
        PERCENT_RANK() OVER (
            PARTITION BY City_Type
            ORDER BY Annual_Income_USD
        ), 4
    ) AS Income_Percentile_Rank
FROM EV_DATASET
WHERE Will_Buy_EV = 'Yes'
  AND Annual_Income_USD IS NOT NULL;
  
-- Concept: CUME_DIST()
-- Query Number: 37
-- Business Question: How are daily commute distances distributed among EV-interested customers in each city?

SELECT
    id,
    City_Type,
    Daily_Commute_km,
    ROUND(
        CUME_DIST() OVER (
            PARTITION BY City_Type
            ORDER BY Daily_Commute_km
        ), 4
    ) AS Commute_Cumulative_Distribution
FROM EV_DATASET
WHERE Will_Buy_EV = 'Yes'
  AND Daily_Commute_km IS NOT NULL;
  
-- Concept: AVG() Window Function with ROWS BETWEEN
-- Query Number: 38
-- Business Question: How does the moving average of EV purchase intention change across age groups?

WITH Age_Groups AS (
    SELECT
        CASE
            WHEN Age BETWEEN 25 AND 34 THEN '25-34'
            WHEN Age BETWEEN 35 AND 44 THEN '35-44'
            WHEN Age BETWEEN 45 AND 54 THEN '45-54'
            WHEN Age BETWEEN 55 AND 64 THEN '55-64'
            WHEN Age BETWEEN 65 AND 69 THEN '65-69'
            ELSE 'Outside Range'
        END AS Age_Group,
        COUNT(*) AS Total_Customers,
        SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
            AS Interested_Customers
    FROM EV_DATASET
    WHERE Age IS NOT NULL
      AND Will_Buy_EV IS NOT NULL
    GROUP BY Age_Group
),
Purchase_Rates AS (
    SELECT
        *,
        ROUND(
            Interested_Customers * 100.0 / Total_Customers, 2
        ) AS Purchase_Rate
    FROM Age_Groups
)
SELECT
    Age_Group,
    Purchase_Rate,
    ROUND(
        AVG(Purchase_Rate) OVER (
            ORDER BY
                CASE Age_Group
                    WHEN '25-34' THEN 1
                    WHEN '35-44' THEN 2
                    WHEN '45-54' THEN 3
                    WHEN '55-64' THEN 4
                    WHEN '65-69' THEN 5
                    ELSE 6
                END
            ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
        ), 2
    ) AS Moving_Average
FROM Purchase_Rates;

-- Concept: CASE WHEN and GROUP BY
-- Query Number: 39
-- Business Question: Which city types have more charging stations near homes compared with workplaces?

SELECT
    City_Type,
    CASE
        WHEN SUM(Charging_Stations_Near_Home) >
             SUM(Charging_Stations_Near_Work)
            THEN 'More Stations Near Home'
        WHEN SUM(Charging_Stations_Near_Home) <
             SUM(Charging_Stations_Near_Work)
            THEN 'More Stations Near Work'
        ELSE 'Equal Stations'
    END AS Charging_Comparison,
    SUM(Charging_Stations_Near_Home) AS Total_Home_Stations,
    SUM(Charging_Stations_Near_Work) AS Total_Work_Stations
FROM EV_DATASET
WHERE Charging_Stations_Near_Home IS NOT NULL
  AND Charging_Stations_Near_Work IS NOT NULL
GROUP BY City_Type;

-- Concept: ROLLUP() and GROUPING()
-- Query Number: 40
-- Business Question: How does EV purchase intention vary by city and current car type, including subtotals?

SELECT
    CASE
        WHEN GROUPING(City_Type) = 1 THEN 'All Cities'
        ELSE City_Type
    END AS City,
    CASE
        WHEN GROUPING(Current_Car_Type) = 1 THEN 'All Car Types'
        ELSE Current_Car_Type
    END AS Car_Type,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Will_Buy_EV = 'Yes' THEN 1 ELSE 0 END)
        AS Interested_Customers
FROM EV_DATASET
WHERE Will_Buy_EV IS NOT NULL
GROUP BY City_Type, Current_Car_Type WITH ROLLUP;

-- Concept: EXISTS Subquery
-- Query Number: 41
-- Business Question: Which cities have customers interested in EVs despite not having home charging facilities?

SELECT DISTINCT
    E.City_Type
FROM EV_DATASET E
WHERE EXISTS (
    SELECT 1
    FROM EV_DATASET E2
    WHERE E2.City_Type = E.City_Type
      AND E2.Will_Buy_EV = 'Yes'
      AND E2.Home_Charging_Possible = 'No'
);

-- Concept: NOT EXISTS Subquery
-- Query Number: 42
-- Business Question: Which city types have no EV-interested customers with workplace charging stations available?

SELECT DISTINCT
    E.City_Type
FROM EV_DATASET E
WHERE NOT EXISTS (
    SELECT 1
    FROM EV_DATASET E2
    WHERE E2.City_Type = E.City_Type
      AND E2.Will_Buy_EV = 'Yes'
      AND E2.Charging_Stations_Near_Work > 0
);

-- Concept: GROUP_CONCAT() and DISTINCT
-- Query Number: 43
-- Business Question: What different current car types are represented among customers in each city?

SELECT
    City_Type,
    GROUP_CONCAT(
        DISTINCT Current_Car_Type
        ORDER BY Current_Car_Type
        SEPARATOR ', '
    ) AS Available_Car_Types
FROM EV_DATASET
WHERE Current_Car_Type IS NOT NULL
GROUP BY City_Type;

-- Concept: UNION ALL
-- Query Number: 44
-- Business Question: How do the total reported charging station counts near homes and workplaces compare across cities?

SELECT
    City_Type,
    'Home' AS Charging_Location,
    SUM(Charging_Stations_Near_Home) AS Total_Stations
FROM EV_DATASET
WHERE Charging_Stations_Near_Home IS NOT NULL
GROUP BY City_Type

UNION ALL

SELECT
    City_Type,
    'Workplace' AS Charging_Location,
    SUM(Charging_Stations_Near_Work) AS Total_Stations
FROM EV_DATASET
WHERE Charging_Stations_Near_Work IS NOT NULL
GROUP BY City_Type;

-- Concept: REGEXP
-- Query Number: 45
-- Business Question: Are there any invalid city type values in the customer dataset?

SELECT
    id,
    City_Type
FROM EV_DATASET
WHERE City_Type IS NOT NULL
  AND City_Type NOT REGEXP '^(Urban|Rural|Suburban)$';
  
  -- Concept: CASE WHEN and Data Validation
-- Query Number: 46
-- Business Question: Which customer records contain invalid numeric or categorical values?

SELECT
    id,
    Age,
    Annual_Income_USD,
    Daily_Commute_km,
    Number_of_Cars_Owned,
    Environmental_Concern_Level,
    Gender,
    City_Type,
    Current_Car_Type,
    Home_Charging_Possible,
    Subsidy_Available,
    Range_Anxiety_Level,
    Will_Buy_EV
FROM EV_DATASET
WHERE
       Age < 0
    OR Annual_Income_USD < 0
    OR Daily_Commute_km < 0
    OR Number_of_Cars_Owned < 0
    OR Charging_Stations_Near_Home < 0
    OR Charging_Stations_Near_Work < 0
    OR Environmental_Concern_Level NOT BETWEEN 1 AND 5
    OR Gender NOT IN ('Male', 'Female','Other')
    OR City_Type NOT IN ('Urban', 'Rural', 'Suburban')
    OR Current_Car_Type NOT IN ('Sedan', 'SUV', 'Hatchback', 'Truck')
    OR Home_Charging_Possible NOT IN ('Yes', 'No')
    OR Subsidy_Available NOT IN ('Yes', 'No')
    OR Range_Anxiety_Level NOT IN ('Low', 'Medium', 'High')
    OR Will_Buy_EV NOT IN ('Yes', 'No');

-- Concept: COALESCE()
-- Query Number: 47
-- Business Question: How can missing income and commute details be identified in customer records?

SELECT
    id,
    COALESCE(
        CAST(Annual_Income_USD AS CHAR),
        'Missing Income'
    ) AS Annual_Income,
    COALESCE(
        CAST(Daily_Commute_km AS CHAR),
        'Missing Commute'
    ) AS Daily_Commute
FROM EV_DATASET
WHERE Annual_Income_USD IS NULL
   OR Daily_Commute_km IS NULL;
   
   -- Concept: Aggregate Functions and NULLIF()
-- Query Number: 48
-- Business Question: What is the ratio of reported workplace charging stations to home charging stations?

SELECT
    COUNT(*) AS Valid_Records,
    SUM(Charging_Stations_Near_Home) AS Total_Home_Stations,
    SUM(Charging_Stations_Near_Work) AS Total_Work_Stations,
    ROUND(
        SUM(Charging_Stations_Near_Work) /
        NULLIF(SUM(Charging_Stations_Near_Home), 0),
        2
    ) AS Work_To_Home_Ratio
FROM EV_DATASET
WHERE Charging_Stations_Near_Home IS NOT NULL
  AND Charging_Stations_Near_Work IS NOT NULL;
  
  -- Concept: CREATE VIEW and Conditional Aggregation
-- Query Number: 49
-- Business Question: What are the key EV purchase intention, income, charging and subsidy indicators for each city?

CREATE OR REPLACE VIEW EV_City_Insights AS
SELECT
    City_Type,

    COUNT(*) AS Total_Customers,

    COUNT(Will_Buy_EV) AS Valid_Purchase_Responses,

    SUM(CASE
        WHEN Will_Buy_EV = 'Yes' THEN 1
        ELSE 0
    END) AS Interested_Customers,

    ROUND(
        SUM(CASE
            WHEN Will_Buy_EV = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / NULLIF(COUNT(Will_Buy_EV), 0),
        2
    ) AS Purchase_Rate,

    ROUND(AVG(Annual_Income_USD), 2) AS Average_Income,

    ROUND(AVG(Daily_Commute_km), 2) AS Average_Commute,

    ROUND(
        SUM(CASE
            WHEN Home_Charging_Possible = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(Home_Charging_Possible), 0),
        2
    ) AS Home_Charging_Rate,

    ROUND(
        SUM(CASE
            WHEN Subsidy_Available = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(Subsidy_Available), 0),
        2
    ) AS Subsidy_Availability_Rate,

    ROUND(
        SUM(CASE
            WHEN Range_Anxiety_Level = 'High' THEN 1
            ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(Range_Anxiety_Level), 0),
        2
    ) AS High_Range_Anxiety_Rate

FROM EV_DATASET
GROUP BY City_Type;
  
-- QUERY 50
-- SQL CONCEPT: SELECT FROM VIEW, ORDER BY
-- BUSINESS QUESTION:
-- Which city type has the highest EV purchase intention?

SELECT *
FROM EV_City_Insights


ORDER BY Purchase_Rate DESC;

-- Query 1: Customer and Manufacturer Details

-- SQL Concept:
-- INNER JOIN

SELECT
    e.id,
    e.Age,
    e.Current_Car_Type,
    m.Manufacturer_Name,
    m.EV_Model

FROM EV_DATASET e

INNER JOIN EV_Manufacturer m
    ON e.Current_Car_Type = m.Current_Car_Type;
    
-- Query 2: Complete Customer Information

-- SQL Concept:
-- LEFT JOIN

-- Business Question:
-- Display all customers and their matching
-- manufacturer information, if available.

SELECT
    e.id,
    e.Current_Car_Type,
    m.Manufacturer_Name,
    m.EV_Model

FROM EV_DATASET e

LEFT JOIN EV_Manufacturer m
    ON e.Current_Car_Type = m.Current_Car_Type;
    
-- Query 3: Complete Manufacturer Information

-- SQL Concept:
-- RIGHT JOIN

-- Business Question:
-- Display all manufacturer models and their
-- matching customer vehicle categories.

SELECT
    e.id,
    e.Current_Car_Type,
    m.Manufacturer_Name,
    m.EV_Model

FROM EV_DATASET e

RIGHT JOIN EV_Manufacturer m
    ON e.Current_Car_Type = m.Current_Car_Type;
    
-- Query 4: Customer Count by Manufacturer Model

-- SQL Concept:
-- LEFT JOIN
-- GROUP BY
-- COUNT()
-- ORDER BY

-- Business Question:
-- How many customer records are associated
-- with each manufacturer and EV model category?

SELECT
    m.Manufacturer_Name,
    m.EV_Model,
    m.Current_Car_Type,
    COUNT(e.id) AS Total_Customers

FROM EV_Manufacturer m

LEFT JOIN EV_DATASET e
    ON m.Current_Car_Type = e.Current_Car_Type

GROUP BY
    m.Manufacturer_Name,
    m.EV_Model,
    m.Current_Car_Type

ORDER BY Total_Customers DESC;

-- Query 5: SUV Customer Analysis

-- SQL Concept:
-- INNER JOIN
-- WHERE

-- Business Question:
-- Which customers belong to the SUV category
-- and what manufacturer models match that category?

SELECT
    e.id,
    e.Age,
    e.Current_Car_Type,
    m.Manufacturer_Name,
    m.EV_Model

FROM EV_DATASET e

INNER JOIN EV_Manufacturer m
    ON e.Current_Car_Type = m.Current_Car_Type

WHERE e.Current_Car_Type = 'SUV';

-- Query 6: High-Volume Customer Categories

-- SQL Concept:
-- INNER JOIN
-- GROUP BY
-- COUNT()
-- HAVING

-- Business Question:Which manufacturer-model combinations are associated with more than 100,000 customer records?

SELECT
    m.Manufacturer_Name,
    m.EV_Model,
    COUNT(e.id) AS Total_Customers

FROM EV_Manufacturer m

INNER JOIN EV_DATASET e
    ON m.Current_Car_Type = e.Current_Car_Type
GROUP BY
    m.Manufacturer_Name,
    m.EV_Model
HAVING COUNT(e.id) > 100000;

    

