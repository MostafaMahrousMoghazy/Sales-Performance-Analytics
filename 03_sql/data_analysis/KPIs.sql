-- KPIs 1-11

WITH Order_Shipping AS
(
    SELECT DISTINCT
        [Order ID],
        [Order Date],
        [Ship Date]
    FROM dbo.Fact
)

SELECT
    SUM(F.Sales) AS Total_Sales,

    SUM(F.Profit) AS Total_Profit,

    SUM(F.Profit) / NULLIF(SUM(F.Sales), 0)
        AS Profit_Margin,

    COUNT(DISTINCT F.[Order ID]) AS Order_Count,

    SUM(F.Sales) /
        NULLIF(COUNT(DISTINCT F.[Order ID]), 0)
        AS Average_Order_Value,

    COUNT(DISTINCT F.[Customer ID]) AS Customer_Count,

    SUM(F.Sales) /
        NULLIF(COUNT(DISTINCT F.[Customer ID]), 0)
        AS Sales_Per_Customer,

    CAST(COUNT(DISTINCT F.[Order ID]) AS DECIMAL(18,2)) /
        NULLIF(COUNT(DISTINCT F.[Customer ID]), 0)
        AS Orders_Per_Customer,

    (
        SELECT AVG(CAST(
            DATEDIFF(DAY, [Order Date], [Ship Date])
            AS DECIMAL(10,2)
        ))
        FROM Order_Shipping
    ) AS Average_Shipping_Days,

    AVG(F.Discount) AS Average_Discount,

    CAST(
        SUM(CASE WHEN F.Profit < 0 THEN 1.0 ELSE 0 END)
        / NULLIF(COUNT(F.Profit), 0)
        AS DECIMAL(10,4)
    ) AS Loss_Making_Line_Share

FROM dbo.Fact F;

-- KPI 12: YoY Sales Growth

WITH Yearly_Sales AS
(
    SELECT
        YEAR([Order Date]) AS Sales_Year,
        SUM(Sales) AS Total_Sales
    FROM dbo.Fact
    GROUP BY YEAR([Order Date])
)

SELECT
    Sales_Year,
    Total_Sales,

    LAG(Total_Sales) OVER (ORDER BY Sales_Year)
        AS Previous_Year_Sales,

    (
        Total_Sales -
        LAG(Total_Sales) OVER (ORDER BY Sales_Year)
    ) /
    NULLIF(
        LAG(Total_Sales) OVER (ORDER BY Sales_Year),
        0
    ) AS YoY_Sales_Growth

FROM Yearly_Sales
ORDER BY Sales_Year;