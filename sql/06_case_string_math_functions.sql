-- 1. Distinct City names in UPPERCASE and lowercase
SELECT DISTINCT 
    UPPER(City) AS city_upper, 
    LOWER(City) AS city_lower
FROM superstore;

-- 2. Distinct State names and their character length (longest first)
SELECT DISTINCT 
    State, 
    LENGTH(State) AS state_length
FROM superstore
ORDER BY state_length DESC;

-- 3. Distinct City names and their first 3 letters
SELECT DISTINCT 
    City, 
    SUBSTRING(City, 1, 3) AS city_code
FROM superstore;

-- 4. Single formatted location column combining City and State
SELECT DISTINCT 
    CONCAT(City, ', ', State) AS location
FROM superstore;

-- 5. Distinct Ship Mode values with 'Class' replaced by 'Tier'
SELECT DISTINCT 
    REPLACE(`Ship Mode`, 'Class', 'Tier') AS ship_tier
FROM superstore;

-- 6. Distinct City names containing 'New'
SELECT DISTINCT City
FROM superstore
WHERE INSTR(City, 'New') > 0;

-- 7. Trimmed City and length for distinct cities in 'West' region
SELECT DISTINCT 
    TRIM(City) AS clean_city, 
    LENGTH(TRIM(City)) AS city_length
FROM superstore
WHERE Region = 'West';

-- 8. Sub-Category, Sales, and Sales rounded to 2 and 0 decimal places
SELECT 
    `Sub-Category`, 
    Sales, 
    ROUND(Sales, 2) AS sales_2dec, 
    ROUND(Sales, 0) AS sales_0dec
FROM superstore;

-- 9. Sub-Category, Sales, CEIL, and FLOOR for first 10 rows
SELECT 
    `Sub-Category`, 
    Sales, 
    CEIL(Sales) AS sales_ceil, 
    FLOOR(Sales) AS sales_floor
FROM superstore
LIMIT 10;

-- 10. City, Profit, and absolute Profit for loss-making orders
SELECT 
    City, 
    Profit, 
    ABS(Profit) AS loss_amount
FROM superstore
WHERE Profit < 0;

-- 11. Orders where Quantity is an even number
SELECT *
FROM superstore
WHERE MOD(Quantity, 2) = 0
LIMIT 10;

-- 12. Region, rounded total sales, and rounded average profit
SELECT 
    Region, 
    ROUND(SUM(Sales), 2) AS total_sales, 
    ROUND(AVG(Profit), 2) AS avg_profit
FROM superstore
GROUP BY Region;

-- 13. Category, total Sales, total Profit, and profit margin %
SELECT 
    Category, 
    SUM(Sales) AS total_sales, 
    SUM(Profit) AS total_profit, 
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY Category;

-- 14. Sub-Category, Sales, Profit, GREATEST, and LEAST
SELECT 
    `Sub-Category`, 
    Sales, 
    Profit, 
    GREATEST(Sales, Profit) AS max_val, 
    LEAST(Sales, Profit) AS min_val
FROM superstore
LIMIT 10;

-- 15. City, Postal Code, and IFNULL fallback
SELECT 
    City, 
    `Postal Code`, 
    IFNULL(`Postal Code`, 'UNKNOWN') AS clean_postal
FROM superstore
LIMIT 10;

-- 16. Sub-Category, Sales, Profit, and safe profit margin %
SELECT 
    `Sub-Category`, 
    Sales, 
    Profit, 
    ROUND(Profit / NULLIF(Sales, 0) * 100, 2) AS safe_margin_pct
FROM superstore
LIMIT 10;

-- 17. Sub-Category, Profit, and CASE profit_status
SELECT 
    `Sub-Category`, 
    Profit,
    CASE 
        WHEN Profit > 0 THEN 'Profit'
        WHEN Profit < 0 THEN 'Loss'
        ELSE 'Break-Even'
    END AS profit_status
FROM superstore
LIMIT 15;

-- 18. City, Discount, and CASE discount_band
SELECT 
    City, 
    Discount,
    CASE 
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.2 THEN 'Low'
        WHEN Discount <= 0.5 THEN 'Medium'
        ELSE 'High'
    END AS discount_band
FROM superstore
LIMIT 15;

-- 19. Region, total orders, and count of loss-making orders
SELECT 
    Region, 
    COUNT(*) AS total_orders, 
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS loss_orders
FROM superstore
GROUP BY Region;

-- 20. Category, total profitable sales, and total loss-making sales
SELECT 
    Category, 
    SUM(CASE WHEN Profit > 0 THEN Sales ELSE 0 END) AS profitable_sales, 
    SUM(CASE WHEN Profit < 0 THEN Sales ELSE 0 END) AS loss_sales
FROM superstore
GROUP BY Category;
