-- ================================
-- PROJECT: Employee Management System
-- AUTHOR: Praneeth
-- DATE: March 2026
-- ================================

CREATE DATABASE company_db;
USE company_db;
CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(50),
    location   VARCHAR(50)
);
select * from departments ;
INSERT INTO departments VALUES
(1, 'Human Resources', 'Hyderabad'),
(2, 'Engineering',     'Bangalore'),
(3, 'Marketing',       'Mumbai'),
(4, 'Finance',         'Delhi'),
(5, 'Sales',           'Chennai');

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    email      VARCHAR(100),
    phone      VARCHAR(15),
    salary     DECIMAL(10,2),
    dept_id    INT,
    hire_date  DATE
);

INSERT INTO employees VALUES
(101, 'rahul',    'sharma',  'rahul.sharma@company.com',  '9876543210', 75000, 1, '2020-06-15'),
(102, 'priya',    'reddy',   'priya.reddy@company.com',   '8765432109', 90000, 2, '2019-03-22'),
(103, 'amit',     'kumar',   'amit.kumar@company.com',    '7654321098', 65000, 3, '2021-01-10'),
(104, 'sneha',    'patel',   'sneha.patel@company.com',   '6543210987', 85000, 2, '2018-11-05'),
(105, 'vikram',   'singh',   'vikram.singh@company.com',  '5432109876', 70000, 4, '2022-07-19'),
(106, 'neha',     'gupta',   'neha.gupta@company.com',    '4321098765', 95000, 2, '2017-09-30'),
(107, 'raj',      'malhotra','raj.malhotra@company.com',  '3210987654', 60000, 5, '2023-02-14'),
(108, 'ananya',   'iyer',    'ananya.iyer@company.com',   '2109876543', 80000, 1, '2020-12-01'),
(109, 'suresh',   'nair',    'suresh.nair@company.com',   '1098765432', 72000, 3, '2021-08-25'),
(110, 'divya',    'menon',   'divya.menon@company.com',   '9087654321', 88000, 4, '2019-05-17');

select * from employees;
describe employees;

-- ================================
-- TASKS
-- ================================

-- Task 1: Show all employees with full name in UPPERCASE
select first_name,last_name,concat(upper(first_name),' ',upper(last_name)) as Full_Name from employees ;

-- Task 2 — Extract username from email before @ from employees
select email,substring_index(email,'@',1) as user_name from employees ;

-- Task 3 — Show employees with full name in UPPERCASE and  salary > 80000 ordered highest first
select first_name,last_name,upper(concat(first_name,' ',last_name)) as Full_Name , salary from employees 
 where salary>80000 order by salary desc  ;

-- Task 4 — Mask last 6 digits of phone
select phone,concat(left(phone,4),'******') as masked_number from employees;

-- Task 5 - Create professional email signature
select first_name,last_name,email,phone,
concat((upper(concat(first_name,' ',last_name))),' ','|',' ',email,' ','|',' ',phone) as professional_email_signature  from employees ;
