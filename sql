create database auto_33
go
use auto_33
go

begin transaction 
begin try
create table cars(car_ID int primary key,
model varchar(40),
producer varchar(40),
[year] int,
price decimal(10,2),
quant_in_stock int check (quant_in_stock >=0)
)

create table customers(customer_id int primary key,
fname varchar(50),
lname varchar(50),
phone nchar(9),
adress varchar(60)
)
create table sales(sales_id int primary key,
car_id int foreign key references cars(car_ID),
customer_id int foreign key references customers(customer_id),
date_of_sale datetime default getdate(),
saleprice decimal(10,2),
quantity_sold int
)
commit transaction
print 'wow_11'
end try
begin catch
rollback transaction
print 'error'
end catch



create trigger trg_updatestock
on sales
after insert
as 
begin
update cars
set quant_in_stock = quant_in_stock - inserted.quantity_sold
from cars inner join inserted on cars.car_ID =inserted.car_ID
end

create procedure 
proc_1 as
begin
insert into cars 
values(1234,'fiesta','ford',2013,11111111.00,14),
       (1235,'camaro','chevrolet',2016,11111122.00,13),
	   (1236,'720s','mclaren',2019,1111133.00,12),
	   (1234,'m3','bmw',2013,11111111.00,10)
end

create procedure proc_2 as
begin
       insert into sales
	   values  (11223,'levan','khocholava',599111213,'fsavelas 50'),
               (12334,'veronica','gigauri',599111214,'varketili'),
	           (13445,'guga','gularidze',599111219,'weretelis 35')
end

create procedure proc_3 as 
begin
insert into sales(car_id,customer_id,saleprice,quantity_sold)
values (77777,1234,11111111.00,12),
       (55555,1235,1111133.00,7)
end

exec proc_1
exec proc_2
exec proc_3
