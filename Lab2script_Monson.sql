--BAIS 3000 Lab 2- SELECT Statments
--By Julia Monson

--SELECT commands to suppress duplicate states
SELECT DISTINCT state
    FROM customers
	
SELECT DISTINCT region
    FROM customers;
	
	--SELECT command using concatenation
	SELECT firstname || ' ' || lastname AS "Customer Name"
    FROM customers;
	
SELECT firstname || ' ' || lastname AS "Cusomer Name",
   city,
   state
FROM customers

--SELECT command with arithmetic calculations
SELECT title, pubdate, (retail-cost) AS profit
FROM books

SELECT title, retail, discount, (retail-discount) AS Price
FROM books