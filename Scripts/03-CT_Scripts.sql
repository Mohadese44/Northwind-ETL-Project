/*

Project ETL Northwind

Shiva Amooghli
*/


--CT

USE [master]
GO
ALTER DATABASE [Northwind] SET CHANGE_TRACKING = ON (CHANGE_RETENTION = 3 DAYS)
GO

USE [Northwind]
GO

ALTER TABLE [dbo].[Orders] ENABLE CHANGE_TRACKING 

GO

ALTER TABLE [dbo].[Order Details] ENABLE CHANGE_TRACKING WITH(TRACK_COLUMNS_UPDATED = ON)

GO

USE NorthwindDW

CREATE TABLE [dbo].[ETL_ChangeTracking_Tables]
(
	[TableName] [nvarchar](256) NOT NULL PRIMARY KEY,
	[LastVersion] [bigint] NOT NULL DEFAULT(0),
	[UpdateTime] [datetime] NOT NULL DEFAULT(GETDATE())

)

GO

INSERT INTO dbo.ETL_ChangeTracking_Tables(TableName)
VALUES(N'dbo.Orders') , (N'dbo.[Order Details]')