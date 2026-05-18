# Sales Window Functions SQL Practice

This project is a simple SQL practice file focused on learning and understanding Window Functions using a sample sales dataset.

It covers commonly used SQL functions like:

* `ROW_NUMBER()`
* `RANK()`
* `DENSE_RANK()`
* `PARTITION BY`

These functions are widely used in data analysis, reporting, and business intelligence.

---

## What’s Included

* Creating a sales database
* Creating a sales table
* Inserting sample data
* Ranking queries
* Partitioning examples
* Top salesperson queries
* Practice examples using window functions

---

## Database Setup

### Create Database

```
CREATE DATABASE Sales;
USE Sales;
```

### Create Table

```
CREATE TABLE sales (
    id INT PRIMARY KEY,
    salesperson VARCHAR(50),
    region VARCHAR(50),
    sales_amount DECIMAL(10, 2)
);
```

### Insert Sample Data

```
INSERT INTO sales (id, salesperson, region, sales_amount) VALUES
(1, 'Alice', 'North', 5000),
(2, 'Bob', 'South', 7000),
(3, 'Charlie', 'East', 7000),
(4, 'Dave', 'West', 6000),
(5, 'Eve', 'North', 8000),
(6, 'Frank', 'South', 5000),
(7, 'Grace', 'East', 7000),
(8, 'Heidi', 'West', 6000),
(9, 'Ivan', 'North', 8000),
(10, 'Judy', 'South', 9000);
```

---

## Window Functions Covered

### ROW_NUMBER()

Gives each row a unique number.

```
SELECT *,
ROW_NUMBER() OVER(ORDER BY sales_amount DESC) AS RN
FROM sales;
```

### RANK()

Ranks rows with gaps when there are duplicate values.

```
SELECT salesperson, region, sales_amount,
RANK() OVER(ORDER BY sales_amount DESC) AS R
FROM sales;
```

### DENSE_RANK()

Ranks rows without gaps.

```
SELECT *,
DENSE_RANK() OVER(ORDER BY sales_amount DESC) AS popularity
FROM sales;
```

### PARTITION BY

Splits data into groups before ranking.

```
SELECT *,
RANK() OVER(PARTITION BY region ORDER BY sales_amount DESC) AS R
FROM sales;
```

---

## Example Query

Top salesperson from each region:

```
SELECT *
FROM (
    SELECT *,
    ROW_NUMBER() OVER(PARTITION BY region ORDER BY sales_amount DESC) AS popularity
    FROM sales
) AS T
WHERE popularity = 1;
```

---

## What You’ll Learn

* How SQL Window Functions work
* Difference between:

  * `ROW_NUMBER()`
  * `RANK()`
  * `DENSE_RANK()`
* How to use `PARTITION BY`
* Basic analytical SQL queries
* Ranking and grouping data in SQL

---

## How to Run

1. Open MySQL Workbench or any SQL editor
2. Run the script
3. Execute the queries one by one
4. Review the outputs

---

## Author

Created by Sakar Shah for SQL practice and learning.
