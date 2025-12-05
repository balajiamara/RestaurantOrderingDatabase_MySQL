USE sql_restaurant;

INSERT INTO categories (name) VALUES
('Starters'),
('Mains'),
('Desserts'),
('Beverages');


INSERT INTO menu_items (name, description, price, category_id) VALUES
('Margherita Pizza', 'Classic cheese pizza', 299, 2),
('Veg Biryani', 'Aromatic basmati rice with spices', 249, 2),
('Chicken Burger', 'Grilled chicken patty with sauce', 199, 2),
('French Fries', 'Crispy salted fries', 95, 1),
('Brownie with Ice Cream', 'Warm brownie served with vanilla scoop', 299, 3),
('Cold Coffee', 'Iced coffee with cream', 149, 4);


INSERT INTO customers (full_name, email, phone) VALUES
('Balaji Amara', 'balaji@example.com', '+919876543210'),
('Nikhilesh', 'nikhil@example.com', '+919988776655'),
('Allu Ayaan', 'ayaan@example.com', '+919955443322');


INSERT INTO addresses (customer_id, line1, city, postal_code, is_default) VALUES
(1, '12 MG Road', 'Bengaluru', '560001', 1),
(2, '45 Jubilee Hills', 'Hyderabad', '500033', 1),
(3, '88 Anna Nagar', 'Chennai', '600040', 1);


INSERT INTO coupons (code, discount_percent, max_uses, expires_at) VALUES
('WELCOME10', 10, 1000, '2026-12-31'),
('FESTIVE20', 20, 500, '2026-01-15');


INSERT INTO orders (customer_id, address_id, order_type, subtotal, discount, tax, delivery_fee, total)
VALUES (1, 2, 'delivery', 394, 0, 20, 30, 444);

TRUNCATE TABLE orders;

-- 1) Temporarily disable safe-update checks for this session
SET @@SESSION.SQL_SAFE_UPDATES = 0;

-- 2) Start transaction and delete child rows first (order_items -> payments -> status)
START TRANSACTION;

DELETE FROM order_items;
DELETE FROM payments;
DELETE FROM order_status_history;

-- 3) Delete parent rows
DELETE FROM orders;

-- 4) Reset AUTO_INCREMENT counters (only safe because tables are now empty)
ALTER TABLE order_items AUTO_INCREMENT = 1;
ALTER TABLE payments AUTO_INCREMENT = 1;
ALTER TABLE order_status_history AUTO_INCREMENT = 1;
ALTER TABLE orders AUTO_INCREMENT = 1;

COMMIT;

-- 5) Re-enable safe-update mode for your session
SET @@SESSION.SQL_SAFE_UPDATES = 1;

-- 6) Quick sanity checks
SELECT COUNT(*) AS orders_count FROM orders;
SELECT COUNT(*) AS order_items_count FROM order_items;
SHOW TABLE STATUS WHERE Name = 'orders'\G;



INSERT INTO order_items (order_id, menu_item_id, qty, unit_price, total_price) VALUES
(1, 1, 1, 299, 299),
(1, 4, 1, 95, 95);


INSERT INTO payments (order_id, amount, method, status, paid_at)
VALUES (1, 444, 'online', 'completed', NOW());


INSERT INTO order_status_history (order_id, status, note) VALUES
(1, 'placed', 'Order received'),
(1, 'prepared', 'Being cooked'),
(1, 'out_for_delivery', 'With delivery partner');


-- order header
SELECT * FROM orders WHERE id = 1;

-- line items
SELECT * FROM order_items WHERE order_id = 1;

-- payments
SELECT * FROM payments WHERE order_id = 1;

-- status timeline
SELECT * FROM order_status_history WHERE order_id = 1 ORDER BY changed_at;


-- compute subtotal from order_items and update orders (example for order id = 1)
UPDATE orders
SET
  subtotal = (SELECT IFNULL(SUM(total_price),0) FROM order_items WHERE order_id = orders.id),
  tax = ROUND((SELECT IFNULL(SUM(total_price),0) FROM order_items WHERE order_id = orders.id) * 0.05), -- 5% tax example
  total = (SELECT IFNULL(SUM(total_price),0) FROM order_items WHERE order_id = orders.id)
          + ROUND((SELECT IFNULL(SUM(total_price),0) FROM order_items WHERE order_id = orders.id) * 0.05)
          + delivery_fee - discount
WHERE id = 1;




