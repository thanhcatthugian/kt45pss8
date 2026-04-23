drop database if exists BookStoreDB;
create database BookStoreDB;
use BookStoreDB;

create table category(
category_id int primary key auto_increment,
category_name varchar(100) not null,
description varchar(255)
);

create table books(
book_id int primary key auto_increment,
title varchar(150) not null,
status int default(1),
publish_date date,
price decimal(18,2),
category_id int,
foreign key(category_id) references category(category_id)
);

create table bookOrder(
order_id int primary key auto_increment,
customer_name varchar(50) not null,
book_id int,
foreign key(book_id) references books(book_id) on delete cascade,
order_date date default(current_date()),
delivery_date date 
);

alter table books
add column author_name varchar(100) not null;

alter table bookOrder
modify column customer_name varchar(200);

insert into category(category_name,description)
values
('IT & TeTech','Sách lập trình'),
('Business','Sách kinh doanh'),
('Novel','Tiểu thuyết');

insert into books(title,status,publish_date,price,category_id,author_name)
values
('Clean Code',1,'2020-05-10','500000',1,'Robert C.Martin'),
('Đắc Nhân Tâm',0,'2018-08-20','150000',2,'Dale Carnrnegie'),
('JavaScript Nâng cao',1,'2023-01-15','350000',1,'KyKyle Simpson'),
('Nhà Giả Kim',0,'2015-11-25','120000',3,'Paulo Coelho');

insert into bookOrder(order_id,customer_name,book_id,order_date,delivery_date)
values
(101,'Nguyen Hai Nam',1,'2025-01-10','2025-01-15'),
(102,'Tran Bao Ngoc ',3,'2025-02-05','2025-02-10'),
(103,'Le Hoang Yen',4,'2025-03-12',null);


update books
set price = price + 50000
where category_id = 1;

update bookOrder
set delivery_date = '2025-12-31'
where delivery_date is null;

delete from bookOrder where order_date < '2025-02-01';

select title,author_name,
case
when status  = 1 then 'Còn hàng'
else 'Hết hàng'
end as status_name
 from books ;
 
 select title, year(now()) - year(publish_date) as yearsOld
 from books;
 
 select b.title,b.price,c.category_name
 from books as b inner join category as c;
 
 select * from books
 order by price
 limit 2;
 
 select c.category_name, count(b.book_id) as amountOfBooks
 from books as b inner join category as c
 on c.category_id = b.category_id
 group by c.category_name
 having amountOfBooks >= 2;
 
 select title, price
 from books
 where price > (
 select avg(price)
 from books
 );
 
 select b.title, bo.customer_name
 from books as b inner join bookOrder as bo
 on b.book_id = bo.book_id
 where b.book_id in (
 select bo.book_id
 from bookOrder as bo
 where bo.book_id is not null
 );
 
 select c.category_name,b.title, b.price
 from books as b inner join category as c
 on c.category_id = b.category_id
where b.price = (
 select max(b2.price)
 from books as b2
 where b.category_id = b2.category_id
 );
 