    USE [Northwind_Dw]
	
DECLARE @LastVersion_O     BIGINT = (SELECT LastVersion FROM Northwind_Dw.dbo.ETL_ChangeTracking_Tables WHERE TableName = 'dbo.Orders');
DECLARE @LastVersion_OD    BIGINT = (SELECT LastVersion FROM Northwind_Dw.dbo.ETL_ChangeTracking_Tables WHERE TableName = 'dbo.[Order Details]');

DECLARE @CurrentVersion_O  BIGINT = (SELECT MAX(SYS_CHANGE_VERSION) FROM CHANGETABLE(CHANGES Northwind.dbo.Orders, NULL) AS OCT) ;
DECLARE @CurrentVersion_OD BIGINT = (SELECT MAX(SYS_CHANGE_VERSION) FROM CHANGETABLE(CHANGES Northwind.dbo.[Order Details], NULL) AS ODCT);


    SELECT  @LastVersion_O , @LastVersion_OD , @CurrentVersion_O , @CurrentVersion_OD

	DROP TABLE IF EXISTS Changed_Orders
	DROP TABLE IF EXISTS Changed_OrderDetails

    SELECT OrderID , SYS_CHANGE_OPERATION
    INTO Changed_Orders
    FROM CHANGETABLE(CHANGES Northwind.dbo.Orders, @LastVersion_O) AS CT;


    SELECT OrderID , ProductID , SYS_CHANGE_OPERATION
    INTO Changed_OrderDetails
    FROM CHANGETABLE(CHANGES Northwind.dbo.[Order Details], @LastVersion_OD) AS CT
	ORDER BY OrderID;
 


    /*

        Update , Inesrt , Delete INTO DW Tables

    */

    UPDATE NorthwindDW.dbo.ETL_ChangeTracking_Tables
    SET LastVersion = @CurrentVersion_OD
    WHERE TableName = N'dbo.[Order Details]'


    UPDATE NorthwindDW.dbo.ETL_ChangeTracking_Tables
    SET LastVersion = @CurrentVersion_O
    WHERE TableName = N'dbo.Orders'
