create database fashionShop;
use fashionShop;

create table PRODUCTS(
productID varchar(5) primary key,
productName varchar (50) not null,
size varchar (5),
price int 

);

insert into PRODUCTS
values
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000);

update PRODUCTS
set price = 400000
where productID = 'P02';

update PRODUCTS
set price = price * 1.1
where PRODUCTS;

delete from PRODUCTS
where productID = 'P03';

select productName,size
from PRODUCTS
where price > 300000;