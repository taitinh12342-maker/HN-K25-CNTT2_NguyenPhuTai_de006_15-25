create database library_management;
use library_management;
create table Users (
    user_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) unique not null ,
    phone varchar(15) unique not null
);
create table Categories (
    category_id varchar(5) primary key,
    category_name varchar(100) unique not null
);
create table Books (
    book_id varchar(5) primary key,
    title varchar(100) unique not null,
    category_id varchar(5) not null,
    price DECIMAL(10,2) not null,
    stock int not null,
    
    foreign key (category_id) references Categories(category_id)
);
create table Borrows (
    borrow_id int auto_increment primary key,
    user_id varchar(5) not null,
    book_id varchar(5) not null,
    borrow_date date not null,
    status varchar(20) not null,

    foreign key (user_id) references Users(user_id),
    foreign key (book_id) references Books(book_id)
);
insert into Users VALUES
('U01','Nguyễn Văn An','a@m.com','0912345678'),
('U02','Trần Thị Bích','b@m.com','0923456789'),
('U03','Lê Hoàng Minh','mi@m.com','0934567890'),
('U04','Phạm Thu Hà','h@m.com','0945678901'),
('U05','Võ Quốc Huy','hu@gmail.com','0956789012');

insert into Categories value
('C01','IT'),
('C02','Literature'),
('C03','Science'),
('C04','History');
insert into Books value
('B01','Clean Code','C01',250000.00,10),
('B02','Design Pattern','C01',300000.00,5),
('B03','Tat Den','C02',50000.00,20),
('B04','Universe','C03',150000.00,8),
('B05','Sapiens','C04',200000.00,15);
insert into Borrows (borrow_id,user_id,book_id,borrow_date,status) value
(1,'U01','B01','2025-10-01','Borrowing'),
(2,'U02','B03','2025-10-02','Returned'),
(3,'U01','B02','2025-10-03','Returned'),
(4,'U04','B05','2025-10-04','Lost'),
(5,'U05','B01','2025-10-05','Borrowing');
update Books
set stock = stock + 10,
    price = price * 1.05
where title = 'sapiens';

update Users
set phone = '0999999999'
where user_id = 'U03';

delete from Borrows
where status = 'returned'
and borrow_date < '2025-10-03';

select book_id, title, price
from Books
where price between 100000 and 250000
and stock > 0;

select full_name, email
from Users
where full_name like 'nguyen%';

select borrow_id, user_id, borrow_date
from Borrows
order by  borrow_date desc;

select * from Books
order by price desc
limit 3;

select title, stock
from Books
limit 2, 2;

