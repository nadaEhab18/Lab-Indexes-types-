use SD37_Company

/*
1. Create Clustered index on  Employee Table. [Use Company] */
Create Clustered Index IX_Employee_EmployeeID on Company.Employee(EmpNo)

/*2. Create Non-Clustered index on Salary Column in Employee Table. 
*/
Create nonClustered Index NC_Employee on Company.Employee(Salary)

/*
3. Create Indexed View on any table 
( make sure the SQL Server uses the Index of the view not the Index of the physical table).
*/

Create View dbo.EmployeeSalarySummaarry_V
With SchemaBinding 
As Select 
  Emp_Fname,
  Emp_Lname,
  Salary
From Company.Employee 
GO

Create Unique Clustered Index IX_V_EmployeeSalarySummary_DeptID
ON dbo.EmployeeSalarySummaarry_V(Salary);
GO



