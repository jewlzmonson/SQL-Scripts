--BAIS 3000 Lab 6 Restricting Rows 
--By Julia Monson

--Use SELECT with WHERE clause
SELECT lastname,
	   firstname,
	   state
FROM customers
WHERE state = 'NJ';

SELECT customer#,
	   lastname,
	   firstname,
	   state
FROM customers
WHERE state = 'GA'
	OR state = 'NJ'
ORDER BY lastname;

SELECT customer#,
	   lastname,
	   firstname,
	   state
FROM customers
WHERE state IN ('GA', 'NJ')
ORDER BY lastname;

SELECT lastname,
	   firstname,
	   referred IS NOT NULL;

--WHERE clause with wildcards

SELECT isbn,
	   title
FROM books
WHERE title LIKE '_A_N%'
ORDER BY title DESC;

--Using WHERE clause with multiple logical operators

SELECT title,
	   pubdate
FROM books
WHERE category = 'COMPUTER'
	AND pubdate BETWEEN TO_DATE('01-JAN-2005', 'DD-MON-YYY')
				 AND to_DATE('31-DEC-2005', 'DD-MON-YYYY');
				 
--Using AND logical Operator
SELECT customers#,
		lastname,
		firstname,
		state
FROM customers
WHERE state IN ('NJ', 'GA', 'CA')
	AND email IS NULL;
	
--Alternate way of restricting row
SELECT customers#,
		lastname,
		firstname,
		state
FROM customers
WHERE (state = 'NJ' OR state = 'GA' OR state = 'CA')
	AND email IS NULL;
	
--Restricting row and sorting data
SELECT customers#,
		lastname,
		firstname,
		state
FROM customers
WHERE state IN ('NJ', 'GA', 'CA')
	AND email IS NOT NULL;
ORDER BY lastname;

--Using WHERE clause with wildcard characters
SELECT isbn,
       title
	   category
FROM books
WHERE (UPPER(title) LIKE '%MUSHROOMS%'
		OR UPPER(title) LIKE 'HOW TO%')
	AND category IN ('COOKING', 'SELF HELP')
ORDER BY title DESC;

--USING WHERE clause with calculation and sorting data
SELECT title,
	   pubdate,
	   (retail - cost0 AS profit
FROM books
WHERE (retail - cost) AS profit
ORDER BY profit Desc:

--RESTRICTING rows with multiple conditions

SELECT title,
	   pubdate,
	   pubid,
	   retail
FROM books
WHERE category IN ('COMPUTER', 'FAMILY LIFE')
	AND pubid IN (1, 2, 3)
	AND retail >= 45;


