-- Q1.1: Yearly Sales and Profit

SELECT
    YEAR(F.[Order Date]) AS Sales_Year,
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit,
    SUM(F.Profit) / NULLIF(SUM(F.Sales), 0) AS Profit_Margin
FROM dbo.Fact F
GROUP BY YEAR(F.[Order Date])
ORDER BY Sales_Year;

-- Q1.2: Monthly Sales Seasonality

SELECT
    MONTH(F.[Order Date]) AS Month_Number,
    DATENAME(MONTH, F.[Order Date]) AS Month_Name,
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit
FROM dbo.Fact F
GROUP BY
    MONTH(F.[Order Date]),
    DATENAME(MONTH, F.[Order Date])
ORDER BY Month_Number;

-- Q2: Category and Sub-Category Performance

SELECT
    P.Category,
    P.[Sub-Category],
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit,
    SUM(F.Profit) / NULLIF(SUM(F.Sales), 0) AS Profit_Margin,
    SUM(F.Quantity) AS Total_Quantity
FROM dbo.Fact F
JOIN dbo.Dim_Product P
    ON F.ProductKey = P.ProductKey
GROUP BY
    P.Category,
    P.[Sub-Category]
ORDER BY Total_Sales DESC;

-- Q3.1: Regional Performance

SELECT TOP 10
    G.Region,
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit,
    SUM(F.Profit) / NULLIF(SUM(F.Sales), 0) AS Profit_Margin
FROM dbo.Fact F
JOIN dbo.Dim_Geography G
    ON F.GeographyKey = G.GeographyKey
GROUP BY G.Region
ORDER BY Total_Sales DESC;

-- Q3.2: Top 10 States by Sales

SELECT TOP 10
    G.Country,
    G.State,
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit
FROM dbo.Fact F
JOIN dbo.Dim_Geography G
    ON F.GeographyKey = G.GeographyKey
GROUP BY
    G.Country,
    G.State
ORDER BY Total_Sales DESC;

-- Q3.3: Bottom 10 States by Profit

SELECT TOP 10
    G.Country,
    G.State,
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit
FROM dbo.Fact F
JOIN dbo.Dim_Geography G
    ON F.GeographyKey = G.GeographyKey
GROUP BY
    G.Country,
    G.State
ORDER BY Total_Profit ASC;

-- Q4: Customer Segment Performance

SELECT
    C.Segment,
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit,
    SUM(F.Profit) / NULLIF(SUM(F.Sales), 0) AS Profit_Margin,
    COUNT(DISTINCT F.[Order ID]) AS Total_Orders,
    COUNT(DISTINCT F.[Customer ID]) AS Total_Customers
FROM dbo.Fact F
JOIN dbo.Dim_Customer C
    ON F.[Customer ID] = C.[Customer ID]
GROUP BY C.Segment
ORDER BY Total_Sales DESC;

-- Q5: Average Order Value Over Time

SELECT
    YEAR([Order Date]) AS Sales_Year,
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT [Order ID]) AS Total_Orders,
    SUM(Sales) / NULLIF(COUNT(DISTINCT [Order ID]), 0)
        AS Average_Order_Value
FROM dbo.Fact
GROUP BY YEAR([Order Date])
ORDER BY Sales_Year;

-- Q6: Discount Impact on Profit

SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.10 THEN '0% - 10%'
        WHEN Discount <= 0.20 THEN '10% - 20%'
        WHEN Discount <= 0.30 THEN '20% - 30%'
        ELSE 'Above 30%'
    END AS Discount_Range,

    COUNT(*) AS Order_Lines,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Profit) / NULLIF(SUM(Sales), 0) AS Profit_Margin

FROM dbo.Fact
GROUP BY
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.10 THEN '0% - 10%'
        WHEN Discount <= 0.20 THEN '10% - 20%'
        WHEN Discount <= 0.30 THEN '20% - 30%'
        ELSE 'Above 30%'
    END
ORDER BY MIN(Discount);

-- Q7: Shipping Mode Performance

WITH Order_Shipping AS
(
    SELECT DISTINCT
        F.[Order ID],
        S.[Ship Mode],
        F.[Order Date],
        F.[Ship Date],
        DATEDIFF(DAY, F.[Order Date], F.[Ship Date])
            AS Shipping_Days
    FROM dbo.Fact F
    JOIN dbo.Dim_Shipping S
        ON F.ShippingKey = S.ShippingKey
)

SELECT
    [Ship Mode],
    COUNT(*) AS Total_Orders,
    AVG(CAST(Shipping_Days AS DECIMAL(10,2)))
        AS Average_Shipping_Days
FROM Order_Shipping
GROUP BY [Ship Mode]
ORDER BY Total_Orders DESC;

-- Q8.1: Top 10 Customers

SELECT TOP 10
    C.[Customer ID],
    C.[Customer Name],
    SUM(F.Sales) AS Total_Sales,
    SUM(F.Profit) AS Total_Profit,
    COUNT(DISTINCT F.[Order ID]) AS Total_Orders
FROM dbo.Fact F
JOIN dbo.Dim_Customer C
    ON F.[Customer ID] = C.[Customer ID]
GROUP BY
    C.[Customer ID],
    C.[Customer Name]
ORDER BY Total_Sales DESC;

-- Q8.2: Returning Customers

WITH Customer_Orders AS
(
    SELECT
        [Customer ID],
        COUNT(DISTINCT [Order ID]) AS Total_Orders
    FROM dbo.Fact
    GROUP BY [Customer ID]
)

SELECT
    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Total_Orders > 1 THEN 1
        ELSE 0
    END) AS Returning_Customers,

    SUM(CASE
        WHEN Total_Orders = 1 THEN 1
        ELSE 0
    END) AS One_Time_Customers,

    CAST(
        100.0 * SUM(CASE
            WHEN Total_Orders > 1 THEN 1
            ELSE 0
        END) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Returning_Customer_Percentage

FROM Customer_Orders;