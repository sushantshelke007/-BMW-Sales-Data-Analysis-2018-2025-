--  BMW Sales Data Analysis (2018–2025)

-- 1. Total Number of Records
SELECT COUNT(*) AS total_records
FROM bmw_sales;


-- 2. Unique Regions
SELECT DISTINCT region
FROM bmw_sales;


-- 3. Unique Models
SELECT DISTINCT model
FROM bmw_sales;


-- 4. Region-wise Total Sales
SELECT 
    region,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY region
ORDER BY total_sales DESC;


-- 5. Model-wise Total Sales
SELECT 
    model,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY model
ORDER BY total_sales DESC;


-- 6. Region + Model-wise Total Sales
SELECT 
    region,
    model,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY region, model
ORDER BY total_sales DESC;


-- 7. Region-wise Total Revenue
SELECT 
    region,
    SUM(revenue_eur) AS total_revenue
FROM bmw_sales
GROUP BY region
ORDER BY total_revenue DESC;


-- 8. Model-wise Total Revenue
SELECT 
    model,
    SUM(revenue_eur) AS total_revenue
FROM bmw_sales
GROUP BY model
ORDER BY total_revenue DESC;


-- 9. Region + Model-wise Total Revenue
SELECT 
    region,
    model,
    SUM(revenue_eur) AS total_revenue
FROM bmw_sales
GROUP BY region, model
ORDER BY total_revenue DESC;


-- 10. Year-wise Total Sales
SELECT 
    year,
    SUM(units_sold) AS yearly_sales
FROM bmw_sales
GROUP BY year
ORDER BY year;


-- 11. Year-wise Total Revenue
SELECT 
    year,
    SUM(revenue_eur) AS yearly_revenue
FROM bmw_sales
GROUP BY year
ORDER BY year;


-- 12. Month-wise Sales Trend
SELECT 
    month,
    CASE
        WHEN month = 1 THEN 'January'
        WHEN month = 2 THEN 'February'
        WHEN month = 3 THEN 'March'
        WHEN month = 4 THEN 'April'
        WHEN month = 5 THEN 'May'
        WHEN month = 6 THEN 'June'
        WHEN month = 7 THEN 'July'
        WHEN month = 8 THEN 'August'
        WHEN month = 9 THEN 'September'
        WHEN month = 10 THEN 'October'
        WHEN month = 11 THEN 'November'
        WHEN month = 12 THEN 'December'
    END AS month_name,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY month
ORDER BY month;


-- 13. Highest Sales Month (Month + Year)
SELECT 
    month,
    year,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY month, year
ORDER BY total_sales DESC
LIMIT 1;


-- 14. Highest Sales Year
SELECT 
    year,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY year
ORDER BY total_sales DESC
LIMIT 1;


-- 15. Highest Selling Model
SELECT 
    model,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY model
ORDER BY total_sales DESC
LIMIT 1;


-- 16. Highest Sales Region (with Year)
SELECT 
    region,
    year,
    SUM(units_sold) AS total_sales
FROM bmw_sales
GROUP BY region, year
ORDER BY total_sales DESC
LIMIT 1;


-- 17. GDP Impact on Sales
SELECT 
    CASE
        WHEN gdp_growth >= 3 THEN 'High GDP'
        ELSE 'Low GDP'
    END AS gdp_category,
    AVG(units_sold) AS avg_sales
FROM
    bmw_sales
GROUP BY gdp_category;