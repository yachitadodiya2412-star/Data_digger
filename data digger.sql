create database data_digger;
use data_digger;

create table customers(
customer_id int primary key,
name varchar(100),
email varchar(100),
address varchar(100)
);

insert into customers(customer_id , name , email , address)
values ( 111 , 'alice' , 'alice12@email.com' , 'surat'),
       (112 , 'bob' , 'bob876@email.com' , 'bharuch'),
       (113 , 'isha' , 'isha@email.com' , 'bungalow'),
       (114 , 'ron' , 'ron65@email.com','pune'),
       (115 , 'gareshi' , 'gareshi@email.com', 'ahmedabad');
       
select * from customers;

update customers 
set address = 'delhi' 
where customer_id = 114;

delete from customers 
where customer_id = 112;

select * from customers
where `name` = 'alice';

-- 2 orders tables

DROP TABLE IF EXISTS orders;

create table orders (
orderid int primary key auto_increment ,
customer_id int ,
orderdate date ,
totalamount decimal (10,2)
);
 
insert into orders (orderid, customer_id, orderdate, totalamount) values
(1, 111, '2026-12-03', 2500.00),
(2, 112, '2026-11-25', 1800.00),
(3, 113, '2026-11-24', 3200.00),
(4, 114, '2026-11-20', 950.00 ),
(5, 115, '2026-11-12', 4200.00);


select * from orders;

select * from orders
where customer_id = 113;

update orders
set TotalAmount = 3200.00
where orderid = 3;

delete from orders 
where orderid = 5;

select * from Orders
where OrderDate >= '2026-11-03';

select 
 max(TotalAmount) as HighestOrderAmount,
 min(TotalAmount) as LowestOrderAmount,
 AVG(TotalAmount) as AverageOrderAmount
from Orders;

-- 3 products table

create table products (
products_id int primary key,
name varchar (100),
price decimal (10,2),
stock int
);

insert into products values
(1,'laptop' , 50000.00 , 12),
(2, 'cpu' , 20000.00, 10),
(3, 'mobaile phone' , 40000.00 , 30),
(4, 'monitor' , 15000.00 , 19),
(5, 'keyboade' , 920.00 , 9);

select * from products;

select * from products order by price desc;

update products
set price = 44000.00 where products_id = 3;

delete from products where products_id = 5 and stock = 9;

select * from products price between 500 and 2000;

select 
max(price) highestprice,
min(price) lowestprice
from products;

-- 4. Orderdetails table

create table orderdetails(
orderdetails_id int primary key,
orderid int,
products_id int,
Quantity int,
SubTotal decimal(10,2),
foreign key (orderid) references orders(orderid),
foreign key (product_id) references products(product_id)
);

INSERT INTO OrderDetails (Orderid, Products_id, Quantity, SubTotal) VALUES
(1 , 1 , 2 , 1000.00),
(2 , 2 , 1 , 2300.00),
(3 , 3 , 4 , 750.00),
(4 , 4 , 3 , 250.00),
(5 , 5 , 5 , 3300.00);

SELECT * 
FROM OrderDetails
WHERE OrderID = 1;

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS TotalQuantityOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantityOrdered DESC
LIMIT 3;

SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 1;


