--- Test Inferred Record

USE Northwind
Go

-------
insert into Customers(CustomerID,CompanyName,City,Country)
values(N'FACDO','FaraTarAzDanesh','Tehran','Iran')

insert into Orders (CustomerID,EmployeeID,OrderDate,ShipVia,Freight)
values(N'FACDO',6,Getdate(),1,1111)

insert into [Order Details] (OrderID,ProductID,UnitPrice,Quantity,Discount)
values(11078,1,1111,111,0.1)

