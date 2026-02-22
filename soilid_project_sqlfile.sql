-- show tables;
-- select*from customers;
-- select*from products;
-- select*from orders;
-- select*from order_details;
-- Total_revenue_generated.
-- select sum(products.price*order_details.quantity) as total_revenue_generated from products inner join order_details on 
-- products.product_id=order_details.product_id;

-- Total number of customers.
-- select count(customer_id) as total_number_of_customers from customers;

-- Average order value.
-- select avg(products.price*order_details.quantity) as avg_order_value from products inner join order_details on 
-- products.product_id=order_details.product_id;

-- Top 5 most sold products.
-- select products.product_name from products inner join order_details on products.product_id=order_details.product_id 
-- group by products.product_name order by count(order_details.quantity) desc limit 5;

-- Most used payment method.
-- SELECT payment_method
-- FROM orders
-- GROUP BY payment_method
-- ORDER BY count(*) DESC limit 1;

-- Revenue by category.
-- select products.category,sum(products.price*order_details.quantity) as revenue_by_category from products inner join order_details on 
-- products.product_id=order_details.product_id group by category order by sum(products.price*order_details.quantity) desc;

-- Revenue by city.
-- SELECT 
--     customers.city,
--     SUM(products.price * order_details.quantity) AS revenue_by_city
-- FROM customers
-- INNER JOIN orders 
--     ON customers.customer_id = orders.customer_id
-- INNER JOIN order_details 
--     ON orders.order_id = order_details.order_id
-- INNER JOIN products
--     ON order_details.product_id = products.product_id
-- GROUP BY customers.city;

-- Monthly sales trend.
-- SELECT 
--     monthname(orders.order_date) as month,
--     SUM(products.price * order_details.quantity) AS monthly_sales_trend
-- FROM customers
-- INNER JOIN orders 
--     ON customers.customer_id = orders.customer_id
-- INNER JOIN order_details 
--     ON orders.order_id = order_details.order_id
-- INNER JOIN products
--     ON order_details.product_id = products.product_id
-- GROUP BY monthname(orders.order_date);

-- Top 10 customers by spending.
-- SELECT 
--     customers.name,
--     SUM(products.price * order_details.quantity) AS revenue_by_customers
-- FROM customers
-- INNER JOIN orders 
--     ON customers.customer_id = orders.customer_id
-- INNER JOIN order_details 
--     ON orders.order_id = order_details.order_id
-- INNER JOIN products
--     ON order_details.product_id = products.product_id
-- GROUP BY customers.name order by SUM(products.price * order_details.quantity) desc limit 10;


-- Products with highest profit (price − cost).
-- select products.product_name,sum(products.price*order_details.quantity-products.cost*order_details.quantity) as profit_revenue
--  from products inner join order_details on 
-- products.product_id=order_details.product_id group by products.product_name order by  
-- sum(products.price*order_details.quantity-products.cost*order_details.quantity) desc limit 10;

-- Customer retention rate (customers who ordered more than once).
-- WITH customer_orders AS (
--     SELECT customer_id, COUNT(order_id) AS total_orders
--     FROM orders
--     GROUP BY customer_id
-- )

-- SELECT 
--     SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) * 100.0
--     / COUNT(*) AS retention_rate
-- FROM customer_orders;

-- RFM analysis (Recency, Frequency, Monetary).
-- SELECT 
--     c.customer_id,
--     
--     SUM(p.price * od.quantity) AS monetary,
--     
--     COUNT(DISTINCT o.order_id) AS frequency,
--     
--     DATEDIFF(CURDATE(), MAX(o.order_date)) AS recency

-- FROM customers c
-- INNER JOIN orders o
--     ON c.customer_id = o.customer_id
-- INNER JOIN order_details od
--     ON o.order_id = od.order_id
-- INNER JOIN products p
--     ON od.product_id = p.product_id

-- GROUP BY c.customer_id
-- ORDER BY c.customer_id ASC;

-- Contribution % of top 20% customers (Pareto analysis).
-- SELECT 
--     customers.name,customers.customer_id,
--     ((SUM(products.price * order_details.quantity))/SUM(SUM(products.price * order_details.quantity) over()))*100 AS percent_contribuation
-- FROM customers
-- INNER JOIN orders 
--     ON customers.customer_id = orders.customer_id
-- INNER JOIN order_details 
--     ON orders.order_id = order_details.order_id
-- INNER JOIN products
--     ON order_details.product_id = products.product_id
-- GROUP BY customers.name,customers.customer_id order by percent_contribuation desc limit 20;

-- internet logic below
-- SELECT 
--     c.name,
--     c.customer_id,
--     SUM(p.price * od.quantity) AS revenue,
--     
--     (SUM(p.price * od.quantity) 
--      / SUM(SUM(p.price * od.quantity)) OVER ()) * 100 
--      AS percent_contribution

-- FROM customers c
-- INNER JOIN orders o
--     ON c.customer_id = o.customer_id
-- INNER JOIN order_details od
--     ON o.order_id = od.order_id
-- INNER JOIN products p
--     ON od.product_id = p.product_id

-- GROUP BY c.name, c.customer_id
-- ORDER BY revenue DESC
-- LIMIT 20;

-- City-wise category preference.
-- SELECT 
--     customers.city,
--     group_concat(distinct products.category order by products.category separator ',') as categories
-- FROM customers
-- INNER JOIN orders 
--     ON customers.customer_id = orders.customer_id
-- INNER JOIN order_details 
--     ON orders.order_id = order_details.order_id
-- INNER JOIN products
--     ON order_details.product_id = products.product_id
-- GROUP BY customers.city;


