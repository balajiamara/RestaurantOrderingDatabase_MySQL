USE SEPT

DELIMITER //
CREATE PROCEDURE GetStoreByID(IN sid INT)
BEGIN
    SELECT * FROM stores
    WHERE store_id = sid;
END //
DELIMITER ;

CALL GetStoreByID(101);


DELIMITER //
CREATE PROCEDURE TotalRentByCategory(IN cat VARCHAR(50))
BEGIN
    SELECT category, SUM(monthly_rent) AS total_rent
    FROM stores
    WHERE category = cat
    GROUP BY category;
END //
DELIMITER ;

CALL TotalRentByCategory('Fashion');


DELIMITER //
CREATE PROCEDURE TopStoresByCategory(IN cat VARCHAR(50), IN top_n INT)
BEGIN
    SELECT store_id, outlet_name, floor, monthly_rent, open_date, category
    FROM stores
    WHERE category = cat
    ORDER BY monthly_rent DESC
    LIMIT top_n;
END //
DELIMITER ;

CALL TopStoresByCategory('Fashion', 3);

-- VIEWING STORED PROCEDURES
SHOW PROCEDURE STATUS WHERE Db = DATABASE();


-- DROPPING STORED PROCEDURES
DROP PROCEDURE IF EXISTS GetStoreByID;



DELIMITER //
CREATE TRIGGER AfterStoreInsert
AFTER INSERT ON stores
FOR EACH ROW
BEGIN
    INSERT INTO store_audit(store_id, action, action_date)
    VALUES (NEW.store_id, 'INSERT', NOW());
END //
DELIMITER ;




CREATE TABLE store_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    store_id INT,
    action VARCHAR(50),
    action_date DATETIME
);

-- TRIGGERS
DELIMITER //
CREATE TRIGGER AfterStoreInsert
AFTER INSERT ON stores
FOR EACH ROW
BEGIN
    INSERT INTO store_audit(store_id, action, action_date)
    VALUES (NEW.store_id, 'INSERT', NOW());
END //
DELIMITER ;

INSERT INTO stores(store_id, company_id, outlet_name, floor, monthly_rent, open_date, category)
VALUES (501, 7, 'Starbucks', 3, 120000, '2025-09-22', 'Food');

SELECT * FROM store_audit;

SET SQL_SAFE_UPDATES = 0;



-- UPDATE WITH BEFORE
DELIMITER //
CREATE TRIGGER BeforeRentUpdate
BEFORE UPDATE ON stores
FOR EACH ROW
BEGIN
    IF NEW.monthly_rent < 50000 THEN
        SET NEW.monthly_rent = 50000;
    END IF;
END //
DELIMITER ;

UPDATE stores
SET monthly_rent = 40000
WHERE store_id = 101;

select * from stores where store_id=001;


-- DELETE WITH BEFORE
DELIMITER //
CREATE TRIGGER BeforeStoreDelete
BEFORE DELETE ON stores
FOR EACH ROW
BEGIN
    IF OLD.monthly_rent > 200000 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot delete high-rent store';
    END IF;
END //
DELIMITER ;

DELETE FROM stores
WHERE store_id = 001;


-- Show All Trigger
SHOW TRIGGERS;

-- DROP TRIGGER	
DROP TRIGGER IF EXISTS BeforeRentUpdate;








