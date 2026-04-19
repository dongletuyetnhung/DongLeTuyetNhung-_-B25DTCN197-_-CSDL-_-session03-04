create database Customers_table;
use customers_table;

create table CUSTOMERS(
customersID int primary key auto_increment,
fullname varchar(100) not null,
email varchar (100) unique,
city varchar (50),
lastPurchaseDate date,
Status varchar (20),
gender varchar(10),
DateOfBirth date,
points int,
address varchar(255)
) engine=InnoDB default charset = utf8mb4;

insert into CUSTOMERS( fullname , email, city, lastPurchaseDate, Status)
values
( 'Nguyễn Văn A' , 'anv@gmail.com', 'Hà Nội' , '2025-05-20', 'Active'), 
('Trần Thị B' , 'btt@gmail.com', 'Hà Nội' , '2026-02-10' , 'Active' ),
( 'Lê Văn C', NULL, 'Hà Nội' , '2025-01-15' , 'Active' ), 
( 'Phạm Minh D' , 'dpm@gmail.com', 'Hà Nội' , '2024-12-01' , 'Locked' ) , 
( 'Hoàng An E', 'eha@gmail.com' , 'TP HCM' , '2025-03-01' , 'Active' );

select fullname, email
 from CUSTOMERS
where city = 'Hà Nội'
and lastPurchaseDate < '2025-10-01'
and email is not null
and Status = 'active';