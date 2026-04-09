-- BAIS 3000 Lab 7 - Joining Multiple tables
-- By Julia Monson

--SELECT command to create an equality join using WHERE clause with join consition
SELECT title, contact, phone
  FROM books, publisher
 WHERE books.pubid = publisher.pubid;
 

--Write a different SELECT statment with equlity join using JOIN and USING keywords FROM clause
SELECT title, contact, phone
  FROM books
  JOIN publisher
 USING (pubid);
 

--SELECT command to create qquality join with join condition and search condition
SELECT firstname, lastname, o.order#
  FROM customers c, orders o
 WHERE c.customer# = o.customer#
   AND o.shipdate IS NULL
 ORDER BY o.orderdate;

--Inner join across more than two tables
SELECT title, o.order#, state
  FROM customers c, orders o, orderitems oi, books b
 WHERE c.customer# = o.customer#
   AND o.order# = oi.order#
   AND oi.isbn = b.isbn;
   

-- Outer join with the outer join (+) operator, NOT the books that were ordered are displayed
SELECT title, o.order#, state
  FROM customers c, orders o, orderitems oi, books b
 WHERE c.customer# (+) = o.customer#
   AND o.order# (+) = oi.order#
   AND oi.isbn (+) = b.isbn;
