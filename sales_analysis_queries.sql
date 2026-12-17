
-- 1. Total Sales, Profit and Orders
SELECT
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales_data;

-- 2. Category-wise Sales
SELECT
    Category,
    SUM(Sales_Amount) AS Total_Sales
FROM sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 3. Region-wise Sales
SELECT
    Region,
    SUM(Sales_Amount) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 4. Monthly Sales
SELECT
    strftime('%m', Order_Date) AS Month_Number,
    strftime('%Y-%m', Order_Date) AS Month,
    SUM(Sales_Amount) AS Total_Sales
FROM sales_data
GROUP BY Month_Number, Month
ORDER BY Month;

-- 5. Top 10 Products
SELECT
    Product,
    SUM(Sales_Amount) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 10;

-- 6. Top 10 Customers
SELECT
    Customer_Name,
    SUM(Sales_Amount) AS Total_Sales
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- 7. Average Sales by Category
SELECT
    Category,
    ROUND(AVG(Sales_Amount), 2) AS Average_Sales
FROM sales_data
GROUP BY Category;
