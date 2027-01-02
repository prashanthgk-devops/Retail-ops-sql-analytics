-- 1. Each State and its total Sales (total Sales > 50000, highest to lowest)
SELECT 
    State, 
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY State
HAVING SUM(Sales) > 50000
ORDER BY total_sales DESC;

-- 2. Each Category and its total Profit (total Profit > 50000)
SELECT 
    Category, 
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category
HAVING SUM(Profit) > 50000;

-- 3. Each Sub-Category and its total Profit (losing money: SUM(Profit) < 0)
SELECT 
    `Sub-Category`, 
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY `Sub-Category`
HAVING SUM(Profit) < 0;

-- 4. Each City and its order count (more than 100 orders, highest to lowest)
SELECT 
    City, 
    COUNT(*) AS order_count
FROM superstore
GROUP BY City
HAVING COUNT(*) > 100
ORDER BY order_count DESC;

-- 5. Each Region, max Sales, and min Sales where Category <> 'Furniture' (max Sales > 5000)
SELECT 
    Region, 
    MAX(Sales) AS max_sales, 
    MIN(Sales) AS min_sales
FROM superstore
WHERE Category <> 'Furniture'
GROUP BY Region
HAVING MAX(Sales) > 5000;

-- 6. Each Sub-Category, total Sales, and order count where Region <> 'South' and Discount > 0 (total Sales > 20000)
SELECT 
    `Sub-Category`, 
    SUM(Sales) AS total_sales, 
    COUNT(*) AS order_count
FROM superstore
WHERE Region <> 'South' AND Discount > 0
GROUP BY `Sub-Category`
HAVING SUM(Sales) > 20000;

-- 7. Each State, avg Sales, and order count where State does NOT end with 'a' and Region IN ('West', 'East') (avg Sales > 250)
SELECT 
    State, 
    AVG(Sales) AS avg_sales, 
    COUNT(*) AS order_count
FROM superstore
WHERE State NOT LIKE '%a' AND Region IN ('West', 'East')
GROUP BY State
HAVING AVG(Sales) > 250;

-- 8. Each Segment, max Profit, min Profit, and avg Profit where City contains 'a' and Discount = 0 (avg Profit > 50)
SELECT 
    Segment, 
    MAX(Profit) AS max_profit, 
    MIN(Profit) AS min_profit, 
    AVG(Profit) AS avg_profit
FROM superstore
WHERE City LIKE '%a%' AND Discount = 0
GROUP BY Segment
HAVING AVG(Profit) > 50;

-- 9. Each State, total Sales, and order count where Category IN ('Technology', 'Furniture') and Sales > 200 (> 20 orders)
SELECT 
    State, 
    SUM(Sales) AS total_sales, 
    COUNT(*) AS order_count
FROM superstore
WHERE Category IN ('Technology', 'Furniture') AND Sales > 200
GROUP BY State
HAVING COUNT(*) > 20;

-- 10. Each Ship Mode, avg Sales, and max Sales where Region NOT IN ('Central') and Profit > 0 (max Sales > 5000)
SELECT 
    `Ship Mode`, 
    AVG(Sales) AS avg_sales, 
    MAX(Sales) AS max_sales
FROM superstore
WHERE Region NOT IN ('Central') AND Profit > 0
GROUP BY `Ship Mode`
HAVING MAX(Sales) > 5000;

-- 11. Each Sub-Category, total Quantity, and min Sales where Sales BETWEEN 100 AND 1000 and Sub-Category starts with 'C' (total Quantity > 50)
SELECT 
    `Sub-Category`, 
    SUM(Quantity) AS total_quantity, 
    MIN(Sales) AS min_sales
FROM superstore
WHERE Sales BETWEEN 100 AND 1000 AND `Sub-Category` LIKE 'C%'
GROUP BY `Sub-Category`
HAVING SUM(Quantity) > 50;

-- 12. Each State, order count, and avg Profit where State does NOT start with 'N' and Discount = 0 (> 30 orders)
SELECT 
    State, 
    COUNT(*) AS order_count, 
    AVG(Profit) AS avg_profit
FROM superstore
WHERE State NOT LIKE 'N%' AND Discount = 0
GROUP BY State
HAVING COUNT(*) > 30;

-- 13. Each City, total Sales, and total Profit where Region = 'West' (total Profit > 2000, sorted by total Profit desc)
SELECT 
    City, 
    SUM(Sales) AS total_sales, 
    SUM(Profit) AS total_profit
FROM superstore
WHERE Region = 'West'
GROUP BY City
HAVING SUM(Profit) > 2000
ORDER BY total_profit DESC;

-- 14. Each Sub-Category and average Discount (avg Discount > 0.2, highest to lowest)
SELECT 
    `Sub-Category`, 
    AVG(Discount) AS avg_discount
FROM superstore
GROUP BY `Sub-Category`
HAVING AVG(Discount) > 0.2
ORDER BY avg_discount DESC;

-- 15. Top 5 State values by total Sales (highest first)
SELECT 
    State, 
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY State
ORDER BY total_sales DESC
LIMIT 5;

-- 16. Top 5 City values by total Profit (highest first)
SELECT 
    City, 
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY City
ORDER BY total_profit DESC
LIMIT 5;

-- 17. Bottom 5 State values by total Profit (lowest / biggest losses first)
SELECT 
    State, 
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY State
ORDER BY total_profit ASC
LIMIT 5;

-- 18. Top 3 Sub-Category values by total Quantity sold
SELECT 
    `Sub-Category`, 
    SUM(Quantity) AS total_quantity
FROM superstore
GROUP BY `Sub-Category`
ORDER BY total_quantity DESC
LIMIT 3;

-- 19. Top 10 individual orders by Sales
SELECT 
    City, 
    State, 
    `Sub-Category`, 
    Sales, 
    Profit
FROM superstore
ORDER BY Sales DESC
LIMIT 10;

-- 20. Each Region and Category pair with total Sales and total Profit (total Sales > 100000)
SELECT 
    Region, 
    Category, 
    SUM(Sales) AS total_sales, 
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region, Category
HAVING SUM(Sales) > 100000
ORDER BY Region ASC, total_sales DESC;
