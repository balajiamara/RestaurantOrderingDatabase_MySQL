
use practice_aug;
show tables;
select * from student;
insert into student values('216Q1A4301','SRINU',97,7.5),('226Q5A4302','SATISH',95,7.7),('216Q1A43A0','NARASIMHA', 95, 8.3);

create table fruits(id int, name varchar(15), colour varchar(10), weight decimal(6,3), citrus_fruit  boolean);
insert into fruits values(1,'Apple','Red',50.23,FALSE),
(2,'Orange','Orange',30.23,TRUE),
(3,'Grape','Black',60.23,FALSE);

select * from fruits;


create table clothes(id int, product_name varchar(50), brand varchar(20), size varchar(5), price decimal(8,2), in_stock boolean);
alter table clothes
add column (added_on date);

insert into clothes values(1, 'T-Shirt', 'GAP', 'M', 4399.99, TRUE, '2025-08-07'),
(2, 'Pant', 'Levis', '32', 2399.99, TRUE, '2025-07-08'),
(3, 'Shirt', 'Rare Rabbit', 'M', 2299.99, FALSE, '2025-08-05'),
(4, 'Shirt', 'ARMANI EXCHANGE', 'M', 8399.99, TRUE, '2025-08-07');