SELECT id, subtotal, discount, tax, delivery_fee, total FROM orders WHERE id = 1;



SELECT o.id AS order_id, o.order_type, o.table_number, o.subtotal, o.tax, o.delivery_fee, o.total,
       c.full_name, c.email,
       oi.id AS order_item_id, mi.name AS item_name, oi.qty, oi.unit_price, oi.total_price
FROM orders o
LEFT JOIN customers c ON c.id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.id
LEFT JOIN menu_items mi ON mi.id = oi.menu_item_id
WHERE o.id = 1
ORDER BY oi.id;
