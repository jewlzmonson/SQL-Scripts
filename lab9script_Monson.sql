-- BAIS 3000 Lab 9 – CUBE and ROLLUP
-- By Julia Monson
---------------------------------------------------

--9 Display structure of BOOKS and PUBLISHER
DESCRIBE books;
DESCRIBE publisher;

-- Step 10 Displaying records in BOOKS and PUBLISHER
SELECT *
FROM books;

SELECT *
FROM publisher;

-- Step 11 Practice Exercise using ROLLUP
SELECT name,
       category,
       COUNT(isbn),
       TO_CHAR(AVG(retail), '$999.99') "Avg Retail"
FROM publisher
JOIN books USING (pubid)
WHERE pubid IN (2, 3, 5)
GROUP BY ROLLUP(name, category)
ORDER BY name, category;

-- Step 12 Practice Exercise using CUBE
SELECT name,
       category,
       COUNT(isbn),
       TO_CHAR(AVG(retail), '$999.99') "Avg Retail"
FROM publisher
JOIN books USING (pubid)
WHERE pubid IN (2, 3, 5)
GROUP BY CUBE(name, category)
ORDER BY name, category;

-- Step 14 Display structure again
DESCRIBE books;
DESCRIBE publisher;


-- Step 15 Display records again
SELECT *
FROM books;

SELECT *
FROM publisher;


-- Step 16 Average profit using ROLLUP
SELECT name,
       category,
       COUNT(isbn),
       TO_CHAR(AVG(retail - cost), '$999.99') "Avg Profit"
FROM publisher
JOIN books USING (pubid)
WHERE pubid IN (2, 3, 4, 5)
GROUP BY ROLLUP(name, category)
ORDER BY name, category;

-- Step 17 Average profit taking quantity sold into account
SELECT name,
       category,
       COUNT(books.isbn),
       TO_CHAR(AVG((retail - cost) * quantity), '$999.99') "Avg Profit"
FROM publisher
JOIN books USING (pubid)
JOIN orderitems USING (isbn)
WHERE pubid IN (2, 3, 4, 5)
GROUP BY ROLLUP(name, category)
ORDER BY name, category;


-- Step 18 Average profit margin using CUBE
SELECT name,
       category,
       COUNT(isbn),
       ROUND(AVG((retail - cost) / retail), 2) "Avg Profit Margin"
FROM publisher
JOIN books USING (pubid)
WHERE pubid IN (2, 3, 4, 5)
GROUP BY CUBE(name, category)
ORDER BY name, category;