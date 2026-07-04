-- Query 1: Overall KPIs
SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2) AS profit_margin_pct
FROM superstoredb.superstore_clean;

-- Query 2: Sales by Category
SELECT
    category,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit)/SUM(sales)*100, 2) AS profit_margin_pct
FROM superstoredb.superstore_clean
GROUP BY category
ORDER BY total_sales DESC;

-- Query 3: Sales by Region
SELECT
    region,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstoredb.superstore_clean
GROUP BY region
ORDER BY total_sales DESC;

-- Query 4: Top 10 Products
SELECT
    "product name",
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_orders
FROM superstoredb.superstore_clean
GROUP BY "product name"
ORDER BY total_sales DESC
LIMIT 10;

-- Query 5: Monthly Sales Trend
SELECT
    order_month,
    ROUND(SUM(sales), 2) AS monthly_sales,
    ROUND(SUM(profit), 2) AS monthly_profit,
    COUNT(*) AS total_orders
FROM superstoredb.superstore_clean
GROUP BY order_month
ORDER BY order_month;

-- Query 6: Top 10 States
SELECT
    state,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_orders
FROM superstoredb.superstore_clean
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- Query 7: Sales by Segment
SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_orders
FROM superstoredb.superstore_clean
GROUP BY segment
ORDER BY total_sales DESC;

-- Query 8: Loss Making Products
SELECT
    "product name",
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_orders
FROM superstoredb.superstore_clean
GROUP BY "product name"
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;