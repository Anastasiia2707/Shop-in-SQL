INSERT INTO categories (name, parent_category_id) VALUES
    ('Komputery', NULL),   -- 1
    ('Telefony',  NULL),   -- 2
    ('Audio',     NULL);   -- 3
    
    INSERT INTO categories (name, parent_category_id) VALUES
    ('Laptopy',               1),   -- 4
    ('Akcesoria komputerowe', 1),   -- 5
    ('Smartfony',             2),   -- 6
    ('Etui i ładowarki',      2),   -- 7
    ('Słuchawki',             3),   -- 8
    ('Głośniki',              3);   -- 9
    
    INSERT INTO products (category_id, sku, name, description, price, discount_percent, is_active) VALUES
    (4, 'LAP-001', 'Lenovo IdeaPad Slim 5 14"', 'Laptop 16 GB RAM, SSD 512 GB',  3299.00,  0, TRUE),   -- 1
    (4, 'LAP-002', 'ASUS Vivobook 15',          'Laptop 8 GB RAM, SSD 512 GB',   2499.00, 10, TRUE),   -- 2
    (4, 'LAP-003', 'Apple MacBook Air 13" M3',  'Laptop 16 GB RAM, SSD 256 GB',  5499.00,  0, TRUE),   -- 3
    (5, 'ACC-001', 'Logitech MX Master 3S',     'Mysz bezprzewodowa',             449.00,  0, TRUE),   -- 4
    (5, 'ACC-002', 'Logitech K380',             'Klawiatura Bluetooth',           169.00,  0, TRUE),   -- 5
    (5, 'ACC-003', 'Hub USB-C 7w1',             'HDMI, USB-A, czytnik kart',      189.00, 20, TRUE),   -- 6
    (6, 'SMA-001', 'Samsung Galaxy A56',        'Smartfon 8/256 GB',             1799.00,  0, TRUE),   -- 7
    (6, 'SMA-002', 'Apple iPhone 16 128 GB',    'Smartfon 128 GB',               4199.00,  0, TRUE),   -- 8
    (6, 'SMA-003', 'Xiaomi Redmi Note 14',      'Smartfon 8/256 GB',              999.00, 10, TRUE),   -- 9
    (7, 'ETU-001', 'Etui Spigen do iPhone 16',  'Etui ochronne',                   59.99,  0, TRUE),   -- 10
    (7, 'LAD-001', 'Ładowarka USB-C 65W',       'Ładowarka GaN',                  129.00,  0, TRUE),   -- 11
    (8, 'SLU-001', 'Sony WH-1000XM5',           'Słuchawki z ANC',               1399.00, 15, TRUE),   -- 12
    (8, 'SLU-002', 'JBL Tune 520BT',            'Słuchawki Bluetooth',            199.00,  0, TRUE),   -- 13
    (9, 'GLO-001', 'JBL Flip 6',                'Głośnik wodoodporny',            499.00,  0, TRUE),   -- 14
    (9, 'GLO-002', 'Głośnik Bluetooth Mini',    'Mały głośnik przenośny',          89.00,  0, TRUE),   -- 15
    (6, 'SMA-004', 'Samsung Galaxy A54',        'Model wycofany ze sprzedaży',   1299.00,  0, FALSE);  -- 16
    
 INSERT INTO inventory (product_id, quantity, min_quantity) VALUES
    (1, 12, 3),
    (2,  1, 3),
    (3,  6, 3),
    (4, 15, 5),
    (5, 22, 5),
    (6,  3, 10),
    (7,  9, 3),
    (8,  4, 3),
    (9, 18, 5),
    (10, 8, 20),
    (11, 35, 20),
    (12, 5, 3),
    (13, 2, 5),
    (14, 11, 5),
    (15, 25, 10),
    (16, 0, 0);
    
    
    INSERT INTO customers (first_name, last_name, email, phone, street, building_num, apartment_num, postal_code, city) VALUES
    ('Anna',      'Kowalska',    'anna.kowalska@example.com',   '+48 501 234 567', 'ul. Długa',          '15',  '4',  '31-147', 'Kraków'),     -- 1
    ('Piotr',     'Nowak',       'piotr.nowak@example.com',     '+48 502 345 678', 'ul. Marszałkowska',  '102', '17', '00-017', 'Warszawa'),   -- 2
    ('Katarzyna', 'Wiśniewska',  'k.wisniewska@example.com',    NULL,              'ul. Piotrkowska',    '58',  NULL, '90-105', 'Łódź'),       -- 3
    ('Tomasz',    'Wójcik',      'tomasz.wojcik@example.com',   '+48 503 456 789', 'ul. Świdnicka',      '7A',  '2',  '50-066', 'Wrocław'),    -- 4
    ('Magdalena', 'Kamińska',    'magda.kaminska@example.com',  '+48 504 567 890', 'ul. Półwiejska',     '21',  '10', '61-885', 'Poznań'),     -- 5
    ('Michał',    'Lewandowski', 'm.lewandowski@example.com',   '+48 505 678 901', 'ul. Długi Targ',     '3',   NULL, '80-828', 'Gdańsk'),     -- 6
    ('Agnieszka', 'Zielińska',   'agnieszka.z@example.com',     NULL,              'ul. Mariacka',       '12',  '5',  '40-014', 'Katowice'),   -- 7
    ('Krzysztof', 'Szymański',   'k.szymanski@example.com',     '+48 506 789 012', 'ul. Lipowa',         '33',  '8',  '20-002', 'Lublin'),     -- 8
    ('Joanna',    'Woźniak',     'joanna.wozniak@example.com',  '+48 507 890 123', 'ul. Lipowa',         '9',   NULL, '15-424', 'Białystok'),  -- 9
    ('Paweł',     'Dąbrowski',   'pawel.dabrowski@example.com', '+48 508 901 234', 'ul. Gdańska',        '44',  '12', '85-005', 'Bydgoszcz');  -- 10
    
    -- Order 1: Anna Kowalska, 2026-01-12
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-01-12', 'DELIVERED', 'BLIK', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 1;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 5, 1, 169.00),
    (1, 9, 1, 899.10),
    (1, 4, 1, 449.00);

-- Order 2: Magdalena Kamińska, 2026-02-10
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-02-10', 'DELIVERED', 'CARD', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 5;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (2, 9, 1, 899.10),
    (2, 14, 1, 499.00),
    (2, 8, 1, 4199.00);

-- Order 3: Agnieszka Zielińska, 2026-03-11
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-03-11', 'DELIVERED', 'TRANSFER', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 7;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (3, 11, 1, 129.00),
    (3, 3, 1, 5499.00),
    (3, 4, 1, 449.00);

-- Order 4: Anna Kowalska, 2026-04-09
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-04-09', 'DELIVERED', 'CASH_ON_DELIVERY', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 1;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (4, 12, 1, 1189.15),
    (4, 1, 1, 3299.00),
    (4, 11, 1, 129.00);

-- Order 5: Tomasz Wójcik, 2026-05-08
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-05-08', 'CANCELLED', 'BLIK', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 4;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (5, 13, 1, 199.00),
    (5, 10, 2, 59.99);

-- Order 6: Krzysztof Szymański, 2026-06-06
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-06-06', 'DELIVERED', 'CARD', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 8;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (6, 14, 1, 499.00);

-- Order 7: Katarzyna Wiśniewska, 2026-07-05
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-07-05', 'DELIVERED', 'TRANSFER', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 3;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (7, 8, 1, 4199.00),
    (7, 10, 2, 59.99);

-- Order 8: Tomasz Wójcik, 2026-08-03
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-08-03', 'DELIVERED', 'CASH_ON_DELIVERY', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 4;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (8, 7, 1, 1799.00),
    (8, 12, 1, 1189.15),
    (8, 10, 2, 59.99);

-- Order 9: Piotr Nowak, 2026-09-01
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-09-01', 'DELIVERED', 'BLIK', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 2;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (9, 6, 1, 151.20),
    (9, 2, 1, 2249.10);

-- Order 10: Michał Lewandowski, 2026-09-30
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-09-30', 'DELIVERED', 'CARD', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 6;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (10, 8, 1, 4199.00),
    (10, 4, 1, 449.00);

-- Order 11: Michał Lewandowski, 2026-10-29
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-10-29', 'SHIPPED', 'TRANSFER', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 6;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (11, 11, 2, 129.00),
    (11, 7, 1, 1799.00);

-- Order 12: Piotr Nowak, 2026-11-27
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_street, shipping_building_num, shipping_apartment_num, shipping_postal_code, shipping_city)
SELECT customer_id, DATE '2026-11-27', 'NEW', 'CASH_ON_DELIVERY', street, building_num, apartment_num, postal_code, city FROM customers WHERE customer_id = 2;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (12, 9, 1, 899.10),
    (12, 7, 1, 1799.00),
    (12, 10, 2, 59.99);
COMMIT;

SELECT 'categories'  AS table_name, COUNT(*) AS row_count FROM categories  UNION ALL
SELECT 'products',    COUNT(*) FROM products    UNION ALL
SELECT 'inventory',   COUNT(*) FROM inventory   UNION ALL
SELECT 'customers',   COUNT(*) FROM customers   UNION ALL
SELECT 'orders',      COUNT(*) FROM orders      UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items;



