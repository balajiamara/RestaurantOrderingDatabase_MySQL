SELECT * FROM practice_aug.orders;

create table products(qty int,prod varchar(10));
drop table orderrs;
CREATE TABLE orderrs (
    prod VARCHAR(10),
    qty INT,
    msg VARCHAR(50)
);


insert into products values(10, 'mobiles');
drop trigger reduce_stock;
DELIMITER $$

CREATE TRIGGER reduce_stock
before INSERT ON orderrs
FOR EACH ROW
BEGIN
    -- Reduce stock
    UPDATE products
    SET qty = qty - NEW.qty
    WHERE prod = NEW.prod;

    -- Check if stock goes negative
    IF (SELECT qty FROM products WHERE prod = NEW.prod) < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '❌ Not enough stock available';
    END IF;
END$$

DELIMITER ;
ALTER TABLE products ADD PRIMARY KEY (prod);

insert into orderrs(prod,qty) values('mobiles',9);

select * from orderrs;

select * from products;


DELIMITER $$

CREATE TRIGGER reduced_stock
after INSERT ON orderrs
FOR EACH ROW
BEGIN
    -- Reduce stock
    UPDATE products
    SET qty = qty - NEW.qty
    WHERE prod = NEW.prod;

    -- Check if stock goes negative
    IF (SELECT qty FROM products WHERE prod = NEW.prod) < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = '❌ Not enough stock available';
    END IF;
END$$

DELIMITER ;


select * from products;
select * from orderrs;

update products set qty=7 where prod='mobiles';

alter table orderrs rename column qty to oqty;
alter table orderrs rename column prod to oprod;

delimiter //
create trigger qty_check
before insert on orderrs for each row
begin
set @avl_qty=0;
select qty into @avl_qty from products where prod=new.oprod;
if @avl_qty>=new.oqty then
update products set qty=qty-new.oqty where prod=new.oprod;
else
signal sqlstate '45000'
set message_text='avl qty less than ordered qty!!';
end if;
end //

delimiter ;


insert into orderrs values(5,'mobiles');

show triggers;