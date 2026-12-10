/*

NorthwindDW

Dimensions:

1)DimEmployee:  EmployeeKey , EmployeeID , FirstName , LastName  -- All Fixed Attributes
                identity (PK)
				   SK           BK

SELECT EmployeeID , FirstName , LastName
FROM Northwind.dbo.Employees

2)DimCustomer:  CustomerKey , CustomerID , CompanyName , Country , Current_Country ,StartDate , EndDate 
                    SK           BK          Type 0        Type2       Type1

Please handle the inferred record for DimCustomer in Incremental Load package
   and handle finding the Correct SK based on OrderDate for Initial Load

3) DimSupplier:  SupplierKey , SupplierID , CompanyName , Country
                 SK             BK          Type 0         Type 1

DimSupplier <----------- DimProduct <---------- FactSale

4)DimProduct:



SELECT P.ProductID , P.ProductName , C.CategoryID , C.CategoryName , CASE P.Discontinued
                       Type0              Type 1     Type 1                 WHEN 0 THEN 'Active'
																			ELSE 'Unactive'
                                                                      END AS [Status] , DS.SupplierSK
																	         Type 1        Type 2
FROM Products P INNER JOIN Categories C
   ON P.CategoryID = C.CategoryID
   INNER JOIN DimSuppliers DS
      ON P.SupplierID = DS.SupplierID



5) DimShipper:   ShipperKey , ShipperID , ComapnyName
                    SK          BK          Type 0


6) DimDate: DateKey, DisplayDate , Year , Quarter , MonthID , MonthName , DOW_ID , DOW_Name , DayOfYear --, WeekNo
     1996 - 1998
	 1990 - 2040


6) ShamsiDimDate: DateKey, DisplayDate , Year , SeasonID ,Season , MonthID , MonthName , DOW_ID , DOW_Name , DayOfYear , WeekNo , Miladi
     1996 - 1998
	 1990 - 2040

	 */
