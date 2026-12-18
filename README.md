# Shop in SQL

Relational database for an online electronics shop, built in Oracle Database
running in Docker. The project covers data modeling, SQL queries,
sales reports and basic PL/SQL.

## Technologies

- Oracle Database Free (Docker image `gvenzl/oracle-free`)
- Oracle SQL Developer
- Oracle SQL Developer Data Modeler
- Git & GitHub

## Business rules

- A customer can place many orders.
- Each order belongs to exactly one customer.
- An order contains one or more order items.
- Products are grouped into categories; a category can have subcategories
  (e.g. Computers -> Laptops).
- Each product belongs to exactly one category and has a unique SKU code.
- A product can have a discount (0-100%).
- The price in an order item is saved at the moment of purchase
  (after discount), because the product price may change later.
- The shipping address is saved in the order, so old orders keep the
  address they were actually sent to, even if the customer moves.
- An order has a status: NEW, PAID, SHIPPED, DELIVERED or CANCELLED.
- Payment methods: CARD, BLIK, TRANSFER, CASH_ON_DELIVERY.
- Each product has one inventory record; stock quantity cannot be negative.
- Each product has its own minimum stock level used for restocking reports.
- Products are never deleted, only deactivated (`is_active = FALSE`),
  because they are referenced by past orders.
- The database stores only the personal data needed to process orders
  (no national ID numbers), following the GDPR data minimization principle.

## Data model

![ERD diagram](model/erd.png)

| Table | Columns |
|---|---|
| customers | customer_id, first_name, last_name, email, phone, street, building_num, apartment_num, postal_code, city |
| categories | category_id, name, parent_category_id |
| products | product_id, category_id, sku, name, description, price, discount_percent, is_active |
| inventory | inventory_id, product_id, quantity, min_quantity, updated_at |
| orders | order_id, customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city |
| order_items | order_item_id, order_id, product_id, quantity, unit_price |

Design notes:

- Primary keys are generated automatically (`GENERATED ALWAYS AS IDENTITY`).
- Data rules are enforced in the database with `CHECK` constraints
  (e.g. price > 0, discount between 0 and 100, allowed order statuses).
- `is_active` uses the native `BOOLEAN` type available since Oracle 23ai
  (older versions would use `CHAR(1)` with 'Y'/'N').
- Prices use `NUMBER(10,2)` instead of `FLOAT` to avoid rounding errors.

## How to run

1. Install Docker Desktop.
2. Clone this repository and open the project folder in a terminal.
3. Start the database:

   ```
   docker compose up -d
   ```

4. Wait until the logs show `DATABASE IS READY TO USE!`:

   ```
   docker logs -f sklep-oracle
   ```

5. Connect with SQL Developer:
   - Host: `localhost`
   - Port: `1522`
   - Service name: `FREEPDB1`
   - User: `shop` / Password: `Shop123`
6. Run the scripts in SQL Developer (F5 - Run Script), in this order:
   - `sql/ddl.sql` - creates tables and constraints
   - `sql/indexes.sql` - creates indexes
   - `sql/data.sql` - inserts sample data
   - `sql/views.sql` - creates views
   - `sql/plsql.sql` - trigger updating stock date, procedure changing order status
   - `sql/reports.sql` - sales and inventory reports (run queries one by one with Ctrl+Enter)

## Project structure

- `docker-compose.yml` - database configuration
- `model/` - Data Modeler project and ERD diagram
- `sql/ddl.sql` - tables, keys and constraints
- `sql/indexes.sql` - creates indexes
- `sql/data.sql` - sample data (categories, products, customers, 300 orders)
- `sql/views.sql` - creates views
- `sql/plsql.sql` - trigger updating stock date, procedure changing order status
- `sql/reports.sql` - sales and inventory reports (run queries one by one with Ctrl+Enter)

## Views

| View | Description |
|---|---|
| `v_order_summary` | One row per order: date, status, customer and order value |
| `v_sales_by_category` | Revenue per category (cancelled orders excluded) |
| `v_low_stock` | Products below their minimum stock level |

Example:

```sql
SELECT * FROM v_order_summary
WHERE status <> 'CANCELLED'
ORDER BY order_value DESC;
```

## PL/SQL

- `trg_inventory_updated_at` - trigger that automatically sets `updated_at` when stock changes
- `change_order_status` - procedure that changes the order status and raises an error if the order does not exist

```sql
EXEC change_order_status(12, 'SHIPPED');
```

## Example reports

All 11 reports are in `sql/reports.sql`. Cancelled orders are excluded from revenue.

### Customers who never placed an order (LEFT JOIN)

```sql
SELECT c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

| FIRST_NAME | LAST_NAME |
|---|---|
| Joanna | Woźniak |
| Paweł | Dąbrowski |

### Revenue and number of orders per customer (GROUP BY, 3 tables)

```sql
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(oi.quantity * oi.unit_price) AS total_spent,
       COUNT(DISTINCT o.order_id)       AS total_orders
FROM customers c
JOIN orders o       ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;
```

| CUSTOMER_ID | FIRST_NAME | LAST_NAME | TOTAL_SPENT | TOTAL_ORDERS |
|---|---|---|---|---|
| 6 | Michał | Lewandowski | 6705.00 | 2 |
| 1 | Anna | Kowalska | 6134.25 | 2 |
| 7 | Agnieszka | Zielińska | 6077.00 | 1 |
| 5 | Magdalena | Kamińska | 5597.10 | 1 |
| 2 | Piotr | Nowak | 5218.38 | 2 |
| 3 | Katarzyna | Wiśniewska | 4318.98 | 1 |
| 4 | Tomasz | Wójcik | 3108.13 | 1 |
| 8 | Krzysztof | Szymański | 499.00 | 1 |

### Revenue by main category (self join on categories)

```sql
SELECT parent.name AS main_category,
       SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM categories c
JOIN categories parent ON parent.category_id = c.parent_category_id
JOIN products p        ON c.category_id = p.category_id
JOIN order_items oi    ON p.product_id = oi.product_id
JOIN orders o          ON o.order_id = oi.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY parent.name
ORDER BY total_revenue DESC;
```

| MAIN_CATEGORY | TOTAL_REVENUE |
|---|---|
| Telefony | 21567.24 |
| Komputery | 12714.30 |
| Audio | 3376.30 |

## Roadmap

- [x] Docker environment setup
- [x] Business rules and data model
- [x] ERD diagram in Data Modeler
- [x] Tables and constraints (DDL)
- [x] Sample data
- [x] Sales reports (SQL queries)
- [x] Views, PL/SQL procedures and triggers
- [x] Indexes and query optimization
- [x] PL/SQL

## Possible improvements

- Discount codes for whole orders
- Case-insensitive unique e-mail addresses
- Multiple warehouses
- Customer product reviews
- Order returns
