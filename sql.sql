SELECT TOP 10 *
FROM dbo.retail_sales_clean; 

SELECT COUNT(*) AS TotalRows
FROM dbo.retail_sales_clean; 

-- reconciliation
SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderID) AS UniqueOrders
FROM dbo.retail_sales_clean; 

-- Calculate the 4 business KPIs
SELECT
    COUNT(DISTINCT OrderID) AS TotalOrders,
    SUM(Revenue) AS TotalRevenue,
    SUM(Profit) AS TotalProfit,
    SUM(Revenue) /
        NULLIF(COUNT(DISTINCT OrderID), 0)
        AS AverageOrderValue
FROM dbo.retail_sales_clean; 

-- Revenue by region
SELECT
    Region,
    COUNT(DISTINCT OrderID) AS Orders,
    SUM(Revenue) AS Revenue,
    SUM(Profit) AS Profit
FROM dbo.retail_sales_clean
GROUP BY Region
ORDER BY Revenue DESC;

-- Revenue by category
SELECT
    Category,
    COUNT(DISTINCT OrderID) AS Orders,
    SUM(Revenue) AS Revenue,
    SUM(Profit) AS Profit
FROM dbo.retail_sales_clean
GROUP BY Category
ORDER BY Revenue DESC;


-- Monthly revenue trend
SELECT
    Year,
    Month,
    COUNT(DISTINCT OrderID) AS Orders,
    SUM(Revenue) AS Revenue,
    SUM(Profit) AS Profit
FROM dbo.retail_sales_clean
GROUP BY Year, Month
ORDER BY Year, Month;

-- Find top products
SELECT
    ProductName,
    COUNT(DISTINCT OrderID) AS Orders,
    SUM(Revenue) AS Revenue,
    SUM(Profit) AS Profit
FROM dbo.retail_sales_clean
GROUP BY ProductName
ORDER BY Revenue DESC;