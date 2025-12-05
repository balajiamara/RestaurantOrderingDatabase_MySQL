show database;
create table movies (
 movie_id int auto_increment primary key,
 movie_name varchar(50) not null,
 genre varchar(19) not null,
 rating decimal(3,1) not null
);
insert into movies (movie_name, genre, rating) values
('pushppa', 'smuggling', 9.5),
('pushpa', 'smuggling', 9.5);

show tables;
select * from movies;
select * from movies
where rating=8.5;

show databases;
create table works (
  id int not null,
  name_ varchar(50) not null,
  time_ time not null,
  date_ date not null
);

DESCRIBE TABLE movies;