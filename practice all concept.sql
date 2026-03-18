use girish;

-- CREATING TABLE
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
name VARCHAR(100),
city VARCHAR(50)
);

select * from customers;

-- INSERT COMMAND 
INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Aman', 'Delhi'),
(2, 'Priya', 'Mumbai');

-- UPDATE COMMAND
UPDATE customers
SET city = 'Bangalore'
WHERE customer_id = 2;

-- ADDING NEW COLUMN
ALTER TABLE customers
ADD phone VARCHAR(15);


-- DELETE COMMAND
DELETE FROM customers
WHERE customer_id = 1;

CREATE TABLE employees (
emp_id INT,
name VARCHAR(50),
city VARCHAR(50),
salary INT
);

select * from employees;

INSERT INTO employees (emp_id, name, city, salary) VALUES
(1, 'Ankit', 'Delhi', 55000),
(2, 'Riya', 'Mumbai', 62000),
(3, 'Sohail', 'Delhi', 48000),
(4, 'Priya', 'Mumbai', 75000),
(5, 'Raj', 'Bangalore', 53000),
(6, 'Meena', 'Delhi', 61000),
(7, 'Karan', 'Bangalore', 72000),
(8, 'Sneha', 'Mumbai', 57000),
(9, 'Amit', 'Delhi', 65000),
(10, 'Neha', 'Bangalore', 49000),
(11, 'Pooja', 'Kolkata', 56000),
(12, 'Aditya', 'Kolkata', 58000),
(13, 'Farhan', 'Mumbai', 54000),
(14, 'Rohit', 'Delhi', 60000),
(15, 'Divya', 'Bangalore', 71000);

select * from employees;

select name from employees 
where city = 'Mumbai';

select name from employees 
where city <> 'Mumbai';


-- Q1. Get names and cities of all employees who earn more than ₹50,000
select name,city,salary from employees 
where salary > 50000;


-- Q2. Find all employees who live in either 'Delhi' or 'Mumbai'
select * from employees 
where city = 'Delhi' or city = 'Mumbai';


-- Q3. Show employees whose names start with the letter 'P'
select * from employees 
where name like 'p%';



-- AGGREGATE FUNCTIONS

-- How many total employees?
select count(*) from employees;

-- What’s the average salary in your company?
select round(avg(salary),1) from employees;

-- What’s the highest salary?
select max(salary) from employees;

-- What’s the minimum salary?
select min(salary) from employees;


select * from employees;

-- GROUP BY

-- How many employees are there in each city?
select city,count(emp_id) from employees
group by city;

-- Find hinghest salary from each city?
select city,max(salary) from employees
group by city;

-- HAVING

-- Cities where the number of employees is more than 2.
select city,count(emp_id) from employees
group by city 
having count(emp_id)>2;


-- ORDER BY

select * from employees
order by salary desc;


-- LIMIT

select * from employees
limit 8;

-- Top 2 highest earner

select * from employees
order by salary desc
limit 2; 


-- What are Subqueries? 

-- Show all employees whose salary is more than the average salary of all employees
select avg(salary) from employees;

select * from employees
where salary > (select avg(salary) from employees);


-- Q1. Write a query to get the second highest salary from the employees table.
select * from employees

where salary < (select max(salary) from employees)
order by salary desc
limit 1;


-- JOINS

CREATE TABLE emp_1 (emp_id INT);
INSERT INTO emp_1 (emp_id) VALUES (1), (2), (3), (5), (7), (8);

select * from emp_1;

CREATE TABLE emp_2 (emp_id INT);
INSERT INTO emp_2 (emp_id) VALUES (1), (2), (4), (6), (7), (8);

select * from emp_2;

-- INNER JOIN
SELECT * FROM
    emp_1 AS e1
        INNER JOIN
    emp_2 AS e2 ON e1.emp_id = e2.emp_id;
    
    
-- LEFT JOIN
select * FROM
    emp_1 AS e1
        LEFT JOIN
    emp_2 AS e2 ON e1.emp_id = e2.emp_id;
    
    
    
-- RIGHT JOIN
select * FROM
    emp_1 AS e1
        RIGHT JOIN
    emp_2 AS e2 ON e1.emp_id = e2.emp_id;
    
    
    
-- FULL OUTER JOIN
select * from emp_1 as e1 join emp_2 as e2 on e1.emp_id = e2.emp_id;


-- CASE statement

-- Write a query to add a column in the result that says 'High Earner' 
-- if salary is more than 60,000 — otherwise show 'Regular'

select * from employees;

select *,
         case when salary > 60000 then 'High_earner'
         else 'Regular' end as status
         
         from employees;
         
         
         

-- WINDOW FUNCTION

CREATE TABLE students (
student_id INT,
name VARCHAR(50),
class VARCHAR(10),
marks INT
);


INSERT INTO students (student_id, name, class, marks) VALUES
(1, 'Aman', '10A', 95),
(2, 'Priya', '10A', 88),
(3, 'Rohit', '10A', 95),
(4, 'Meera', '10A', 80),
(5, 'Karan', '10A', 75),
(1, 'Riya', '10B', 95),
(2, 'Siya', '10B', 88),
(3, 'Jiya', '10B', 95),
(4, 'Ram', '10B', 80),
(5, 'Sam', '10B', 75);

select * from students;

--  RANK
select *, rank() over(partition by class order by marks desc) as rnk
from students;

-- DENSE RANK
select *, dense_rank() over(partition by class order by marks desc) as rnk
from students;

-- ROW_NUMBER
select *, row_number() over(partition by class order by marks desc) as rnk
from students;


CREATE TABLE exam_scores (
student_id INT,
exam_month DATE,
marks INT
);

INSERT INTO exam_scores VALUES
(1, '2024-01-01', 80),
(1, '2024-02-01', 85),
(1, '2024-03-01', 78);

select * from exam_scores;

-- LAG
select *, lag(marks,1,0) over(partition by student_id order by exam_month),
(marks - lag(marks,1,0) over(partition by student_id order by exam_month)) as difference
from exam_scores;

-- LEAD
select *, lead(marks,1,0) over(partition by student_id order by exam_month)
from exam_scores;

-- CTE (temporary table)

-- Q1. From the students table, list the top 2 students by marks in each class.
select * from students;

with sample as(
		  select *, dense_rank() over(partition by class order by marks desc) as rnk
          from students
		 )
select * from sample
where rnk <=2;

-- Q2. Imagine you have sales data for the year and you want to:
--   1. Get total sales per salesperson.
--   2. Find the top salesperson in each region.

CREATE TABLE sales (
emp_id INT,
emp_name VARCHAR(50),
region VARCHAR(20),
revenue INT
);

INSERT INTO sales VALUES
(1, 'Aman', 'North', 120000),
(2, 'Priya', 'North', 110000),
(3, 'Rohit', 'South', 150000),
(4, 'Meera', 'South', 150000),
(5, 'Karan', 'East', 90000);

select * from sales;

--   1. Get total sales per salesperson.
select emp_name,sum(revenue) as total_sales
from sales
group by emp_name;

--   2. Find the top salesperson in each region.
with sample as (
select *, dense_rank() over(partition by region order by revenue desc) as rnk
from sales)

select * from sample
where rnk = 1;