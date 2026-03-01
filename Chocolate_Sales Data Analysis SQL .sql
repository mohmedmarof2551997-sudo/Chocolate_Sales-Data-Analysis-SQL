-- Retrieve all columns and rows from the Students table
SELECT * FROM Chocolate_Sales

SELECT 
    SUM(Amount)       AS Total_Sales,       -- Calculate the total sales from all sales
    SUM(Boxes_Shipped) AS Total_Boxes       -- Calculate the total number of boxes shipped
FROM chocolate_sales                        -- From the chocolate_sales table

-- Q2 — Sales by Country
SELECT 
    Country,                                  -- Select the country
    SUM(Amount) AS Total_Sales                -- Sum of sales for each country
FROM chocolate_sales                          -- From chocolate_sales table
GROUP BY Country                              -- Group data by country
ORDER BY Total_Sales DESC                    -- Order results by total sales in descending order

-- Q3 — Sales by Sales Person
SELECT 
    Sales_Person,                             -- Select the sales person
    SUM(Amount) AS Total_Sales                -- Sum of sales for each sales person
FROM chocolate_sales                          -- From chocolate_sales table
GROUP BY Sales_Person                         -- Group data by sales person
ORDER BY Total_Sales DESC                    -- Order results by total sales in descending order

-- Q4 — Sales by Product
SELECT 
    Product,                                  -- Select the product
    SUM(Amount) AS Total_Sales,               -- Sum of revenue for each product
    SUM(Boxes_Shipped) AS Total_Boxes         -- Sum of boxes shipped for each product
FROM chocolate_sales                          -- From chocolate_sales table
GROUP BY Product                              -- Group data by product
ORDER BY Total_Sales DESC                   -- Order results by total sales in descending order

-- Q5 — Monthly Sales Trend
SELECT 
    YEAR(Date)  AS Year,                       -- Extract the year from the date
    MONTH(Date) AS Month,                      -- Extract the month from the date
    SUM(Amount) AS Monthly_Sales              -- Calculate total sales for each month
FROM chocolate_sales                          -- From chocolate_sales table
GROUP BY YEAR(Date), MONTH(Date)              -- Group by year and month
ORDER BY Year, Month                        -- Order results 

-- Q6 — Average Revenue per Box

DECLARE @Avg_Revenue_Per_Box DECIMAL(10, 2); -- Declare the variable

SELECT @Avg_Revenue_Per_Box = ROUND(SUM(Amount) / SUM(Boxes_Shipped), 2) -- Store the query result into the variable

FROM chocolate_sales;

SELECT @Avg_Revenue_Per_Box AS Avg_Revenue_Per_Box;  -- View the stored value

SELECT TOP 5
    Product,                        -- Select the product
    SUM(Amount) AS Total_Sales      -- Sum of revenue for each product
FROM chocolate_sales                -- From chocolate_sales table
GROUP BY Product                    -- Group by product
ORDER BY Total_Sales DESC        -- Order by total sales descending

-- Q8 — Year-over-Year Comparison 
--by CTE AND LEFTJOIN
 WITH Sales AS (
    SELECT YEAR(Date) AS Year, -- Extract the year from the date
    SUM(Amount) AS Total_Sales  -- Sum of revenue for each product
    FROM chocolate_sales         -- From chocolate_sales table
    GROUP BY YEAR(Date)           -- Group by YEAR
   
)

SELECT 
    a.Year,            -- Current year from table alias 'a'
    a.Total_Sales,      -- Total sales for the current year
    b.Total_Sales  AS Prev_Year_Sales, -- Total sales from the previous year 
    ROUND((a.Total_Sales - b.Total_Sales) * 100, 2)  AS YoY_Growth -- Calculate Year-over-Year growth percentage

FROM Sales a       --representing current year sales (alias 'a')
LEFT JOIN Sales b ON a.Year = b.Year + 1   --Join the same table again as previous year data (alias 'b')
 ORDER BY Total_Sales         -- Order by total sales  


 -- Q9 — Revenue Share by Country
SELECT 
    Country,                                   -- Select the country
    SUM(Amount) AS Revenue,                    -- Total sales for the country
    ROUND(SUM(Amount) / (SELECT SUM(Amount) FROM chocolate_sales) * 100, 2) AS Revenue_Share -- Percentage of total sales contributed by the country
FROM chocolate_sales                          -- From chocolate_sales table
GROUP BY Country                              -- Group by country
ORDER BY Revenue DESC;                        -- Order by revenue descending


-- Q10 — Quarterly Performance by Year
SELECT 
    YEAR(Date)    AS Year,                      -- Extract year from the date
    DATEPART(QUARTER, Date) AS Quarter,       -- Extract quarter 
    SUM(Amount)   AS Quarterly_Sales           -- Calculate total sales for each quarter
FROM chocolate_sales                          -- From chocolate_sales table
GROUP BY YEAR(Date), DATEPART(QUARTER, Date)             -- Group by year and quarter
ORDER BY Year, Quarter;                        -- Order results by year and quarter

