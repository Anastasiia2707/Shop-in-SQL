CREATE OR REPLACE VIEW v_low_stock AS
SELECT p.name, i.quantity, i.min_quantity
FROM inventory i
JOIN products p ON p.product_id = i.product_id
WHERE i.quantity < i.min_quantity;

SELECT * FROM v_low_stock;

CREATE OR REPLACE VIEW v_order_summary AS
SELECT o.order_id, o.order_date, o.status, c.first_name, c.last_name, SUM (oi.quantity * oi.unit_price) AS order_value
FROM order_items oi 
JOIN orders o on o.order_id = oi.order_id 
JOIN customers c on c.customer_id = o.customer_id
GROUP BY o.order_id, o.order_date, o.status, c.first_name, c.last_name;

SELECT * FROM v_order_summary ORDER BY order_id;

CREATE OR REPLACE VIEW v_sales_by_category AS
SELECT c.name, SUM (oi.quantity * oi.unit_price) AS total_price
FROM categories c 
JOIN products p on c.category_id = p.category_id
JOIN order_items oi on p.product_id = oi.product_id 
JOIN orders o on o.order_id = oi.order_id 
WHERE o.status <> 'CANCELLED'
GROUP BY c.name;

SELECT * FROM v_sales_by_category ORDER BY total_price DESC;

