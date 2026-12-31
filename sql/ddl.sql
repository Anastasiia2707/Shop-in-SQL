DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
Customer_id INTEGER GENERATED ALWAYS AS IDENTITY,
First_name VARCHAR2(30 CHAR) NOT NULL,
Last_name VARCHAR2(40 CHAR) NOT NULL,
Email VARCHAR2(60 CHAR) NOT NULL,
Phone VARCHAR2(20 CHAR),
Street VARCHAR2(60 CHAR) NOT NULL,
Building_num VARCHAR2(10 CHAR) NOT NULL,
Apartment_num VARCHAR2(10 CHAR),
Postal_code VARCHAR2(10 CHAR) NOT NULL, 
City VARCHAR2(50 CHAR) NOT NULL,
CONSTRAINT customers_pk PRIMARY KEY (Customer_id),
CONSTRAINT customers_Email_un UNIQUE (Email),
CONSTRAINT customers_Email_ck CHECK (Email LIKE '%_@_%._%')
);

CREATE TABLE categories (
    category_id         INTEGER GENERATED ALWAYS AS IDENTITY,
    name                VARCHAR2(50 CHAR) NOT NULL,
    parent_category_id  INTEGER,
    CONSTRAINT categories_pk      PRIMARY KEY (category_id),
    CONSTRAINT categories_name_un UNIQUE (name),
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);


CREATE TABLE products (
    product_id        INTEGER GENERATED ALWAYS AS IDENTITY,
    category_id       INTEGER            NOT NULL,
    sku               VARCHAR2(20 CHAR)  NOT NULL,
    name              VARCHAR2(50 CHAR) NOT NULL,
    description       VARCHAR2(250 CHAR),
    price             NUMBER(10,2)       NOT NULL,
    discount_percent  INTEGER DEFAULT 0     NOT NULL,
    is_active         BOOLEAN DEFAULT TRUE  NOT NULL,
    CONSTRAINT products_pk          PRIMARY KEY (product_id),
    CONSTRAINT products_sku_un      UNIQUE (sku),
    CONSTRAINT products_price_ck    CHECK (price > 0),
    CONSTRAINT products_discount_ck CHECK (discount_percent BETWEEN 0 AND 100),
    CONSTRAINT products_categories_fk
        FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE inventory (
    inventory_id  INTEGER GENERATED ALWAYS AS IDENTITY,
    product_id    INTEGER                 NOT NULL,
    quantity      INTEGER DEFAULT 0       NOT NULL,
    min_quantity  INTEGER DEFAULT 5       NOT NULL,
    updated_at    DATE    DEFAULT SYSDATE NOT NULL,
    CONSTRAINT inventory_pk            PRIMARY KEY (inventory_id),
    CONSTRAINT inventory_product_id_un UNIQUE (product_id),
    CONSTRAINT inventory_quantity_ck   CHECK (quantity >= 0),
    CONSTRAINT inventory_min_qty_ck    CHECK (min_quantity >= 0),
    CONSTRAINT inventory_products_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE orders (
    order_id                INTEGER GENERATED ALWAYS AS IDENTITY,
    customer_id             INTEGER                         NOT NULL,
    order_date              DATE              DEFAULT SYSDATE NOT NULL,
    status                  VARCHAR2(20 CHAR) DEFAULT 'NEW'   NOT NULL,
    payment_method          VARCHAR2(20 CHAR)               NOT NULL,
    shipping_street         VARCHAR2(60 CHAR)              NOT NULL,
    shipping_building_num   VARCHAR2(10 CHAR)               NOT NULL,
    shipping_apartment_num  VARCHAR2(10 CHAR),
    shipping_postal_code    VARCHAR2(10 CHAR)               NOT NULL,
    shipping_city           VARCHAR2(50 CHAR)               NOT NULL,
    CONSTRAINT orders_pk        PRIMARY KEY (order_id),
    CONSTRAINT orders_status_ck CHECK (status IN
        ('NEW', 'PAID', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    CONSTRAINT orders_payment_ck CHECK (payment_method IN
        ('CARD', 'BLIK', 'TRANSFER', 'CASH_ON_DELIVERY')),
    CONSTRAINT orders_customers_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_item_id  INTEGER GENERATED ALWAYS AS IDENTITY,
    order_id       INTEGER      NOT NULL,
    product_id     INTEGER      NOT NULL,
    quantity       INTEGER      NOT NULL,
    unit_price     NUMBER(10,2) NOT NULL,
    CONSTRAINT order_items_pk          PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_quantity_ck CHECK (quantity > 0),
    CONSTRAINT order_items_price_ck    CHECK (unit_price > 0),
    CONSTRAINT order_items_orders_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT order_items_products_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id)
);

select table_name 
from user_tables 
order by table_name;


