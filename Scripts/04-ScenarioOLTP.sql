
--OLTP
USE Northwind


-------Inferred Record

--1)ETL Dimension

--2)
insert into Customers(CustomerID,CompanyName,City,Country)
values(N'FACDO','FaraTarAzDanesh','Tehran','Iran')


--3)
insert into Orders (CustomerID,EmployeeID,OrderDate,ShipVia,Freight)
values(N'FACDO',6,Getdate(),1,1111)

insert into [Order Details] (OrderID,ProductID,UnitPrice,Quantity,Discount)
values(11088,1,1111,111,0.1)





-------Historical Attribute

update Customers
set Country=N'Iran'
where CustomerID=N'ALFKI'

insert into Orders (CustomerID,EmployeeID,OrderDate,ShipVia,Freight)
values(N'ALFKI',6,Getdate(),2,2222)

insert into [Order Details] (OrderID,ProductID,UnitPrice,Quantity,Discount)
values(11088,2,2222,222,0.2)
