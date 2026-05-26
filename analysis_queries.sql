create database ecommerce;
use ecommerce;

CREATE TABLE sales (
    ship_mode VARCHAR(50),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code INT,
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales FLOAT,
    discount FLOAT,
    profit FLOAT
);

-- total sales.
SELECT ROUND(SUM(sales),2) AS total_sales
FROM sales;

-- total profit.
SELECT ROUND(SUM(profit), 2) AS total_profit
FROM sales;

-- all unique categories.
SELECT DISTINCT category
FROM sales;

-- total sales for each category.
SELECT category, ROUND(SUM(sales), 2) as total_Sales
FROM sales
GROUP BY category;

-- total profit for each region.
SELECT region, ROUND(SUM(profit), 2) as total_Sales
FROM sales
GROUP BY region;

-- top 5 states with highest sales.
SELECT state, ROUND(SUM(sales), 2) as total_Sales
FROM sales
GROUP BY state
ORDER BY total_Sales DESC LIMIT 5;

-- sub_category with the lowest profit.
SELECT sub_category, ROUND(SUM(profit), 2) as total_profit
FROM sales
GROUP BY sub_category
ORDER BY total_profit ASC LIMIT 1;

-- all regions where the profit is negative.
SELECT region, profit
FROM sales
WHERE profit < 0;

-- Calculate total sales for each category.
SELECT category, ROUND(SUM(sales), 2)
FROM sales
GROUP BY category;

-- categories with high sales but low profit.
SELECT category, ROUND(SUM(sales),2)AS total_Sales , ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY category
HAVING SUM(sales) > 50000 AND SUM(profit) < 3000;

-- the most profitable sub-category.
SELECT sub_category, ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY sub_category
ORDER BY total_profit DESC LIMIT 1;

-- average profit for each region.
SELECT region, ROUND(AVG(profit), 2) AS avg_profit
FROM sales
GROUP BY region;

-- category with the highest average discount.
SELECT category, ROUND(AVG(discount), 2) AS avg_discount
FROM SALES
GROUP BY category
ORDER BY avg_discount DESC LIMIT 1;

-- Compare sales and profit by category.
SELECT category,
ROUND(SUM(sales),2)AS total_Sales , ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY category
ORDER BY total_Sales DESC, total_profit DESC;

-- Find sub_categories whose sales are greater than average sales.
SELECT sub_category, ROUND(SUM(sales),2)AS total_Sales 
FROM sales
GROUP BY sub_category
HAVING SUM(sales) >
(
	SELECT AVG(sales) FROM sales
);

-- profit status column: Profit, Loss, Neutral based on profit values.
SELECT category, profit,
CASE
	WHEN profit > 0 THEN "Profit"
    WHEN Profit < 0 THEN "Loss"
    ELSE "Neutral"
END AS profit_status
FROM sales;

-- Rank categories based on total sales 
SELECT category, SUM(sales) AS sales_sum,
RANK() OVER(ORDER BY SUM(sales) DESC) AS rnk
FROM sales
GROUP BY category;

-- CTE to calculate category-Wise sales and display categories with sales above average sales.
WITH cat_sales AS (
	SELECT category, ROUND(SUM(sales), 2) AS total_sales
    FROM sales
    GROUP BY category
)
SELECT *
FROM cat_sales
WHERE total_sales >
(
	SELECT AVG(total_sales)
    FROM sales
);

-- the persantage contribution of each category to total sales.
SELECT category, 
ROUND(SUM(sales),2) AS total_sales,
ROUND((SUM(sales) / (SELECT SUM(sales) FROM sales)) * 100, 2) AS sales_per
FROM sales
GROUP BY category;

-- profit margin for each category.
SELECT category, ROUND(SUM(sales), 2) AS sales_sum, ROUND(SUM(profit), 2) AS profit_sum,
ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM sales
GROUP BY category;

-- cumulative sales for categories 
SELECT category,
ROUND(total_sales,2) AS total_sales,
ROUND(
    SUM(total_sales) OVER(ORDER BY total_sales),
2) AS cumulative_sales
FROM
(
    SELECT category,
    SUM(sales) AS total_sales
    FROM sales
    GROUP BY category
) AS category_summary;

-- Analyze whether higher discounts increase sales but reduce profit. 
SELECT category,
ROUND(AVG(discount), 2) AS avg_discount,
ROUND(SUM(sales), 2) AS total_sales,
ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY category
ORDER BY avg_discount DESC;
















