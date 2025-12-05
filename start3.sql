CREATE DATABASE Cinemas;

USE Cinemas;
CREATE TABLE cinema(
	movie_id INT NOT NULL,
    movie_title VARCHAR(20),
    rating DECIMAL(2,2),
    budget BIGINT ,
    collections BIGINT 
);

SHOW TABLES;
SHOW DATABASES;
DESCRIBE Cinema;
ALTER TABLE Cinema
ADD PRIMARY KEY (movie_id);

ALTER TABLE Cinema
ADD director_id INT;

ALTER TABLE Cinema
DROP budget;

ALTER TABLE Cinema
ADD release_date DATE;

COMMENT 'MY MOVIES TABLE' ON TABLE Cinema;

ALTER TABLE Cinema COMMENT = 'MY MOVIES TABLE';
SHOW TABLE STATUS LIKE 'Cinema';


RENAME TABLE Cinema TO Moviess;

SHOW TABLES;

SELECT * FROM Moviess;

TRUNCATE TABLE MOVIESS;

SHOW TABLES;
SHOW DATABASES;
USE Cinemas;
DESCRIBE 

ALTER TABLE MOVIESS MODIFY RATING DECIMAL(4,2);
INSERT INTO moviess (movie_id, movie_title, rating, collections, director_id, release_date)
VALUES ('1', 'PUSHPA-2', '9.5', '18710000000', '2', '2024-12-05');

INSERT INTO moviess (movie_id, movie_title, rating, collections, director_id, release_date)
VALUES 
('2', 'PUSHPA', '9.7', '3710000000', '2', '2021-12-17'),
('3', 'S/O SATYAMURTHI', '9.4', '1710000000', '3', '2015-05-09'),
('4', 'ALA VAIKUNTHAPURAM', '9.6', '2610000000', '3', '2020-01-12'),
('5', 'AA22', '9.9', '23710000000', '2', '2027-01-17');

DESCRIBE TABLE moviess;

SELECT * FROM MOVIESS;

SELECT movie_id FROM MOVIESS WHERE movie_title='aa22';

UPDATE moviess
SET director_id=1
WHERE movie_id='5';

SELECT * FROM moviess;

CREATE TABLE directors(
	director_id INT ,
    movie_title VARCHAR(20)
);

ALTER TABLE directors
ADD COLUMN director_name VARCHAR(10);

show tables;

describe table directors;

select * from directors;

