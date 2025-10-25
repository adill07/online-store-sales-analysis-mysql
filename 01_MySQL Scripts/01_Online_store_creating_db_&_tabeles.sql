-- Create Database
CREATE DATABASE online_store;

-- Use online_store
USE online_store;

-- Creating customer table
create table customers(
customer_id int,
name char(255),
email varchar(255),
city char(255)
);

-- Creating products table
create table products(
product_id int,
product_name char(255),
price int,
catagory char(255)
);

-- Creating orders table
create table orders(
order_id int,
customer_id int,
order_date date,
total_amount int
);

-- Creating order_details table
create table order_details(
order_id int,
product_id int,
quantity int
);

-- Inserting values in customer table
insert into customers(customer_id,name,email,city)
values(1, 'Amit Sharma', 'amit.sharma@example.com', 'Mumbai'),
(2, 'Priya Patil', 'priya.patil@example.com', 'Pune'),
(3, 'Rohit Deshmukh', 'rohit.deshmukh@example.com', 'Nagpur'),
(4, 'Sneha Joshi', 'sneha.joshi@example.com', 'Nashik'),
(5, 'Karan Pawar', 'karan.pawar@example.com', 'Aurangabad'),
(6, 'Neha Jadhav', 'neha.jadhav@example.com', 'Kolhapur'),
(7, 'Rahul Bhosale', 'rahul.bhosale@example.com', 'Solapur'),
(8, 'Aishwarya More', 'aishwarya.more@example.com', 'Thane'),
(9, 'Vikram Kale', 'vikram.kale@example.com', 'Navi Mumbai'),
(10, 'Pooja Chavan', 'pooja.chavan@example.com', 'Sangli');


-- Inserting values in products table
insert into products(product_id,product_name,price,catagory)
values(1, 'Laptop', 55000, 'Electronics'),
(2, 'Smartphone', 25000, 'Electronics'),
(3, 'Headphones', 1500, 'Accessories'),
(4, 'Wireless Mouse', 800, 'Accessories'),
(5, 'Refrigerator', 32000, 'Home Appliances'),
(6, 'Microwave Oven', 12000, 'Home Appliances'),
(7, 'Washing Machine', 28000, 'Home Appliances'),
(8, 'Office Chair', 4500, 'Furniture'),
(9, 'LED TV', 40000, 'Electronics'),
(10, 'Speaker', 2200, 'Accessories');


-- Inserting values in orders table
insert into orders(order_id,customer_id,order_date,total_amount)
values(1, 1, '2025-01-15', 25000),
(2, 3, '2025-01-20', 64000),
(3, 5, '2025-02-05', 55000),
(4, 2, '2025-02-18', 4500),
(5, 4, '2025-03-01', 12000),
(6, 6, '2025-03-15', 32000),
(7, 7, '2025-03-25', 1500),
(8, 8, '2025-04-10', 28000),
(9, 9, '2025-04-25', 40000),
(10, 10, '2025-05-05', 2200),
(11, 2, '2025-05-18', 36000),
(12, 3, '2025-06-01', 55000),
(13, 5, '2025-06-10', 10000),
(14, 7, '2025-06-20', 3000),
(15, 9, '2025-07-05', 25000),
(16, 1, '2025-07-18', 18000),
(17, 8, '2025-08-02', 12000),
(18, 4, '2025-08-20', 7000),
(19, 6, '2025-09-05', 28000),
(20, 10, '2025-09-25', 2200);


-- Inserting values in order_details table
insert into order_details(order_id,product_id,quantity)
values(1, 2, 1),
(2, 5, 2),
(3, 1, 1),
(4, 3, 3),
(5, 8, 1),
(6, 9, 2),
(7, 4, 4),
(8, 6, 1),
(9, 10, 2),
(10, 7, 1),
(11, 1, 2),
(12, 2, 1),
(13, 4, 3),
(14, 5, 1),
(15, 6, 2),
(16, 8, 1),
(17, 9, 1);






