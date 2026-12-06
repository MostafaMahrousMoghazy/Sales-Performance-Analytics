CREATE TABLE dbo.Dim_Product (
    ProductKey INT PRIMARY KEY,
    [Product Name] NVARCHAR(500),
    Category NVARCHAR(100),
    [Sub-Category] NVARCHAR(100)
);

CREATE TABLE dbo.Dim_Customer (
    [Customer ID] NVARCHAR(50) PRIMARY KEY,
    [Customer Name] NVARCHAR(255),
    Segment NVARCHAR(100)
);

CREATE TABLE dbo.Dim_Geography (
    GeographyKey INT PRIMARY KEY,
    City NVARCHAR(100),
    [State] NVARCHAR(100),
    Country NVARCHAR(100),
    [Postal Code] NVARCHAR(20),
    Market NVARCHAR(100),
    Region NVARCHAR(100)
);

CREATE TABLE dbo.Dim_Shipping (
    ShippingKey INT PRIMARY KEY,
    [Ship Mode] NVARCHAR(100),
    [Order Priority] NVARCHAR(100)
);

CREATE TABLE dbo.Fact (
    [Row ID] INT PRIMARY KEY,
    [Order ID] NVARCHAR(50),
    [Order Date] DATE,
    [Ship Date] DATE,
    [Customer ID] NVARCHAR(50),
    ProductKey INT,
    GeographyKey INT,
    ShippingKey INT,
    Sales DECIMAL(18,2),
    Quantity INT,
    Discount DECIMAL(10,4),
    Profit DECIMAL(18,2),
    [Shipping Cost] DECIMAL(18,2),

    CONSTRAINT FK_Fact_Product
        FOREIGN KEY (ProductKey)
        REFERENCES dbo.Dim_Product(ProductKey),

    CONSTRAINT FK_Fact_Customer
        FOREIGN KEY ([Customer ID])
        REFERENCES dbo.Dim_Customer([Customer ID]),

    CONSTRAINT FK_Fact_Geography
        FOREIGN KEY (GeographyKey)
        REFERENCES dbo.Dim_Geography(GeographyKey),

    CONSTRAINT FK_Fact_Shipping
        FOREIGN KEY (ShippingKey)
        REFERENCES dbo.Dim_Shipping(ShippingKey)
);


INSERT INTO dbo.Dim_Product
    (ProductKey, [Product Name], Category, [Sub-Category])
SELECT
    ProductKey, Product_Name, Category, Sub_Category
FROM dbo.stg_Dim_Product;


INSERT INTO dbo.Dim_Customer
    ([Customer ID], [Customer Name], Segment)
SELECT
    Customer_ID,
    Customer_Name,
    Segment
FROM dbo.stg_Dim_Customer;


INSERT INTO dbo.Dim_Geography
    (GeographyKey, City, [State], Country,
     [Postal Code], Market, Region)
SELECT
    GeographyKey, City, [State], Country,
    Postal_Code, Market, Region
FROM dbo.stg_Dim_Geography;


INSERT INTO dbo.Dim_Shipping
    (ShippingKey, [Ship Mode], [Order Priority])
SELECT
    ShippingKey, Ship_Mode, Order_Priority
FROM dbo.stg_Dim_Shipping;


INSERT INTO dbo.Fact
(
    [Row ID], [Order ID], [Order Date], [Ship Date],
    [Customer ID], ProductKey, GeographyKey, ShippingKey,
    Sales, Quantity, Discount, Profit, [Shipping Cost]
)
SELECT
    Row_ID, Order_ID, Order_Date, Ship_Date, Customer_ID,
    ProductKey, GeographyKey, ShippingKey,
    TRY_CONVERT(DECIMAL(18,2), Sales),
    TRY_CONVERT(INT, Quantity),
    TRY_CONVERT(DECIMAL(10,4), Discount),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(LTRIM(RTRIM(Profit)), '')),
    TRY_CONVERT(DECIMAL(18,2), Shipping_Cost)
FROM dbo.stg_Fact
WHERE Row_ID IS NOT NULL;

SELECT COUNT(*) AS TotalFactRows
FROM dbo.Fact;