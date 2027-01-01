-- 1. Display City, State, and Sales of all orders
SELECT City, State, Sales
FROM superstore;

-- 2. Display distinct Region names
SELECT DISTINCT Region
FROM superstore;

-- 3. Display distinct Ship Mode values
SELECT DISTINCT `Ship Mode`
FROM superstore;

-- 4. Display Sub-Category, Sales, and 10% hiked Sales
SELECT `Sub-Category`, Sales, Sales * 1.10 AS HIKED_SALES
FROM superstore;

-- 5. Display Sub-Category, Sales, Profit, and Item Cost
SELECT `Sub-Category`, Sales, Profit, (Sales - Profit) AS ITEM_COST
FROM superstore;

