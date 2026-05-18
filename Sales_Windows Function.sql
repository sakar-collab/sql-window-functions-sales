Create database Sales;
Use Sales;
CREATE TABLE sales (
id INT PRIMARY KEY,
salesperson VARCHAR(50), region VARCHAR(50), sales_amount DECIMAL(10, 2)
);
INSERT INTO sales (id, salesperson, region, sales_amount) VALUES (1, 'Alice', 'North', 5000),
(2, 'Bob', 'South', 7000),
(3, 'Charlie', 'East', 7000),
(4, 'Dave', 'West', 6000),
(5, 'Eve', 'North', 8000),
(6, 'Frank', 'South', 5000),
(7, 'Grace', 'East', 7000),
(8, 'Heidi', 'West', 6000),
(9, 'Ivan', 'North', 8000),
(10, 'Judy', 'South', 9000);
show tables;
select * from sales;
-- 1.	What is the difference between `RANK()`, `DENSE_RANK()`, and `ROW_NUMBER()` functions?
### Rank returns the ranking number to each rows where same values are given same rank and the next successive ranking number will be skipped.
### Dense rank works similar to rank, but the next successive number will not be skipped.
### Row number outputs the numbering to each rows, regardless of the same values or different values.

-- 2.	Write a query to assign row numbers to each row in the `sales` table.
Select *,
Row_number() OVER(ORDER BY Sales_amount DESC) AS RN
From Sales;
-- 3.	Write a query to rank salespeople based on their sales amounts in descending order.
Select Salesperson, region, sales_amount,
Rank() OVER(ORDER BY Sales_amount DESC) AS R
From Sales;

-- 4.	Write a query to dense rank salespeople based on their sales amounts in descending order.
SELECT*,
dense_rank()OVER(order by SALES_AMOUNT DESC) AS POPULARITY
FROM SALES;

 -- 5.	Write a query to find the salesperson(s) with the highest sales amount in each region.
SELECT * from
(Select*, Row_number()OVER(partition by REGION ORDER by SALES_AMOUNT DESC ) AS POPULARITY FROM SALES)as T
WHERE POPULARITY=1;

-- 6.	Write a query to rank salespeople based on their sales amounts within each region.
SELECT*,
RANK()OVER(partition by REGION ORDER by SALES_AMOUNT DESC) AS R
FROM SALES;

-- 7.	Write a query to dense rank salespeople based on their sales amounts within each region.
SELECT*,
DENSE_RANK ()OVER(partition by REGION ORDER by SALES_AMOUNT DESC) AS POPULARITY
FROM SALES;


-- 8.	Write a query to assign row numbers to salespeople within each region.
Select * from sales;
Select *,
Row_number() over(partition by region) as RN 
FROM sALES;

-- 11.	Write a query to find the top 3 salespeople with the highest sales amounts across all regions.
SELECT * FROM SALES;
Select * from (Select *,
RANK()OVER( ORDER BY SALES_AMOUNT) AS R FROM sales) as A WHERE R<=3;

-- 12.	Write a query to find the top 3 salespeople with the highest sales amounts within each region.

SELECT * FROM SALES;
Select * from (Select *,
RANK()OVER( PARTITION BY REGION ORDER BY SALES_AMOUNT) AS R FROM sales) as A WHERE R<=3;


-- 13.	Explain how the `PARTITION BY` clause works in the context of window functions.
###Parition by clause is used to group or divide by certain section.

-- 14.	Write a query to calculate the cumulative sales amount for each salesperson.

 Select *, SUM(sales_amount) over(order by id desc) from sales; 


-- 15.	Write a query to calculate the cumulative sales amount for each salesperson within each region.
Select *, SUM(sales_amount) over(partition by REGION ORDER by id desc) as T from sales; 

-- 16.	Write a query to rank salespeople based on their sales amounts, partitioned by region and ordered by sales amount.
Select *,
Rank()over(partition by region order by sales_amount desc) as R from Sales;

-- 17.	Write a query to find the salesperson with the lowest sales amount in each region.
SELECT * FROM SALES;
SELECT* FROM (SELECT *, RANK()OVER(partition by REGION order BY SALES_AMOUNT ) AS RN from sales ) as T WHERE RN=1;

-- 18.	Write a query to rank salespeople based on their sales amounts, with ties being given the same rank.
Select *, rank () over (order by  sales_amount desc) from sales;

-- 19.	Write a query to dense rank salespeople based on their sales amounts, with ties being given the same rank.
Select *, dense_rank () over (order by  sales_amount desc) from sales;


-- 20.	Write a query to assign row numbers to salespeople within each region and order by sales amount in descending order.
 Select *,  
 row_number() over (partition by region order by sales_amount desc) as RN from sales;




