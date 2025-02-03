1. using Mxa find second height salary 
	select Max(salary) from employee where salary < (select max(salary) from employee )

	-- using Limit find second height salary 

	select salary from (select salary from employee order By salary Desc limit 2) employee order by salary desc limit 1;

	-- using Top find second height salary 
	select top 1 salary from (select salary from employee order by desc top 2) employee order by salary desc;


2.
	Different Types of SQL JOINs
	Here are the different types of the JOINs in SQL:

	1. INNER) JOIN: Returns records that have matching values in both tables
		
		SELECT A.id, A.Name, B.CourseName
			FROM Student A
			INNER JOIN Course B ON A.CourseID = B.CourseID;
			
	2. LEFT (OUTER) JOIN: Returns all records from the left table, and the matched records from the right table
	
		SELECT A.id, A.Name, B.CourseName
			FROM Student A
			LEFT JOIN Course B ON A.CourseID = B.CourseID;

	3. RIGHT (OUTER) JOIN: Returns all records from the right table, and the matched records from the left table
		
		SELECT A.id, A.Name, B.CourseName
			FROM Student A
			RIGHT JOIN Course B ON A.CourseID = B.CourseID;
			
	4. FULL (OUTER) JOIN: Returns all records when there is a match in either left or right table
		
		SELECT A.id, A.Name, B.CourseName
			FROM Student A
			FULL JOIN Course B ON A.CourseID = B.CourseID;
	
3. Query to Find the Third-Highest Salary

	1. Using DISTINCT and LIMIT
		
		SELECT DISTINCT salary
			FROM employees
			ORDER BY salary DESC
			LIMIT 1 OFFSET 2;
			
			ORDER BY salary DESC: Sorts salaries in descending order.
			OFFSET 2: Skips the first two highest salaries.
			LIMIT 1: Selects the next salary (i.e., the third highest).
			
	2. Using a Subquery
	
		SELECT MAX(salary)
			FROM employees
			WHERE salary < (
				SELECT MAX(salary)
				FROM employees
				WHERE salary < (
					SELECT MAX(salary)
					FROM employees
				)
			);
	3. Using ROW_NUMBER() (For Modern SQL Databases)
	
		SELECT salary
			FROM (
				SELECT salary, ROW_NUMBER() OVER (ORDER BY salary DESC) AS rank
				FROM employees
			) ranked_salaries
			WHERE rank = 3;
		
		ROW_NUMBER(): Assigns a unique rank to each salary in descending order.
		Filters where the rank is 3 to get the third-highest salary.
	
	
3. SQL Query to Find Department Counts

		SELECT deptName, COUNT(*) AS dept_count
		FROM Dept
		GROUP BY deptName;
		
	Ans:department	dept_count
		HR	2
		IT	3
		Marketing	1
		
4. Write query to create employee table with Identity column EmployeeID 
	CREATE TABLE Employee (
		EmployeeID INT IDENTITY(1,1) PRIMARY KEY, -- Auto-incrementing primary key
		FirstName NVARCHAR(50) NOT NULL,         -- Employee's first name
		LastName NVARCHAR(50) NOT NULL,          -- Employee's last name
		Department NVARCHAR(50),                 -- Employee's department
		Salary DECIMAL(10, 2),                   -- Employee's salary
		HireDate DATE                            -- Date of hiring
	);
	
5. Sample Insert Query:	
	INSERT INTO Employee (FirstName, LastName, Department, Salary, HireDate)
		VALUES ('John', 'Doe', 'IT', 60000.00, '2025-01-01');
		
6. Sample update  Query:		
		UPDATE Employee
			SET Salary = 75000, Department = 'HR'
			WHERE EmployeeID = 2;
			
7. Query to Find Top 5 Products by Total Revenue			
	SELECT p.ProductID, p.ProductName, SUM(o.Quantity * o.Price) AS TotalRevenue
		FROM Products p
		JOIN Orders o ON p.ProductID = o.ProductID
		GROUP BY p.ProductID, p.ProductName
		ORDER BY TotalRevenue DESC
		LIMIT 5;
		
		Explanation:
		JOIN: The query joins the Products table (p) and the Orders table (o) based on the ProductID.
		SUM(o.Quantity * o.Price): This calculates the total revenue for each product by multiplying the Quantity sold by the Price and then summing it up.
		GROUP BY: Groups the results by ProductID and ProductName so that the total revenue is calculated per product.
		ORDER BY TotalRevenue DESC: Orders the products by total revenue in descending order, so the highest revenue comes first.
		LIMIT 5: Limits the results to the top 5 products
		
8. Delete duplicate rows based on employee id 

	DELETE FROM Employee
		WHERE EmployeeID NOT IN (
			SELECT MIN(EmployeeID)
			FROM Employee
			GROUP BY EmployeeID
		);
	Explanation:
	This query deletes all rows where the EmployeeID is not the minimum EmployeeID for that group.
	The GROUP BY EmployeeID groups the rows by EmployeeID, and MIN(EmployeeID) selects the first occurrence of each EmployeeID.
	
9. What are indexes and how to create an index in sql

	CREATE INDEX idx_employee_name
	ON Employee (FirstName);
	This will create an index idx_employee_name on the FirstName column of the Employee table.
	
10.

	In database there is a table Student having fields as - 
	
		Student {
		id, 
		Name, 
		CourseName,
		Fees }
		
		write a query to give see the output :
		CourseName, StudentCount, TotalFees
		
		Ans: 
			SELECT 
				CourseName, 
				COUNT(*) AS StudentCount, 
				SUM(Fees) AS TotalFees
			FROM 
				Student
			GROUP BY 
				CourseName;