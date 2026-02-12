# SQL Assignment

#Question 1 : Explain the fundamental differences between DDL, DML, and DQL 
#commands in SQL. Provide one example for each type of command. 

#Ans : DDL (Data Definition Language) : DDL commands are responsible for defining, modifying, and managing database structure (schema objects). They operate at the metadata level.
# Example :CREATE
#DML (Data Manipulation Language) : DML commands handle manipulation of actual data stored inside tables.
# Example : INSERT
# DQL (Data Query Language) : DQL is focused purely on querying and retrieving data from the database without modifying it.
# Example : SELECT

#Question 2 : What is the purpose of SQL constraints? Name and describe three common types 
#of constraints, providing a simple scenario where each would be useful. 

# Ans : SQL constraints are rules applied to table columns to control what type of data can be stored.
# Their main purpose is to keep data correct, safe, and organized.
#(1) - PRIMARY KEY : It uniquely identifies each row in a table.
#It cannot be duplicate and cannot be NULL.
#Example Scenario:
#In a Students table, each student has a unique student_id.
#(2) - FOREIGN KEY : It connects two tables.
# It ensures the value must already exist in another table.
#Example Scenario:
#An Orders table has customer_id.
#That customer must already exist in the Customers table.
#(3) - NOT NULL : It does not allow empty values.
#Example Scenario:
#Every employee must have a name.

#Question 3 :  Explain the difference between LIMIT and OFFSET clauses in SQL. How 
#would you use them together to retrieve the third page of results, assuming each page 
#has 10 records? 
#Ans: LIMIT Clause
#Defines the maximum number of rows returned by a query.
#It restricts the size of the result set.
#Used to control how much data is displayed or processed.
#OFFSET Clause
#Specifies the number of rows to skip before starting to return rows.
#It shifts the starting point of the result set.
#Commonly used for pagination.
#Using Them Together for Pagination
#If each page contains 10 records, and you want the third page:
#Page size = 10
#Page number = 3
#OFFSET = (3 − 1) × 10 = 20
#LIMIT = 10
#Conceptually:
#Skip the first 20 records
#Retrieve the next 10 records

#Question 4 : What is a Common Table Expression (CTE) in SQL, and what are its main 
#benefits? Provide a simple SQL example demonstrating its usage.

# Ans : A Common Table Expression (CTE) is a temporary result set in SQL.
#It is created using the WITH keyword and works like a temporary table that you can use inside a query.
#It exists only while the query is running. 
#Why We Use CTE (Main Benefits)
#Makes query easy to read – Breaks complex queries into small parts.
#Reduces repetition – No need to write the same subquery again and again.
#Easy to manage – Helps organize logic clearly.
#Supports recursion – Useful for hierarchical data like employee-manager structure.

#Question 5 : Describe the concept of SQL Normalization and its primary goals. Briefly 
#explain the first three normal forms (1NF, 2NF, 3NF). 

#Ans : SQL Normalization is a systematic database design methodology used to organize data in relational databases to reduce redundancy and improve data integrity.
#It is a rule-based framework that restructures tables into smaller, well-defined entities while preserving relationships using primary and foreign keys.
#Primary Goals of Normalization
#(1) - Eliminate Data Redundancy
#Avoid storing the same data in multiple places.
#(2) - Ensure Data Integrity & Consistency
#Reduce update, insert, and delete anomalies.
#(3) - Improve Query Efficiency (Long-Term Scalability)
#Structured schema design supports optimized performance.
#(4) - Enhance Maintainability
#Clean schema = easier debugging and scaling.
#1NF (First Normal Form)
#Rule:
#Each column should have only one value (no multiple values in one cell).
#Each row should be unique.
#1NF (First Normal Form)
#2NF (Second Normal Form)
#Rule:
#Must be in 1NF.
#Every column should depend on the whole primary key.
#This mostly applies when there is a composite key
#3NF (Third Normal Form)
#Rule:
#Must be in 2NF.
#No column should depend on another non-key column.

# Pratical Questions

#Question 6 :  Create a database named ECommerceDB and perform the following tasks:

CREATE DATABASE ECommerceDB;
USE ECommerceDB;

#Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

#Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

#Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

#Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

#Insert into Categories
INSERT INTO Categories VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

#Insert into Products
INSERT INTO Products VALUES
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel: The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

#Insert into Customers
INSERT INTO Customers VALUES
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

#Insert into Orders
INSERT INTO Orders VALUES
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145.00),
(1004, 3, '2023-01-14', 150.00),
(1005, 4, '2023-09-24', 120.00),
(1006, 2, '2023-06-19', 20.00);

#Question 7 : Generate a report showing CustomerName, Email, and the TotalNumberofOrders for each customer. Include customers who have not placed any orders, in which case their TotalNumberofOrders should be 0. Order the results 
#by CustomerName. 

SELECT 
    c.CustomerName,
    c.Email,
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID,
    c.CustomerName,
    c.Email
ORDER BY 
    c.CustomerName;
    
#Question 8 :  Retrieve Product Information with Category: Write a SQL query to display the ProductName, Price, StockQuantity, and CategoryName for all 
#products. Order the results by CategoryName and then ProductName alphabetically

SELECT 
    p.ProductName,
    p.Price,
    p.StockQuantity,
    c.CategoryName
FROM Products p
INNER JOIN Categories c 
    ON p.CategoryID = c.CategoryID
ORDER BY 
    c.CategoryName ASC,
    p.ProductName ASC;


#Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a Window Function (specifically ROW_NUMBER() or RANK()) to display the 
#CategoryName, ProductName, and Price for the top 2 most expensive products in each CategoryName.

WITH RankedProducts AS (
    SELECT 
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryName
            ORDER BY p.Price DESC
        ) AS rn
    FROM Products p
    INNER JOIN Categories c
        ON p.CategoryID = c.CategoryID
)

SELECT 
    CategoryName,
    ProductName,
    Price
FROM RankedProducts
WHERE rn <= 2
ORDER BY CategoryName, Price DESC;

#Question 10 : You are hired as a data analyst by Sakila Video Rentals, a global movie rental company. The management team is looking to improve decision-making by 
#analyzing existing customer, rental, and inventory data. Using the Sakila database, answer the following business questions to support key strategic initiatives. 
#Tasks & Questions: 
#1. Identify the top 5 customers based on the total amount they’ve spent. Include customer name, email, and total amount spent. 
#2. Which 3 movie categories have the highest rental counts? Display the category name and number of times movies from that category were rented. 
#3. Calculate how many films are available at each store and how many of those have never been rented. 
#4. Show the total revenue per month for the year 2023 to analyze business seasonality. 
#5. Identify customers who have rented more than 10 times in the last 6 months.


#Top 5 Customers by Total Spend
USE sakila;
SELECT 
    c.first_name,
    c.last_name,
    c.email,
    SUM(p.amount) AS TotalSpent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
ORDER BY TotalSpent DESC
LIMIT 5;

#Top 3 Movie Categories by Rental Volume
SELECT 
    cat.name AS CategoryName,
    COUNT(r.rental_id) AS RentalCount
FROM category cat
JOIN film_category fc 
    ON cat.category_id = fc.category_id
JOIN film f 
    ON fc.film_id = f.film_id
JOIN inventory i 
    ON f.film_id = i.film_id
JOIN rental r 
    ON i.inventory_id = r.inventory_id
GROUP BY cat.category_id, cat.name
ORDER BY RentalCount DESC
LIMIT 3;

#Films Available Per Store & Never Rented
SELECT 
    s.store_id,
    COUNT(i.inventory_id) AS TotalFilmsAvailable,
    SUM(CASE 
            WHEN r.rental_id IS NULL THEN 1 
            ELSE 0 
        END) AS NeverRentedFilms
FROM store s
JOIN inventory i 
    ON s.store_id = i.store_id
LEFT JOIN rental r 
    ON i.inventory_id = r.inventory_id
GROUP BY s.store_id;

#Total Revenue Per Month (Year 2023)
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS RevenueMonth,
    SUM(amount) AS TotalRevenue
FROM payment
WHERE YEAR(payment_date) = 2023
GROUP BY RevenueMonth
ORDER BY RevenueMonth;

#Customers Renting More Than 10 Times in Last 6 Months
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS CustomerName,
    c.email,
    COUNT(r.rental_id) AS RentalCount
FROM customer c
JOIN rental r 
    ON c.customer_id = r.customer_id
WHERE r.rental_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
HAVING RentalCount > 10
ORDER BY RentalCount DESC;

















