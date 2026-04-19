create database supermarket;
use supermarket;

create table PRODUCTS(
productID int primary key,
productname varchar(100),
category varchar(50),
originalPrice decimal(18,2)


);

insert into PRODUCTS(productID,productName,category,originalPrice)
values
(1, 'iphone15', 'electronics', 20000000),
(2, 'samsung refrigerator', 'electronics', 15000000),
(3, 'water spinach', 'food', 10000),
(4, 'filtered fresh milk 4', 'food', 28000);


update PRODUCTS
set originalPrice = originalPrice * 0.9
where category = 'electronics';


