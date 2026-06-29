CREATE DATABASE AmazonProject;
 
USE AmazonProject;


CREATE TABLE amazon_orders (
 
    order_id         VARCHAR(20) PRIMARY KEY,
    order_date       DATE,
    customer_id      VARCHAR(20),
    customer_name    VARCHAR(100),
    product_id       VARCHAR(20),
    product_name     VARCHAR(150),
    category         VARCHAR(100),
    brand            VARCHAR(100),
    quantity         INT,
    unit_price       DECIMAL(10,2),
    discount         DECIMAL(5,2),
    tax              DECIMAL(10,2),
    shipping_cost    DECIMAL(10,2),
    total_amount     DECIMAL(10,2),
    payment_method   VARCHAR(50),
    order_status     VARCHAR(50),
    city             VARCHAR(100),
    state            VARCHAR(10),
    country          VARCHAR(50),
    seller_id        VARCHAR(20)
 
);

SELECT COUNT(*)
AS Total_Records
FROM amazon_orders;


SELECT
    order_id,
    COUNT(*) AS Count
FROM amazon_orders
GROUP BY order_id
HAVING COUNT(*) > 1;


SELECT *
FROM amazon_orders
WHERE
    order_id       IS NULL
OR  order_date     IS NULL
OR  customer_id    IS NULL
OR  product_id     IS NULL
OR  category       IS NULL
OR  total_amount   IS NULL
OR  order_status   IS NULL;


SELECT *
FROM amazon_orders
WHERE unit_price <= 0
OR    total_amount <= 0;

SELECT DISTINCT order_status
FROM amazon_orders;


SELECT DISTINCT payment_method
FROM amazon_orders;


DELETE FROM amazon_orders
WHERE order_id IN (
 
    SELECT order_id
    FROM (
        SELECT
            order_id,
            ROW_NUMBER() OVER(PARTITION BY order_id ORDER BY order_id) AS rn
        FROM amazon_orders
    ) t
    WHERE rn > 1
 
);

-------------------------------------------------

-- Total Orders
 
SELECT COUNT(*)
AS Total_Orders
FROM amazon_orders;

Select * from amazon_orders;

------------------------------------------------

-- Total Unique Customers
 
SELECT COUNT(DISTINCT customer_id)
AS Total_Customers
FROM amazon_orders;

-------------------------------------------------

-- Total Unique Products
 
SELECT COUNT(DISTINCT product_id)
AS Total_Products
FROM amazon_orders;

-------------------------------------------------------
-- Total Categories
 
SELECT COUNT(DISTINCT category)
AS Total_Categories
FROM amazon_orders;
 
------------------------------------------------------
 
-- Total Brands
 
SELECT COUNT(DISTINCT brand)
AS Total_Brands
FROM amazon_orders;
 
------------------------------------------------------
 
-- Total Sellers
 
SELECT COUNT(DISTINCT seller_id)
AS Total_Sellers
FROM amazon_orders;
 
------------------------------------------------------
 
-- Total Revenue Generated
 
SELECT ROUND(SUM(total_amount), 2)
AS Total_Revenue
FROM amazon_orders;
 
------------------------------------------------------
 
-- Average Order Value
 
SELECT ROUND(AVG(total_amount), 2)
AS Avg_Order_Value
FROM amazon_orders;
 
------------------------------------------------------
 
-- Highest Order Value
 
SELECT MAX(total_amount)
AS Highest_Order
FROM amazon_orders;
 
------------------------------------------------------
 
-- Lowest Order Value
 
SELECT MIN(total_amount)
AS Lowest_Order
FROM amazon_orders;
 
------------------------------------------------------
 
-- Average Unit Price
 
SELECT ROUND(AVG(unit_price), 2)
AS Avg_Unit_Price
FROM amazon_orders;
 
------------------------------------------------------
 
-- Average Discount
 
SELECT ROUND(AVG(discount) * 100, 2)
AS Avg_Discount_Percent
FROM amazon_orders;



-- Orders with Total Amount Greater Than ₹1000
 
SELECT *
FROM amazon_orders
WHERE total_amount > 1000;
 
------------------------------------------------------
 
-- Delivered Orders Only
 
SELECT *
FROM amazon_orders
WHERE order_status = 'Delivered';
 
------------------------------------------------------
 
-- Cancelled Orders
 
SELECT *
FROM amazon_orders
WHERE order_status = 'Cancelled';
 
------------------------------------------------------
 
-- Orders Paid via UPI
 
SELECT *
FROM amazon_orders
WHERE payment_method = 'UPI';
 
------------------------------------------------------
 
-- Electronics Category Orders
 
SELECT *
FROM amazon_orders
WHERE category = 'Electronics';
 
------------------------------------------------------
 
-- Orders with Discount Greater Than 20%
 
SELECT *
FROM amazon_orders
WHERE discount > 0.20;
 
------------------------------------------------------
 
-- Orders from India
 
SELECT *
FROM amazon_orders
WHERE country = 'India';
 
------------------------------------------------------
 
-- Orders Placed in 2024
 
SELECT *
FROM amazon_orders
WHERE YEAR(order_date) = 2024;
 
------------------------------------------------------
 
-- High Value Orders (Total Amount > ₹2000)
 
SELECT
    order_id,
    customer_name,
    product_name,
    total_amount,
    order_status
FROM amazon_orders
WHERE total_amount > 2000
ORDER BY total_amount DESC;
 
------------------------------------------------------
 
-- Orders with No Discount Applied
 
SELECT *
FROM amazon_orders
WHERE discount = 0;

------------------------------------------------------

-- Category Wise Total Revenue
 
SELECT
    category,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY category
ORDER BY Total_Revenue DESC;
 
------------------------------------------------------
 
-- Category Wise Total Orders
 
SELECT
    category,
    COUNT(*) AS Total_Orders
FROM amazon_orders
GROUP BY category
ORDER BY Total_Orders DESC;
 
------------------------------------------------------
 
-- Brand Wise Average Unit Price
 
SELECT
    brand,
    ROUND(AVG(unit_price), 2) AS Avg_Unit_Price
FROM amazon_orders
GROUP BY brand
ORDER BY Avg_Unit_Price DESC;
 
------------------------------------------------------
 
-- Payment Method Wise Order Count
 
SELECT
    payment_method,
    COUNT(*) AS Total_Orders
FROM amazon_orders
GROUP BY payment_method
ORDER BY Total_Orders DESC;
 
------------------------------------------------------
 
-- Order Status Wise Count
 
SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM amazon_orders
GROUP BY order_status;
 
------------------------------------------------------
 
-- City Wise Total Revenue
 
SELECT
    city,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY city
ORDER BY Total_Revenue DESC;
 
------------------------------------------------------
 
-- State Wise Total Orders
 
SELECT
    state,
    COUNT(*) AS Total_Orders
FROM amazon_orders
GROUP BY state
ORDER BY Total_Orders DESC;
 
------------------------------------------------------
 
-- Seller Wise Total Revenue
 
SELECT
    seller_id,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY seller_id
ORDER BY Total_Revenue DESC;
 
------------------------------------------------------
 
-- Year Wise Revenue Trend
 
SELECT
    YEAR(order_date) AS Year,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY YEAR(order_date)
ORDER BY Year;
 
------------------------------------------------------
 
-- Month Wise Order Count
 
SELECT
    MONTH(order_date) AS Month,
    COUNT(*) AS Total_Orders
FROM amazon_orders
GROUP BY MONTH(order_date)
ORDER BY Month;

-----------------------------------------------------

-- Which category generates the highest revenue?
 
SELECT
    category,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY category
ORDER BY Total_Revenue DESC
LIMIT 1;
 
------------------------------------------------------
 
-- Top 10 Best Selling Products by Quantity
 
SELECT
    product_name,
    category,
    SUM(quantity) AS Total_Quantity_Sold
FROM amazon_orders
GROUP BY product_name, category
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;
 
------------------------------------------------------
 
-- Top 10 Most Expensive Orders
 
SELECT
    order_id,
    customer_name,
    product_name,
    total_amount
FROM amazon_orders
ORDER BY total_amount DESC
LIMIT 10;
 
------------------------------------------------------
 
-- Which Payment Method is Most Popular?
 
SELECT
    payment_method,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY payment_method
ORDER BY Total_Orders DESC;
 
------------------------------------------------------
 
-- Which City Has the Highest Number of Orders?
 
SELECT
    city,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(total_amount), 2) AS Total_Revenue
FROM amazon_orders
GROUP BY city
ORDER BY Total_Orders DESC
LIMIT 10;
 
------------------------------------------------------
 
-- Which Brand Offers the Highest Average Discount?
 
SELECT
    brand,
    ROUND(AVG(discount) * 100, 2) AS Avg_Discount_Percent
FROM amazon_orders
GROUP BY brand
ORDER BY Avg_Discount_Percent DESC;
 
------------------------------------------------------
 
-- Cancellation Rate by Category
 
SELECT
    category,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Orders,
    ROUND(SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)
    AS Cancellation_Rate_Percent
FROM amazon_orders
GROUP BY category
ORDER BY Cancellation_Rate_Percent DESC;

-------------------------------------------------------


-- Rank Customers by Total Spending
 
SELECT
    customer_name,
    ROUND(SUM(total_amount), 2) AS Total_Spent,
    RANK() OVER (ORDER BY SUM(total_amount) DESC) AS Spending_Rank
FROM amazon_orders
GROUP BY customer_name;
 
------------------------------------------------------
 
-- Running Total Revenue by Order Date
 
SELECT
    order_date,
    ROUND(SUM(total_amount), 2) AS Daily_Revenue,
    ROUND(SUM(SUM(total_amount)) OVER (ORDER BY order_date), 2) AS Running_Total
FROM amazon_orders
GROUP BY order_date
ORDER BY order_date;
 
------------------------------------------------------
 
-- Rank Products Within Each Category by Revenue
 
SELECT
    category,
    product_name,
    ROUND(SUM(total_amount), 2) AS Total_Revenue,
    RANK() OVER (PARTITION BY category ORDER BY SUM(total_amount) DESC) AS Revenue_Rank
FROM amazon_orders
GROUP BY category, product_name;
 
------------------------------------------------------
 
 
-- Top 5 Customers Per Category Using CTE
 
WITH Customer_Category_Spend AS (
    SELECT
        category,
        customer_name,
        ROUND(SUM(total_amount), 2) AS Total_Spent,
        RANK() OVER (PARTITION BY category ORDER BY SUM(total_amount) DESC) AS rnk
    FROM amazon_orders
    GROUP BY category, customer_name
)
SELECT *
FROM Customer_Category_Spend
WHERE rnk <= 5;
 
------------------------------------------------------
 
-- Customers Who Spent Above Average Using CTE
 
WITH Avg_Spend AS (
    SELECT ROUND(AVG(total_amount), 2) AS Avg_Order_Value
    FROM amazon_orders
),
Customer_Spend AS (
    SELECT
        customer_name,
        ROUND(SUM(total_amount), 2) AS Total_Spent
    FROM amazon_orders
    GROUP BY customer_name
)
SELECT
    cs.customer_name,
    cs.Total_Spent,
    av.Avg_Order_Value
FROM Customer_Spend cs
CROSS JOIN Avg_Spend av
WHERE cs.Total_Spent > av.Avg_Order_Value
ORDER BY cs.Total_Spent DESC;
 
------------------------------------------------------
 
-- Products with Revenue Higher Than Category Average
 
SELECT
    product_name,
    category,
    ROUND(SUM(total_amount), 2) AS Product_Revenue
FROM amazon_orders
GROUP BY product_name, category
HAVING SUM(total_amount) > (
    SELECT AVG(category_revenue)
    FROM (
        SELECT SUM(total_amount) AS category_revenue
        FROM amazon_orders
        GROUP BY category
    ) t
)
ORDER BY Product_Revenue DESC;
 
------------------------------------------------------
 
-- Orders Where Total Amount is Above Overall Average
 
SELECT
    order_id,
    customer_name,
    product_name,
    total_amount
FROM amazon_orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM amazon_orders
)
ORDER BY total_amount DESC;
 
------------------------------------------------------
 
-- Customer Lifetime Value (CLV) — Total Spend Per Customer
 
SELECT
    customer_id,
    customer_name,
    COUNT(order_id)           AS Total_Orders,
    ROUND(SUM(total_amount), 2) AS Lifetime_Value,
    ROUND(AVG(total_amount), 2) AS Avg_Order_Value
FROM amazon_orders
GROUP BY customer_id, customer_name
ORDER BY Lifetime_Value DESC;
 
------------------------------------------------------
 
-- Repeat Customers (Ordered More Than Once)
 
SELECT
    customer_id,
    customer_name,
    COUNT(order_id) AS Order_Count
FROM amazon_orders
GROUP BY customer_id, customer_name
HAVING COUNT(order_id) > 1
ORDER BY Order_Count DESC;
 
------------------------------------------------------
 
-- Revenue Contribution % by Category
 
SELECT
    category,
    ROUND(SUM(total_amount), 2) AS Category_Revenue,
    ROUND(SUM(total_amount) * 100.0 / SUM(SUM(total_amount)) OVER (), 2)
    AS Revenue_Contribution_Percent
FROM amazon_orders
GROUP BY category
ORDER BY Category_Revenue DESC;
 
------------------------------------------------------
 
-- Seller Performance Analysis
 
SELECT
    seller_id,
    COUNT(order_id)                AS Total_Orders,
    ROUND(SUM(total_amount), 2)    AS Total_Revenue,
    ROUND(AVG(total_amount), 2)    AS Avg_Order_Value,
    SUM(CASE WHEN order_status = 'Delivered'  THEN 1 ELSE 0 END) AS Delivered,
    SUM(CASE WHEN order_status = 'Cancelled'  THEN 1 ELSE 0 END) AS Cancelled,
    SUM(CASE WHEN order_status = 'Returned'   THEN 1 ELSE 0 END) AS Returned
FROM amazon_orders
GROUP BY seller_id
ORDER BY Total_Revenue DESC;
 
------------------------------------------------------
 
-- Quarterly Revenue Breakdown
 
SELECT
    YEAR(order_date)    AS Year,
    QUARTER(order_date) AS Quarter,
    ROUND(SUM(total_amount), 2) AS Quarterly_Revenue
FROM amazon_orders
GROUP BY YEAR(order_date), QUARTER(order_date)
ORDER BY Year, Quarter;
 
------------------------------------------------------
 
-- Average Shipping Cost by Category
 
SELECT
    category,
    ROUND(AVG(shipping_cost), 2) AS Avg_Shipping_Cost,
    ROUND(SUM(shipping_cost), 2) AS Total_Shipping_Cost
FROM amazon_orders
GROUP BY category
ORDER BY Total_Shipping_Cost DESC;
 
------------------------------------------------------
 
-- Payment Method Revenue Share
 
SELECT
    payment_method,
    COUNT(*)                     AS Total_Orders,
    ROUND(SUM(total_amount), 2)  AS Total_Revenue,
    ROUND(SUM(total_amount) * 100.0 / SUM(SUM(total_amount)) OVER (), 2)
    AS Revenue_Share_Percent
FROM amazon_orders
GROUP BY payment_method
ORDER BY Total_Revenue DESC;

