-- =========================================================
-- BUSINESS OVERVIEW
-- =========================================================

-- Total Revenue
SELECT ROUND(SUM(sales),2) AS total_revenue
FROM retail_sales;

-- Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales;

-- Total Customers
SELECT COUNT(DISTINCT customer_name) AS total_customers
FROM retail_sales;

-- Profit Margin
SELECT ROUND((SUM(profit) / SUM(sales)) * 100,2) AS profit_margin
FROM retail_sales;

-- Total Profit
SELECT ROUND(SUM(profit),2) AS total_profit
FROM retail_sales;

-- Average Shipping Cost
SELECT ROUND(AVG(shipping_cost),2) AS avg_shipping_cost
FROM retail_sales;



-- =========================================================
-- REVENUE BY REGION
-- =========================================================

SELECT 
    region,
    ROUND(SUM(sales),2) AS total_revenue
FROM retail_sales
GROUP BY region
ORDER BY total_revenue DESC;



-- =========================================================
-- TOP 10 PRODUCTS BY REVENUE
-- =========================================================

SELECT 
    product_name,
    ROUND(SUM(sales),2) AS revenue
FROM retail_sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;



-- =========================================================
-- MONTHLY REVENUE TREND
-- =========================================================

SELECT 
    MONTH(order_date) AS month,
    ROUND(SUM(sales),2) AS revenue
FROM retail_sales
GROUP BY MONTH(order_date)
ORDER BY month;



-- =========================================================
-- IMPACT OF DISCOUNTS ON PROFITABILITY
-- =========================================================

SELECT 
    CASE 
        WHEN discount <= 0.2 THEN 'Low Discount'
        ELSE 'High Discount'
    END AS discount_category,
    
    ROUND(SUM(profit),2) AS total_profit
FROM retail_sales
GROUP BY discount_category;



-- =========================================================
-- MOST VALUABLE CUSTOMERS
-- =========================================================

SELECT 
    customer_name,
    ROUND(SUM(sales),2) AS total_revenue
FROM retail_sales
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 10;



-- =========================================================
-- REGIONAL SHIPPING COST ANALYSIS
-- =========================================================

SELECT 
    region,
    ROUND(AVG(shipping_cost),2) AS avg_shipping_cost
FROM retail_sales
GROUP BY region
ORDER BY avg_shipping_cost DESC;



-- =========================================================
-- CATEGORY WISE UNITS SOLD
-- =========================================================

SELECT 
    category,
    SUM(quantity) AS total_units_sold
FROM retail_sales
GROUP BY category
ORDER BY total_units_sold DESC
LIMIT 10;



-- =========================================================
-- MOST PROFITABLE CATEGORY
-- =========================================================

SELECT 
    category,
    
    ROUND((SUM(profit) / SUM(sales)) * 100,2) 
    AS avg_profit_margin
    
FROM retail_sales
GROUP BY category
ORDER BY avg_profit_margin DESC
LIMIT 5;