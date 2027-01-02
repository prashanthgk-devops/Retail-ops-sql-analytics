-- 1. Maximum, minimum, average, total Sales, and total number of orders
SELECT 
    MAX(Sales) AS max_sales,
    MIN(Sales) AS min_sales,
    AVG(Sales) AS avg_sales,
    SUM(Sales) AS total_sales,
    COUNT(*) AS total_orders
FROM superstore;

-- 2. Total number of orders in the 'West' region
SELECT COUNT(*) AS west_orders
FROM superstore
WHERE Region = 'West';

-- 3. Total Sales for the 'Technology' category
SELECT SUM(Sales) AS technology_sales
FROM superstore
WHERE Category = 'Technology';

-- 4. Total number of orders where City starts with 'S'
SELECT COUNT(*) AS city_starts_with_s
FROM superstore
WHERE City LIKE 'S%';

-- 5. Average Profit across all orders
SELECT AVG(Profit) AS avg_profit
FROM superstore;

-- 6. Total number of orders in 'Furniture' or 'Office Supplies'
SELECT COUNT(*) AS furniture_or_office_orders
FROM superstore
WHERE Category IN ('Furniture', 'Office Supplies');

-- 7. Total Quantity sold in 'California'
SELECT SUM(Quantity) AS california_quantity
FROM superstore
WHERE State = 'California';

-- 8. Number of orders where Discount > 0 in the 'East' region
SELECT COUNT(*) AS discounted_east_orders
FROM superstore
WHERE Discount > 0 AND Region = 'East';

-- 9. Average Sales, total Sales, order count, and maximum Sales for 'Corporate'
SELECT 
    AVG(Sales) AS avg_sales,
    SUM(Sales) AS total_sales,
    COUNT(*) AS order_count,
    MAX(Sales) AS max_sales
FROM superstore
WHERE Segment = 'Corporate';

-- 10. Minimum Profit (biggest single loss) in the 'Furniture' category
SELECT MIN(Profit) AS biggest_furniture_loss
FROM superstore
WHERE Category = 'Furniture';

-- 11. Number of orders in each Region
SELECT Region, COUNT(*) AS order_count
FROM superstore
GROUP BY Region;

-- 12. Total Sales in each Category
SELECT Category, SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category;

-- 13. Average Profit in each Segment
SELECT Segment, AVG(Profit) AS avg_profit
FROM superstore
GROUP BY Segment;

-- 14. Total Quantity sold in each Ship Mode
SELECT `Ship Mode`, SUM(Quantity) AS total_quantity
FROM superstore
GROUP BY `Ship Mode`;

-- 15. Maximum and minimum Sales in each Region
SELECT 
    Region, 
    MAX(Sales) AS max_sales, 
    MIN(Sales) AS min_sales
FROM superstore
GROUP BY Region;

-- 16. Number of orders in each Region, excluding 'Central'
SELECT Region, COUNT(*) AS order_count
FROM superstore
WHERE Region <> 'Central'
GROUP BY Region;

-- 17. Total Profit in each Sub-Category
SELECT `Sub-Category`, SUM(Profit) AS total_profit
FROM superstore
GROUP BY `Sub-Category`;

-- 18. Number of orders and total Sales where Sales > 500 in each Region
SELECT 
    Region, 
    COUNT(*) AS order_count, 
    SUM(Sales) AS total_sales
FROM superstore
WHERE Sales > 500
GROUP BY Region;

-- 19. Total Profit and number of orders in each Category for 'Consumer'
SELECT 
    Category, 
    SUM(Profit) AS total_profit, 
    COUNT(*) AS order_count
FROM superstore
WHERE Segment = 'Consumer'
GROUP BY Category;

-- 20. Number of times each Discount rate appears
SELECT Discount, COUNT(*) AS discount_count
FROM superstore
GROUP BY Discount
ORDER BY Discount;
