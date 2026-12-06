📌 About the Project
Data Digger is a beginner-friendly MySQL project that demonstrates
how to create and manage a small database for customers, orders,
products, and order details.

The SQL script creates the data_digger database, adds sample records,
and performs common database operations such as inserting, viewing,
updating, deleting, filtering, sorting, and summarizing data.
🗂️ Database Structure
The project contains four main tables:
  Table                   Purpose                 Key information
  customers             Stores customer         Customer ID, name,
information             email, address

  orders                Stores customer orders  Order ID, customer ID,
date, total amount

  products              Stores product          Product ID, name,
information             price, stock
orderdetails          Stores items included   Order detail ID, order
in orders               ID, product ID,
quantity, subtotal
🧰 SQL Concepts Practised
- Database creation: CREATE DATABASE, USE
- Table creation: CREATE TABLE
- Data insertion: INSERT INTO
- Reading data: SELECT
- Updating records: UPDATE
- Deleting records: DELETE
- Filtering: WHERE, comparison operators
- Sorting: ORDER BY
- Aggregate functions: MAX(), MIN(), AVG(), SUM(),
  COUNT()
- Grouping: GROUP BY
- Limiting results: LIMIT
- Table relationships: Primary keys and foreign keys
⚙️ Requirements
- MySQL Server
- MySQL Workbench or another MySQL client
🚀 How to Run
1. Install and open MySQL Workbench.
2. Connect to your MySQL server.
3. Open the data digger.sql file.
4. Review and correct the issues listed below before running the full
   script.
5. Execute the SQL statements.
6. Refresh the Schemas panel and open data_digger to view the tables.
⚠️ Checks Before Running
A few column-name and statement mismatches in the supplied SQL script
should be corrected:
1. In orderdetails, the product column is declared as products_id,
   but the foreign key refers to product_id. Use one consistent
   column name and reference the actual products table column
   (products_id).
2. The INSERT INTO OrderDetails statement supplies four values, while
   the table has five columns and orderdetails_id is required.
   Include an ID value in each row and specify all five columns.
3. The later SELECT statements use ProductID, while the table
   defines products_id. Use the same column name consistently.
4. The product price-range query needs a WHERE clause before
   price BETWEEN 500 AND 2000.
These corrections are noted so the README matches the supplied script
without silently changing its contents.
📊 Example Queries
-- View all customers
SELECT * FROM customers;

-- Find orders for a customer
SELECT * FROM orders
WHERE customer_id = 113;

-- Display products from highest to lowest price
SELECT * FROM products
ORDER BY price DESC;

-- Calculate order amount statistics
SELECT
    MAX(totalamount) AS HighestOrderAmount,
    MIN(totalamount) AS LowestOrderAmount,
    AVG(totalamount) AS AverageOrderAmount
FROM orders;

-- Calculate total revenue from order details
SELECT SUM(subtotal) AS TotalRevenue
FROM orderdetails;
🎯 Learning Outcomes
By completing this project, you can practise:
- Designing a simple relational database.
- Working with primary and foreign keys.
- Managing records using SQL commands.
- Retrieving specific information with filtering and sorting.
- Summarizing data using aggregate functions.
👩‍💻 Project Information
Project name: Data Digger
Database: MySQL
File: data digger.sql
Project type: SQL / Database Management Practice
