
USE DEPI_Sales;
GO

-- 1. Check Table Row Counts

SELECT 'Fact' AS Table_Name, COUNT(*) AS Total_Rows
FROM dbo.Fact

UNION ALL

SELECT 'Dim_Product', COUNT(*) FROM dbo.Dim_Product

UNION ALL

SELECT 'Dim_Customer', COUNT(*) FROM dbo.Dim_Customer

UNION ALL

SELECT 'Dim_Geography', COUNT(*) FROM dbo.Dim_Geography

UNION ALL

SELECT 'Dim_Shipping', COUNT(*) FROM dbo.Dim_Shipping;


-- 2. Check Duplicate Primary Keys

SELECT
    [Row ID],
    COUNT(*) AS Duplicate_Count
FROM dbo.Fact
GROUP BY [Row ID]
HAVING COUNT(*) > 1;

-- 3. Check Referential Integrity

SELECT 'Product' AS Relationship_Name, COUNT(*) AS Orphan_Rows
FROM dbo.Fact F
LEFT JOIN dbo.Dim_Product P
    ON F.ProductKey = P.ProductKey
WHERE P.ProductKey IS NULL

UNION ALL

SELECT 'Customer', COUNT(*)
FROM dbo.Fact F
LEFT JOIN dbo.Dim_Customer C
    ON F.[Customer ID] = C.[Customer ID]
WHERE C.[Customer ID] IS NULL

UNION ALL

SELECT 'Geography', COUNT(*)
FROM dbo.Fact F
LEFT JOIN dbo.Dim_Geography G
    ON F.GeographyKey = G.GeographyKey
WHERE G.GeographyKey IS NULL

UNION ALL

SELECT 'Shipping', COUNT(*)
FROM dbo.Fact F
LEFT JOIN dbo.Dim_Shipping S
    ON F.ShippingKey = S.ShippingKey
WHERE S.ShippingKey IS NULL;

-- 4. Check Missing Values in Important Columns

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN [Row ID] IS NULL THEN 1 ELSE 0 END) AS Missing_Row_ID,
    SUM(CASE WHEN [Order ID] IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN [Order Date] IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Date,
    SUM(CASE WHEN [Customer ID] IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit
FROM dbo.Fact;
