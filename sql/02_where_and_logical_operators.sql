-- 1. Display all details of orders in West region with Sales > 1000
SELECT *
FROM superstore
WHERE Region = 'West'
  AND Sales > 1000;

-- 2. Display City, Category, and Profit for loss-making Furniture orders
SELECT City, Category, Profit
FROM superstore
WHERE Category = 'Furniture'
  AND Profit < 0;

-- 3. Display State, Sub-Category, and Sales for East or South regions
SELECT State, `Sub-Category`, Sales
FROM superstore
WHERE Region IN ('East', 'South');

-- 4. Display Sub-Category, Sales, and Discount where Sales between 500 and 1000
SELECT `Sub-Category`, Sales, Discount
FROM superstore
WHERE Sales BETWEEN 500 AND 1000;

-- 5. Display City, Segment, and Ship Mode excluding Central and South regions
SELECT City, Segment, `Ship Mode`
FROM superstore
WHERE Region NOT IN ('Central', 'South');
