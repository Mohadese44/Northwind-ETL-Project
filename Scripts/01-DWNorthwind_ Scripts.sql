
/*
Project ETL Northwind

Shiva Amooghli
*/

CREATE Database Northwind_Dw
GO

--Dimensions

--[Dim_Customer]  Historical
CREATE TABLE [dbo].[Dim_Customer](
	[CustomerKey] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL,
	[CustomerID] [nchar](5) NOT NULL,  --0
	[CompanyName] [nvarchar](40) NOT NULL,--0
	[Country] [nvarchar](15) NOT NULL,---2
	[Current_Country] [nvarchar](15) NOT NULL, ---1
	[StartDate] [date] NOT NULL,
	[EndDate] [date] NULL)
GO

--[Dim_Employees]  fixed
	CREATE TABLE [dbo].[Dim_Employees](
	[EmployeeKey] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL,
	[EmployeeID] [int] NOT NULL,
	[FirstName] [nvarchar](10) NOT NULL,
	[LastName] [nvarchar](20) NOT NULL)
GO

--[Dim_Shipper]  fixed
	CREATE TABLE [dbo].[Dim_Shipper](
	[ShipperKey] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL,
	[ShipperID] [int] NOT NULL,
	[CompanyName] [nvarchar](40) NOT NULL)
GO

--[Dim_Supplier]  1 fixed , 1changing
/*
چون ایدی هم اینتجر هستش هم هیستوریکال نداریم میتونیم از 
ایدی به عنوان SK استفاده کنیم(SupplierID)
*/

CREATE TABLE [dbo].[Dim_Supplier](
	[SupplierKey] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL,
	[SupplierID] [int] NOT NULL,
	[CompanyName] [nvarchar](40) NOT NULL,  ---0
	[Country] [nvarchar](15) NOT NULL)    ---1
GO

--[Dim_Product]   - Historical
--دی نرمالایز=سرعت بالاتر

CREATE TABLE [dbo].[Dim_Product](
	[ProductKey] [int] IDENTITY(1,1) PRIMARY KEY NOT NULL,  ---Sk
	[SupplierKey] [int] NOT NULL,  --- Type 2  
	[ProductID] [int] NOT NULL, ---BK 
	[ProductName] [nvarchar](40) NOT NULL, --fixed
	[CategoryID] [int] NOT NULL,  --- Type 1 changing
	[CategoryName] [nvarchar](15) NOT NULL,  --- Type 1 changing
	[Status] [varchar](10) NOT NULL,  --- Type 1 changing
	[StartDate] [date] NOT NULL, 
	[EndDate] [date] NULL)
GO

SELECT P.ProductID ,
       P.ProductName ,
       p.SupplierID,
       C.CategoryID , 
       C.CategoryName , 
       CASE P.Discontinued
          WHEN 0 THEN 'Active'
         ELSE 'Unactive'
       END AS [Status] 				              
FROM Products P INNER JOIN Categories C
ON P.CategoryID = C.CategoryID
GO

--Fact Sales

CREATE TABLE [dbo].[FactSales](
	[OrderID] [int] NOT NULL,
	[EmployeeKey] [int] NOT NULL,
	[CustomerKey] [int] NOT NULL,
	[ProductKey] [int] NOT NULL,
	[OrderDateKey] [date] NOT NULL,
	[ShipperKey] [int] NOT NULL,
	[UnitPrice] [decimal](19, 4) NOT NULL,
	[Quantity] [int] NOT NULL,
	[SalesAmount] [decimal](19, 4) NOT NULL,
	[DiscountAmount] [decimal](19, 4) NOT NULL,
	[NetAmount] [decimal](19, 4) NOT NULL,
	[Freight] [decimal](19, 4) NOT NULL
)
GO

--Adit_Log

CREATE TABLE ETL_Adit_Log
(
LogID INT IDENTITY(1,1) PRIMARY KEY,
ExecutionID uniqueidentifier,
PackageName NVARCHAR(100),
MachineName NVARCHAR(100),
StartTime DateTime,
EndTime DATETIME,
RowsProcessed int,
[Status] nvarchar(50)
)

--Sql Query in ssis(Audit Start)
insert into ETL_Adit_Log(ExecutionID,PackageName,MachineName,StartTime,[Status])
VALUES (?,?,?,GetDATE(),N'Runing')

SELECT SCOPE_IDENTITY() AS LogID


--Sql Query in ssis(Adit End)
Update ETL_Adit_Log
set EndTime=GETDATE(),
   RowsProcessed=?,
   Status=N'Failed'
where LogID=?

select * from ETL_Adit_Log