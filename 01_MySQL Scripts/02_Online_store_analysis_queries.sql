-- View customer tabel
select*from customers;

-- View products table
select*from products;

-- View orders table
select*from orders;

-- View order_details table
select*from order_details;


-- 1. List all customers along with the total number of orders they have placed.
SELECT c.name, COUNT(o.order_id) AS total_orders_placed
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


-- 2. Show each order with customer name and the total quantity of products in that order.
SELECT o.order_id, c.name, SUM(od.quantity) AS qty
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.order_id, c.name;


#3. Find the top 5 customers who spent the most money.
SELECT c.name, SUM(o.total_amount) AS spent
FROM customers c
INNER JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.name
ORDER BY spent DESC
LIMIT 5;


#4. Display each product with the total quantity sold and total sales amount, order by sales amount(desc).
SELECT p.product_name, SUM(od.quantity) AS qty, SUM(od.quantity*p.price) AS sales
FROM products p 
INNER JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY sales DESC;


#5. Find customers who have never ordered a product.
SELECT c.name 
FROM customers c 
LEFT JOIN orders o ON c.customer_id = o.customer_id 
WHERE o.order_id IS NULL;


#6. List all orders along with the product names and the total price for each product in the order.
SELECT orders.order_id, products.product_name, order_details.quantity * products.price AS total_price
FROM orders, order_details, products
WHERE orders.order_id = order_details.order_id
	AND order_details.product_id = products.product_id;
    

# 7. . Calculate the average order amount per customer.
SELECT customers.name, AVG(orders.total_amount) AS average_order_amount
FROM customers
INNER JOIN orders 
ON customers.customer_id = orders.customer_id
GROUP BY customers.name;


# 8. Show the most popular product in each category based on quantity sold.
SELECT products.catagory,products.product_name, SUM(order_details.quantity) AS total_quantity_sold
FROM products
INNER JOIN order_details ON products.product_id = order_details.product_id
GROUP BY products.catagory, products.product_name
ORDER BY products.catagory, total_quantity_sold DESC;


# 9. Find orders placed in the last 30 days and the total amount for each order.
SELECT orders.order_id, orders.order_date, orders.total_amount
FROM orders
WHERE order_date >= CURDATE() - INTERVAL 30 DAY;


# 10. Display total sales for each city.
SELECT customers.city, SUM(orders.total_amount) AS total_sales
FROM customers
INNER JOIN orders 
ON customers.customer_id = orders.customer_id
GROUP BY customers.city;