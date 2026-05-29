Create database retail_analysis;
Use retail_analysis;
CREATE TABLE retail_sales (
    Order_ID INT,
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    Product VARCHAR(100),
    Category VARCHAR(50),
    Region VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2),
    Inventory_Stock INT
);
SELECT * FROM retail_sales_dataset
LIMIT 10;

-- Total Sales by Category
SELECT Category, ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales_dataset
GROUP BY Category
ORDER BY Total_Sales DESC;

 -- Most Profitable Products
 SELECT Product, ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales_dataset
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 5;

-- Monthly Sales Trend
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
       ROUND(SUM(Sales),2) AS Monthly_Revenue
FROM retail_sales_dataset
GROUP BY Month
ORDER BY Month;

-- Region Wise Performance
SELECT Region,
       ROUND(SUM(Sales),2) AS Total_Sales,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales_dataset
GROUP BY Region;

-- Repeat Customers
SELECT Customer_ID,
       COUNT(Order_ID) AS Total_Orders,
       ROUND(SUM(Sales),2) AS Total_Spent
FROM retail_sales_dataset
GROUP BY Customer_ID
HAVING COUNT(Order_ID) > 5
ORDER BY Total_Spent DESC;

-- CTE
WITH ProductSales AS (
    SELECT Product,
           SUM(Sales) AS TotalSales
    FROM retail_sales_dataset
    GROUP BY Product
)
SELECT *
FROM ProductSales
ORDER BY TotalSales DESC;

-- Window function
SELECT Product,
       Region,
       SUM(Sales) AS Total_Sales,
       RANK() OVER(PARTITION BY Region ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM retail_sales_dataset
GROUP BY Product, Region;

-- VIEW
CREATE VIEW RegionalSales AS
SELECT Region,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM retail_sales_dataset
GROUP BY Region;