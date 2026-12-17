\# Shop in SQL



Relational database for an online electronics shop, built in Oracle Database

running in Docker. The project covers data modeling, SQL queries,

sales reports and basic PL/SQL.



\## Technologies



\- Oracle Database Free (Docker image `gvenzl/oracle-free`)

\- Oracle SQL Developer

\- Oracle SQL Developer Data Modeler

\- Git \& GitHub



\## Business rules



\- A customer can place many orders.

\- Each order belongs to exactly one customer.

\- An order contains one or more order items.

\- Products are grouped into categories; a category can have subcategories

&#x20; (e.g. Computers -> Laptops).

\- Each product belongs to exactly one category and has a unique SKU code.

\- A product can have a discount (0-100%).

\- The price in an order item is saved at the moment of purchase

&#x20; (after discount), because the product price may change later.

\- The shipping address is saved in the order, so old orders keep the

&#x20; address they were actually sent to, even if the customer moves.

\- An order has a status: NEW, PAID, SHIPPED, DELIVERED or CANCELLED.

\- Payment methods: CARD, BLIK, TRANSFER, CASH\_ON\_DELIVERY.

\- Each product has one inventory record; stock quantity cannot be negative.

\- Each product has its own minimum stock level used for restocking reports.

\- Products are never deleted, only deactivated (`is\_active = 'N'`),

&#x20; because they are referenced by past orders.

\- The database stores only the personal data needed to process orders

&#x20; (no national ID numbers), following the GDPR data minimization principle.



\## Data model



customers (customer\_id, first\_name, last\_name, email, phone, street, building\_no, apartment\_no, postal\_code, city)

categories (category\_id, name, parent\_category\_id)

products (product\_id, category\_id, sku, name, description, price, discount\_percent, is\_active)

inventory (inventory\_id, product\_id, quantity, min\_quantity, updated\_at)

orders (order\_id, customer\_id, order\_date, status, payment\_method, shipping\_street, shipping\_building\_no, shipping\_apartment\_no, shipping\_postal\_code, shipping\_city)

order\_items (order\_item\_id, order\_id, product\_id, quantity, unit\_price)



!\[ERD diagram](model/erd.png)



\## How to run



1\. Install Docker Desktop.

2\. Clone this repository and open the project folder in a terminal.

3\. Start the database:

&#x20;  docker compose up -d

4\. Wait until the logs show `DATABASE IS READY TO USE!`:

&#x20;  docker logs -f sklep-oracle

5\. Connect with SQL Developer:

&#x20;  - Host: localhost

&#x20;  - Port: 1522

&#x20;  - Service name: FREEPDB1

&#x20;  - User: shop / Password: Shop123



\## Project structure



\- `docker-compose.yml` - database configuration

\- `model/` - Data Modeler project and ERD diagram

\- `sql/` - SQL scripts (tables, data, views, PL/SQL, queries)



\## Roadmap



\- \[x] Docker environment setup

\- \[x] Business rules and data model

\- \[ ] ERD diagram in Data Modeler

\- \[ ] Tables and constraints (DDL)

\- \[ ] Sample data

\- \[ ] Sales reports (SQL queries)

\- \[ ] Views, PL/SQL procedures and triggers

\- \[ ] Indexes and query optimization



\## Possible improvements



\- Discount codes for whole orders

\- Multiple warehouses

\- Customer product reviews

\- Order returns

