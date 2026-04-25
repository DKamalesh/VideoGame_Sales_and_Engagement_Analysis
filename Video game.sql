CREATE DATABASE Video_Game;

USE Video_Game;

CREATE TABLE games (
    Name VARCHAR(255),
    Rating FLOAT,
    Genres VARCHAR(255),
    Plays INT,
    Wishlist INT,
    Backlogs INT,
    Release_Date DATE,
    `Year` INT,
    Team VARCHAR(255)
);

CREATE TABLE sales (
    Name VARCHAR(255),
    Platform VARCHAR(50),
    Year INT,
    Genre VARCHAR(100),
    Publisher VARCHAR(255),
    NA_Sales FLOAT,
    EU_Sales FLOAT,
    JP_Sales FLOAT,
    Other_Sales FLOAT,
    Global_Sales FLOAT
);

CREATE TABLE merged AS
SELECT 
    g.Name,
    g.Rating,
    g.Genres,
    g.Plays,
    g.Wishlist,
    g.Backlogs,
    g.Release_Date,
    g.Year,
    g.Team,
    s.Platform,
    s.Genre AS Sales_Genre,
    s.Publisher,
    s.NA_Sales,
    s.EU_Sales,
    s.JP_Sales,
    s.Other_Sales,
    s.Global_Sales
FROM games g
LEFT JOIN sales s
ON g.Name = s.Name
AND g.Year = s.Year;


SELECT COUNT(*) FROM games;
SELECT COUNT(*) FROM sales;
SELECT COUNT(*) FROM merged;

SELECT COUNT(DISTINCT Name) FROM merged;

SELECT * FROM games;

SELECT COUNT(*) 
FROM games
WHERE Team IS NULL;



-- CREATE TABLE mer AS
-- SELECT 
--     g.*,
--     s.Platform,
--     s.Genre AS Sales_Genre,
--     s.Publisher,
--     s.NA_Sales,
--     s.EU_Sales,
--     s.JP_Sales,
--     s.Other_Sales,
--     s.Global_Sales
-- FROM games g
-- LEFT JOIN sales s
-- ON TRIM(g.Name) = TRIM(s.Name);

-- SELECT COUNT(*) FROM mer;

-- SELECT COUNT(DISTINCT Name) FROM mer;

-- Drop table mer

-- GAMES DATASET
SELECT COUNT(DISTINCT(Name)) FROM games;
SELECT AVG(Rating) FROM games;
SELECT SUM(plays) FROM games;

-- SALES DATASET
SELECT SUM(Global_Sales) FROM sales;

SELECT SUM(NA_Sales), SUM(EU_Sales), SUM(JP_Sales), SUM(Other_Sales) FROM sales;

SELECT SUM(Golbal_Sales) FROM sales GROUP BY Platform;
-- MERGE DATASEET

