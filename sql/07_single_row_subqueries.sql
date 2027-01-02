-- 1. Orders whose Sales is greater than the overall average Sales
SELECT *
FROM superstore
WHERE Sales > (SELECT AVG(Sales) FROM superstore);

-- 2. City, State, Sub-Category, and Sales of the order(s) with the maximum Sales
SELECT City, State, `Sub-Category`, Sales
FROM superstore
WHERE Sales = (SELECT MAX(Sales) FROM superstore);

-- 3. City, State, Sub-Category, and Profit of the order(s) with the minimum Profit
SELECT City, State, `Sub-Category`, Profit
FROM superstore
WHERE Profit = (SELECT MIN(Profit) FROM superstore);

-- 4. Orders whose Profit is greater than the average Profit of 'Technology'
SELECT *
FROM superstore
WHERE Profit > (SELECT AVG(Profit) FROM superstore WHERE Category = 'Technology');

-- 5. City, Sub-Category, and Sales of orders whose Sales is less than the average Sales of 'West'
SELECT City, `Sub-Category`, Sales
FROM superstore
WHERE Sales < (SELECT AVG(Sales) FROM superstore WHERE Region = 'West');

-- 6. Orders in 'Furniture' whose Sales is higher than the maximum Sales of 'Office Supplies'
SELECT *
FROM superstore
WHERE Category = 'Furniture'
  AND Sales > (SELECT MAX(Sales) FROM superstore WHERE Category = 'Office Supplies');

-- 7. State, Sub-Category, and Quantity of orders where Quantity equals the maximum Quantity
SELECT State, `Sub-Category`, Quantity
FROM superstore
WHERE Quantity = (SELECT MAX(Quantity) FROM superstore);

-- 8. City, Category, and Discount of orders whose Discount is greater than the overall average Discount
SELECT City, Category, Discount
FROM superstore
WHERE Discount > (SELECT AVG(Discount) FROM superstore);

-- 9. Orders whose Sales is greater than avg Sales of 'California' and less than max Sales of 'Texas'
SELECT *
FROM superstore
WHERE Sales > (SELECT AVG(Sales) FROM superstore WHERE State = 'California')
  AND Sales < (SELECT MAX(Sales) FROM superstore WHERE State = 'Texas');

-- 10. City, State, and Profit of 'Consumer' orders whose Profit > avg Profit of 'Corporate'
SELECT City, State, Profit
FROM superstore
WHERE Segment = 'Consumer'
  AND Profit > (SELECT AVG(Profit) FROM superstore WHERE Segment = 'Corporate');

-- 11. Second highest Sales value in the superstore table
SELECT MAX(Sales) AS second_highest_sales
FROM superstore
WHERE Sales < (SELECT MAX(Sales) FROM superstore);

-- 12. Second highest Profit value in the superstore table
SELECT MAX(Profit) AS second_highest_profit
FROM superstore
WHERE Profit < (SELECT MAX(Profit) FROM superstore);

-- 13. Orders in 'East' whose Profit is less than the average Profit of 'South'
SELECT *
FROM superstore
WHERE Region = 'East'
  AND Profit < (SELECT AVG(Profit) FROM superstore WHERE Region = 'South');

-- 14. Distinct State values with at least one order where Sales > avg Sales of 'New York'
SELECT DISTINCT State
FROM superstore
WHERE Sales > (SELECT AVG(Sales) FROM superstore WHERE State = 'New York');

-- 15. Distinct Sub-Category values with at least one order where Profit > max Profit of 'Chairs'
SELECT DISTINCT `Sub-Category`
FROM superstore
WHERE Profit > (SELECT MAX(Profit) FROM superstore WHERE `Sub-Category` = 'Chairs');

-- 16. City, State, and Sales of orders in the same Region as 'Los Angeles' with Sales > 1000
SELECT City, State, Sales
FROM superstore
WHERE Region IN (SELECT DISTINCT Region FROM superstore WHERE City = 'Los Angeles')
  AND Sales > 1000;

-- 17. Orders in the same Category as 'Phones' whose Profit > 500
SELECT *
FROM superstore
WHERE Category IN (SELECT DISTINCT Category FROM superstore WHERE `Sub-Category` = 'Phones')
  AND Profit > 500;

-- 18. State and total Sales for states whose total Sales > total Sales of 'Texas'
SELECT State, SUM(Sales) AS total_sales
FROM superstore
GROUP BY State
HAVING SUM(Sales) > (SELECT SUM(Sales) FROM superstore WHERE State = 'Texas');

-- 19. Sub-Category and total Profit for sub-categories whose total Profit > total Profit of 'Chairs'
SELECT `Sub-Category`, SUM(Profit) AS total_profit
FROM superstore
GROUP BY `Sub-Category`
HAVING SUM(Profit) > (SELECT SUM(Profit) FROM superstore WHERE `Sub-Category` = 'Chairs');

-- 20. Region and avg Sales for regions whose avg Sales > overall average Sales
SELECT Region, AVG(Sales) AS avg_sales
FROM superstore
GROUP BY Region
HAVING AVG(Sales) > (SELECT AVG(Sales) FROM superstore);
