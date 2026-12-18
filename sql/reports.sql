--1
SELECT count (*) as active_products 
from products 
where is_active;

--2
SELECT payment_method, count (*) orders_count 
FROM orders 
GROUP BY payment_method;

--3
SELECT c.name, count (*) AS product_count 
from products p 
inner join categories c on p.category_id=c.category_id
group by c.name 
order by product_count desc;

--4
SELECT p.name 
FROM products p
JOIN inventory i on p.product_id= i.product_id
where i.quantity <i.min_quantity;

--5
SELECT c.first_name, c.last_name, o.order_id
FROM customers c
LEFT JOIN orders o on c.customer_id = o.customer_id
WHERE order_id IS NULL;

--6
SELECT p.name, oi.order_item_id
FROM products p 
LEFT JOIN order_items oi on p.product_id = oi.product_id 
WHERE order_item_id IS NULL;

--7
SELECT sum (unit_price * quantity) AS total_revenue 
FROM order_items oi 
JOIN orders o on oi.order_id = o.order_id
WHERE o.status <>'CANCELLED';

--8
SELECT o.order_id, SUM (oi.quantity * oi.unit_price) AS total_price
FROM orders o 
JOIN order_items oi on o.order_id = oi.order_id 
WHERE o.status <> 'Cancelled'
GROUP BY o.order_id
ORDER BY total_price DESC 
FETCH FIRST 3 ROWS ONLY;

--9
SELECT c.customer_id, c.first_name, c.last_name, SUM(oi.quantity * oi.unit_price) AS total_price, count (DISTINCT o.order_id) AS total_order
FROM customers c 
JOIN orders o on c.customer_id = o.customer_id 
JOIN order_items oi on o.order_id = oi.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_price DESC;

--10
SELECT c.name, SUM (oi.quantity * oi.unit_price) AS total_price
FROM categories c 
JOIN products p on c.category_id = p.category_id
JOIN order_items oi on p.product_id = oi.product_id 
JOIN orders o on o.order_id = oi.order_id 
WHERE o.status <> 'CANCELLED'
GROUP BY c.name
ORDER BY total_price DESC;

--11
SELECT parent.name AS Main_category, SUM (oi.quantity * oi.unit_price) AS total_price
FROM categories c 
JOIN categories parent on parent.category_id = c.parent_category_id
JOIN products p on c.category_id = p.category_id
JOIN order_items oi on p.product_id = oi.product_id 
JOIN orders o on o.order_id = oi.order_id 
WHERE o.status <> 'CANCELLED'
GROUP BY Main_category
ORDER BY total_price DESC;