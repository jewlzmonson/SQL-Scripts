-- BAIS 3000 Lab 3 - SELECT Statments
-- By Julia Monson

--Creating the representatives table
CREATE TABLE representatives (
    repid CHAR(5) CONSTRAINT representatives_pk PRIMARY KEY,
    repfirst VARCHAR2(12),
    replast VARCHAR2(12),
    repedate DATE DEFAULT SYSDATE,
    repsal NUMBER(8,2),
    repbonus NUMBER(7,2) DEFAULT 0,
    repearn GENERATED ALWAYS AS (repsal + repbonus) VIRTUAL,
    region CHAR(2)
);

--Verifying default values and virtual colums
SELECT column_name, data_type, data_default
FROM user_tab_columns
WHERE table_name= 'REPRESENTATIVES';

--Creating a table with invisible columns 
CREATE TABLE invisiblecolumn (
    tableCol1 CHAR(3),
    tableCol2 VARCHAR2(12) INVISIBLE,
    tableCol3 VARCHAR2(12),
    tableCol4 NUMBER(5) INVISIBLE
);

--Displaying oinvisible columns 
DESCRIBE invisiblecolumn

--Creating a table through a subquery

CREATE TABLE sales
    AS (SELECT order#, customer#, shipcity, shipstate
        FROM orders);
		
		
		
		
		
		
		









--IGNORE (personal use)
START C:\Users\jlmonson2\Downloads\JLDB_Drop3.sql;

START C:\Users\jlmonson2\Downloads\JLDB_Build.sql;

CREATE TABLE representatives (
    repid CHAR(5) CONSTRAINT representatives_pk PRIMARY KEY,
    repfirst VARCHAR2(12),
    replast VARCHAR2(12),
    repedate DATE DEFAULT SYSDATE,
    repsal NUMBER(8,2),
    repbonus NUMBER(7,2) DEFAULT 0,
    repearn GENERATED ALWAYS AS (repsal + repbonus) VIRTUAL,
    region CHAR(2)
);

DESCRIBE representatives


SELECT column_name, data_type, data_default
FROM user_tab_columns
WHERE table_name= 'REPRESENTATIVES';

CREATE TABLE invisiblecolumn (
    tableCol1 CHAR(3),
    tableCol2 VARCHAR2(12) INVISIBLE,
    tableCol3 VARCHAR2(12),
    tableCol4 NUMBER(5) INVISIBLE
);

DESCRIBE invisiblecolumn

CREATE TABLE sales
    AS (SELECT order#, customer#, shipcity, shipstate
        FROM orders);
DESCRIBE sales

