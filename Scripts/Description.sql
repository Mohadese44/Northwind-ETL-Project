

/*


--Relationship in Dw  Enforce Foreign Key Constraint---> No


----Load Dimensions
A)Incremental
SCD         (Historical ✅)
Merge       (Historical ❌)


B)Full Load (Historical ❌) 
Truncate ,Insert into


Full Load Dimension ----> Full Load Fact


----Backup
A)Package SSIS(Backup Database Task)
B)Sp Ola halengren

Nightly=Diff Backup
Weekly=Full Backup


----Index
Index 
ETL را میکشد
(Disable,Rebuild)

Column Store Index For Fact(1,00,000)
--فشردگی
--کاهش حجم=Ram کمتر

*/


USE NorthwindDw
--Merge
--Dim Employee

 MERGE NorthwindDw.dbo.Dim_Employees AS TARGET  --DW(Target)
 USING Northwind.dbo.Employees  AS SOURCE       --OLTP(Source)
    ON TARGET.EmployeeID = SOURCE.EmployeeID

WHEN MATCHED THEN
    UPDATE SET
        TARGET.FirstName = SOURCE.FirstName,
        TARGET.LastName  = SOURCE.LastName

WHEN NOT MATCHED BY TARGET THEN
    INSERT (EmployeeID,FirstName,LastName)
    VALUES (SOURCE.EmployeeID,SOURCE.FirstName,SOURCE.LastName)

	WHEN NOT MATCHED BY SOURCE THEN Delete;



	SELECT  * 
	FROM SYS.indexes AS I
	INNER JOIN SYS.tables AS T
	ON I.object_id=T.object_id
	WHERE T.name=N'FactSales'



--Disable Index
Alter Index All on dbo.factsales
Disable 


--Rebuild Index
Alter Index All on dbo.factsales
Rebuild 


--Disable Index
DECLARE @SQLDisable Nvarchar(Max)=''

SELECT @SQLDisable= @SQLDisable+
'ALTER INDEX '+name+ ' ON dbo.[FactSales] DISABLE;'
FROM SYS.indexes
WHERE object_id=OBJECT_ID('dbo.[FactSales]')

EXEC SP_EXECUTESQL @SQLDisable


--Rebuild Index
DECLARE @SQLRebuild Nvarchar(Max)=''

SELECT  @SQLRebuild= @SQLRebuild+
'ALTER INDEX '+name+ ' ON dbo.[FactSales] Rebuild;'
FROM SYS.indexes
WHERE object_id=OBJECT_ID('dbo.[FactSales]')

EXEC SP_EXECUTESQL @SQLRebuild