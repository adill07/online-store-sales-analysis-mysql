# 🛒 Online Store Sales Analysis (MySQL)

This project focuses on analyzing a small **Online Store Database** using **MySQL**.  
The goal was to understand customer behavior, product performance, and city-wise sales trends through SQL queries and relational data analysis.



## 📂 Project Overview
The project simulates an online store environment by creating four key tables  `customers`, `products`, `orders`, and `order_details`.  
Each table is connected through relationships that allow multi-table joins, aggregation, and analytical queries.

### This project covers:
- Database creation and schema design  
- Data insertion for customers, products, and orders  
- Writing analytical SQL queries  
- Extracting business insights from transactional data  

---

## 🧱 Database Schema

### 1. Customers
Stores details about each customer.

| Column | Data Type | Description |
|--------|------------|-------------|
| customer_id | INT | Unique customer identifier |
| name | CHAR(255) | Customer’s full name |
| email | VARCHAR(255) | Customer email address |
| city | CHAR(255) | City of residence |

### 2. Products
Contains product information including pricing and category.

| Column | Data Type | Description |
|--------|------------|-------------|
| product_id | INT | Unique product identifier |
| product_name | CHAR(255) | Product name |
| price | INT | Unit price |
| catagory | CHAR(255) | Product category (Electronics, Accessories, etc.) |

### 3. Orders
Tracks customer orders with their total amount and date.

| Column | Data Type | Description |
|--------|------------|-------------|
| order_id | INT | Unique order identifier |
| customer_id | INT | ID of the customer who placed the order |
| order_date | DATE | Date of the order |
| total_amount | INT | Total amount of the order |

### 4. Order_Details
Maps which products were included in each order and in what quantity.

| Column | Data Type | Description |
|--------|------------|-------------|
| order_id | INT | Order reference |
| product_id | INT | Product reference |
| quantity | INT | Quantity purchased |

---

## 💾 Data Overview

- **10 customers** from different Indian cities  
- **10 products** across categories (Electronics, Accessories, Furniture, and Home Appliances)  
- **20 orders** and corresponding order details  

The data was manually inserted to create a realistic, small-scale dataset for analysis.

---

## 📊 Analytical Queries and Insights

### 1. Total Orders per Customer
Lists all customers with the total number of orders they placed.  
➡ Every customer placed **2 orders**, indicating balanced engagement.

---

### 2. Order Quantity Summary
Displays each order with customer name and total quantity of products.  
➡ Helps identify order volume — for example, *Rahul Bhosale* placed the largest order with **4 items**.

---

### 3. Top 5 Customers by Spending
Ranks customers by total amount spent.  
➡ **Rohit Deshmukh** leads with **₹1,19,000**, followed by *Karan Pawar* and *Vikram Kale*.

---

### 4. Product Sales Performance
Shows total quantity sold and revenue generated for each product.  
➡ **Laptop** is the highest-earning product with **₹1,65,000** in sales.  
➡ **Wireless Mouse** sold the highest quantity (7 units) among accessories.

---

### 5. Customers with No Orders
Checks for inactive customers.  
➡ All customers have placed at least one order.

---

### 6. Order Breakdown by Product
Displays every order with its corresponding product and total price.  
➡ Useful for detailed transaction-level analysis.

---

### 7. Average Order Value per Customer
Calculates the average order amount for each customer.  
➡ **Rohit Deshmukh** has the highest average at **₹59,500**, indicating premium purchase behavior.

---

### 8. Most Popular Product per Category
Identifies the top-selling product in each category based on quantity sold.  
➡ *Wireless Mouse* leads in Accessories, *Laptop* and *LED TV* in Electronics, and *Refrigerator* in Home Appliances.

---

### 9. Recent Orders (Last 30 Days)
Retrieves orders placed within the last 30 days from the current date.  
➡ One order found — *Order ID 20* (dated **2025-09-25**, ₹2,200).

---

### 10. City-wise Sales Distribution
Summarizes total sales per customer city.  
➡ **Nagpur** records the highest total sales at **₹1,19,000**, followed by *Aurangabad* and *Navi Mumbai* (₹65,000 each).



## 🧠 Key Learnings and Skills Demonstrated

Through this project, I practiced:
- **Database design** and normalization  
- Writing **complex SQL queries** using `JOIN`, `GROUP BY`, `ORDER BY`, and aggregate functions (`SUM`, `COUNT`, `AVG`)  
- Applying conditional filters and date functions  
- Extracting **business insights** from relational datasets  
- Using SQL as an analytical tool for decision-making  



## 🧾 Tech Stack
- **Database:** MySQL  
- **Query Language:** SQL  
- **Tools Used:** MySQL Workbench  


---
 

**Author: Mohameed Adil Ansari**  
**Connect with me on [LinkedIn](https://www.linkedin.com/in/adilansari07/)**


---

*“This project helped me understand how structured data can tell meaningful business stories through SQL.”*
