-- 1. All orders where Postal Code is NULL
SELECT * FROM superstore WHERE `Postal Code` IS NULL;

-- 2. All orders where Discount is NOT NULL
SELECT * FROM superstore WHERE Discount IS NOT NULL;

-- 3. Distinct City names that start with 'S'
SELECT DISTINCT City FROM superstore WHERE City LIKE 'S%';

-- 4. Distinct City names that end with 's'
SELECT DISTINCT City FROM superstore WHERE City LIKE '%s';

-- 5. Distinct State names that start with 'C' and end with 'a'
SELECT DISTINCT State FROM superstore WHERE State LIKE 'C%a';

-- 6. Distinct City names that contain 'New' anywhere in the name
SELECT DISTINCT City FROM superstore WHERE City LIKE '%New%';

-- 7. Distinct Sub-Category names that start with 'B'
SELECT DISTINCT `Sub-Category` FROM superstore WHERE `Sub-Category` LIKE 'B%';

-- 8. Distinct Sub-Category names that end with 's'
SELECT DISTINCT `Sub-Category` FROM superstore WHERE `Sub-Category` LIKE '%s';

-- 9. Distinct State names that have exactly 4 letters
SELECT DISTINCT State FROM superstore WHERE State LIKE '____';

-- 10. Distinct State names that have exactly 5 letters
SELECT DISTINCT State FROM superstore WHERE State LIKE '_____';

-- 11. Distinct City names whose second letter is 'a'
SELECT DISTINCT City FROM superstore WHERE City LIKE '_a%';

-- 12. Distinct State names whose third letter is 'r'
SELECT DISTINCT State FROM superstore WHERE State LIKE '__r%';

-- 13. Distinct Sub-Category names whose last-but-one (second from end) letter is 'e'
SELECT DISTINCT `Sub-Category` FROM superstore WHERE `Sub-Category` LIKE '%e_';

-- 14. Distinct City names whose third letter from the end is 'o'
SELECT DISTINCT City FROM superstore WHERE City LIKE '%o__';

-- 15. Distinct Sub-Category names that have exactly 6 letters and start with 'C'
SELECT DISTINCT `Sub-Category` FROM superstore WHERE `Sub-Category` LIKE 'C_____';

-- 16. Distinct State names that start with 'M' and have at least 5 letters
SELECT DISTINCT State FROM superstore WHERE State LIKE 'M____%';

-- 17. Distinct City names that do NOT start with 'A'
SELECT DISTINCT City FROM superstore WHERE City NOT LIKE 'A%';

-- 18. Distinct Sub-Category names that do NOT contain 'a'
SELECT DISTINCT `Sub-Category` FROM superstore WHERE `Sub-Category` NOT LIKE '%a%';

-- 19. City, State, and Sales where City starts with 'L' AND Sales > 500
SELECT City, State, Sales FROM superstore WHERE City LIKE 'L%' AND Sales > 500;

-- 20. State, Sub-Category, and Profit where State ends with 'a' AND Profit < 0 AND Discount is NOT NULL
SELECT State, `Sub-Category`, Profit FROM superstore WHERE State LIKE '%a' AND Profit < 0 AND Discount IS NOT NULL;
