-- MONDAY_COFFEE_PROJECT
-- SQL analysis of coffee sales data to recommend expansion cities
-- Author: Anushka Srivastava

-- Data verification checks
SELECT * FROM city;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM sales;

-- B1: City Market Size
SELECT city_name, population 
FROM city
ORDER BY population DESC;

-- B2: Affordable Cities for Expansion
SELECT city_name, estimated_rent 
FROM city
WHERE estimated_rent < 15000;

-- B3: Total Orders Placed
SELECT COUNT(*) AS total_orders
FROM sales;

-- B4: Overall Revenue
SELECT SUM(total) AS total_revenue
FROM sales;

-- B5: Best-Rated Orders
SELECT p.product_name, s.rating 
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.rating = 5;

-- B6: Cheapest and Priciest Products
SELECT product_name, price AS cheapest_products
FROM products
ORDER BY price ASC
LIMIT 5;

SELECT product_name, price AS priciest_products
FROM products
ORDER BY price DESC
LIMIT 5;

-- B7: Revenue Per Product
SELECT p.product_name, SUM(s.total) AS total_revenue
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

-- B8: Customers with Their City Names
SELECT c.customer_name, ci.city_name
FROM customers c	
JOIN city ci ON c.city_id = ci.city_id;

-- B9: Revenue by City
SELECT 
    ci.city_name,
    SUM(s.total) AS total_revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN city ci ON c.city_id = ci.city_id
GROUP BY ci.city_name;

-- B10: Estimated Coffee Consumers per City given 25% of population consumes coffee
SELECT city_name, population * 0.25
FROM city
ORDER BY Population DESC;

-- B11: Unique Customers per City
SELECT ci.city_name, 
    COUNT(DISTINCT c.customer_id) AS unique_customers
FROM customers c
JOIN city ci ON c.city_id = ci.city_id
GROUP BY ci.city_name;

-- B12: Customer Satisfaction by City 
SELECT 
    ci.city_name,
    AVG(s.rating) AS avg_rating
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN city ci ON c.city_id = ci.city_id
GROUP BY ci.city_name;
