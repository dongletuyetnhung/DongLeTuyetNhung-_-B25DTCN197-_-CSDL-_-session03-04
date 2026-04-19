create database post;
use post;
 create table SHIPPERS(
 shippersID int primary key,
 shippersName varchar(255),
 phone varchar(20) not null
 );
 insert into SHIPPERS ( shippersName,phone)
 values
 ('giao hàng nhanh', '0901234567'),
 ('viettel Post');