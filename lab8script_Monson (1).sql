-- BAIS 3000 Lab 8 – Group Functions
-- By Julia Monson

-- Number of books in the COOKING category
SELECT COUNT(*)
  FROM BOOKS
 WHERE CATEGORY = 'COOKING';

-- Number of books in each of the COOKING and COMPUTER categories
SELECT CATEGORY, COUNT(*)
  FROM BOOKS
 WHERE CATEGORY = 'COOKING'
    OR CATEGORY = 'COMPUTER'
 GROUP BY CATEGORY;

-- Number of books with a retail price greater than $30.00
SELECT COUNT(*)
  FROM BOOKS
 WHERE RETAIL > 30;

-- Most recent publication date
SELECT MAX(PUBDATE)
  FROM BOOKS;

-- Least recent publication date
SELECT MIN(PUBDATE)
  FROM BOOKS;
-- Least expensive retail price in the COMPUTER category
SELECT MIN(RETAIL) "Least retail price"
  FROM BOOKS
 WHERE CATEGORY = 'COMPUTER';

-- Least expensive retail price in the COMPUTER category formatted
SELECT TO_CHAR(MIN(RETAIL), '$999.99') "Least retail price"
  FROM BOOKS
 WHERE CATEGORY = 'COMPUTER';

-- Least expensive retail price for each category formatted
SELECT CATEGORY, TO_CHAR(MIN(RETAIL), '$999.99') "Least retail price"
  FROM BOOKS
 GROUP BY CATEGORY;

 --Average retail price in each category formatted
SELECT CATEGORY, TO_CHAR(AVG(RETAIL), '$999.99') "Average retail price"
  FROM BOOKS
 GROUP BY CATEGORY;

-- Average retail price in each category where the average is at least $18
SELECT CATEGORY, TO_CHAR(AVG(RETAIL), '$999.99') "Average retail price"
  FROM BOOKS
 GROUP BY CATEGORY
HAVING AVG(RETAIL) >= 18;



-- Lowest profit, highest profit, average profit, and standard deviation of profit for each category
SELECT CATEGORY,
       TO_CHAR(MIN(RETAIL - COST), '$999.99') "Lowest Profit",
       TO_CHAR(MAX(RETAIL - COST), '$999.99') "Highest Profit",
       TO_CHAR(AVG(RETAIL - COST), '$999.99') "Average Profit",
       TO_CHAR(STDDEV(RETAIL - COST), '$999.99') "Profit Standard Deviation"
  FROM BOOKS
 GROUP BY CATEGORY;
