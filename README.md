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
- Products are never deleted, only deactivated (`is_active = 'N'`),
  because they are referenced by past orders.
- The database stores only the personal data needed to process orders
  (no national ID numbers), following the GDPR data minimization principle.

## Data model

customers (customer_id, first_name, last_name, email, phone, street, building_num, apartment_num, postal_code, city)
categories (category_id, name, parent_category_id)
products (product_id, category_id, sku, name, description, price, discount_percent, is_active)
inventory (inventory_id, product_id, quantity, min_quantity, updated_at)
orders (order_id, customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
order_items (order_item_id, order_id, product_id, quantity, unit_price)

ERD diagram: *in progress*

## How to run

1. Install Docker Desktop.
2. Clone this repository and open the project folder in a terminal.
3. Start the database:
   docker compose up -d
4. Wait until the logs show `DATABASE IS READY TO USE!`:
   docker logs -f sklep-oracle
5. Connect with SQL Developer:
   - Host: localhost
   - Port: 1522
   - Service name: FREEPDB1
   - User: shop / Password: Shop123

## Project structure

- `docker-compose.yml` - database configuration
- `model/` - Data Modeler project and ERD diagram
- `sql/` - SQL scripts (tables, data, views, PL/SQL, queries)

## Roadmap

- [x] Docker environment setup
- [x] Business rules and data model
- [ ] ERD diagram in Data Modeler
- [ ] Tables and constraints (DDL)
- [ ] Sample data
- [ ] Sales reports (SQL queries)
- [ ] Views, PL/SQL procedures and triggers
- [ ] Indexes and query optimization

## Possible improvements

- Discount codes for whole orders
- Multiple warehouses
- Customer product reviews
- Order returns
