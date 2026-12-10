---- Test Historical Attribiute
--- Dim Customer , Customer in OLTP
Use Northwind
Go

update Customers
set Country=N'Iran'  
where CustomerID=N'ALFKI'

update Customers
set City= 'Tehran' 
where CustomerID=N'ALFKI'

