
/*

Project ETL Northwind

Shiva Amooghli
*/

USE NorthwindDw

select * from sys.procedures

--SCD2 Customer Lookup (Full Load)

CREATE OR ALTER PROCEDURE Usp_CorrectCustomerSk    
    @CustomerID  NCHAR(5),    
    @OrderDate   DATE,    
    @CustomerKey INT OUTPUT    
AS    
BEGIN    

    SET NOCOUNT ON;  
  
 DECLARE @MinStartDate DateTime  
  
 SELECT @MinStartDate=MIN(StartDate)  
 FROM Dim_Customer  
 WHERE CustomerID=@CustomerID  
  
  
 IF @OrderDate<=@MinStartDate  
    BEGIN  
       SELECT TOP(1) @CustomerKey=CustomerKey  
       FROM Dim_Customer  
       WHERE CustomerID=@CustomerID  
       ORDER BY StartDate  
    END  
Else  
    BEGIN  
       SELECT @CustomerKey=CustomerKey  
       FROM Dim_Customer  
       WHERE CustomerID=@CustomerID AND @OrderDate BETWEEN StartDate AND EndDate  
 
    END  
        
END



--Insert Inferred Customer  (Incremental Load)

EXEC SP_HELPTEXT N'Usp_CustomerKey_Inferred'

  CREATE OR ALTER PROC Usp_CustomerKey_Inferred      
    @CustomerID  NCHAR(5),      
    @CustomerKey INT OUTPUT      
AS      
BEGIN   
  
    SET NOCOUNT ON;     
  
  
     SELECT  @CustomerKey=CustomerKey  
     FROM Dim_Customer  
     WHERE CustomerID=@CustomerID and EndDate IS NULL  
  
   IF @CustomerKey=0  
      BEGIN  
         INSERT INTO NorthwindDw.dbo.Dim_Customer (CustomerID,CompanyName,Country,Current_Country,StartDate,EndDate)      
         SELECT @CustomerID,CompanyName,Country,Country,GETDATE(),NULL      
         FROM Northwind.dbo.Customers      
         WHERE CustomerID = @CustomerID   
      
         SET @CustomerKey = SCOPE_IDENTITY()      
      END      
END

