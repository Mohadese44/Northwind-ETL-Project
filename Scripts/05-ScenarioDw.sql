
--DW
USE NorthwindDw

select * from Dim_Customer
WHERE CustomerID=N'FACDO'



select * from Dim_Customer
WHERE CustomerID=N'ALFKI'


  SELECT *
  FROM [NorthwindDw].[dbo].[FactSales]
  WHERE CustomerKey in (SELECT CustomerKey
                        FROM [NorthwindDw].[dbo].[Dim_Customer]
                        WHERE CustomerID=N'ALFKI')

