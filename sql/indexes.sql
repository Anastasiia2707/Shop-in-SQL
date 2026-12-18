-- Indexes on foreign keys (used in JOINs)
CREATE INDEX orders_customer_id_ix     ON orders (customer_id);
CREATE INDEX order_items_order_id_ix   ON order_items (order_id);
CREATE INDEX order_items_product_id_ix ON order_items (product_id);
CREATE INDEX products_category_id_ix   ON products (category_id);
CREATE INDEX categories_parent_id_ix   ON categories (parent_category_id);

-- Index for filtering and grouping orders by date (monthly reports)
CREATE INDEX orders_order_date_ix      ON orders (order_date);