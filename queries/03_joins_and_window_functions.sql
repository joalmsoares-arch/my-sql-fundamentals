/*
    Database: AdventureWorks2022
    Advanced queries: CASE expressions, JOINs, set operations (UNION), and window functions
    Tables: Sales.SalesOrderHeader, Sales.SalesOrderDetail, Sales.Customer,
            Production.Product, Production.ProductModel, Person.Person, HumanResources.Employee
*/

-- Average and total annual sales by order
SELECT      YEAR(OrderDate) AS OrderYear,
            SUM(SubTotal) AS TotalSales,
            AVG(TotalDue) AS AverageTotalDue

FROM		Sales.SalesOrderHeader

GROUP BY		YEAR(OrderDate)

ORDER BY		OrderYear ASC;



-- Product categorization by price range
SELECT      ProductID,
            Name,
            ListPrice,

            CASE
                WHEN ListPrice < 100 THEN 'Economic'
                WHEN ListPrice BETWEEN 100 AND 500 THEN 'Medium'
                WHEN ListPrice > 500 THEN 'Premium'
                ELSE 'Unclassified'
            END AS   PriceCategory

FROM        Production.Product

ORDER BY    ListPrice DESC;



-- Employees' full names, roles and age
SELECT		CONCAT_WS(' ', p.FirstName, p.MiddleName, p.LastName) AS FullName,
            e.JobTitle,
			YEAR(GETDATE()) - YEAR(e.BirthDate)
            
                - CASE
                    WHEN DATEADD(YEAR, DATEDIFF(YEAR, e.BirthDate, GETDATE()), e.BirthDate) > GETDATE()
                    THEN 1
                    ELSE 0
                END AS Age

FROM		Person.Person AS p
				INNER JOIN HumanResources.Employee AS e
					ON p.BusinessEntityID = e.BusinessEntityID

ORDER BY	FullName ASC;




-- Listing of all products and associated sales order lines (including products with no sales)
SELECT      p.Name AS ProductName,
            p.ProductNumber,
            s.SalesOrderID,
            s.SalesOrderDetailID

FROM        Production.Product AS p
                LEFT JOIN Sales.SalesOrderDetail AS s
                    ON p.ProductID = s.ProductID

ORDER BY    p.Name ASC;



-- Combined list of products with their respective source of record
SELECT		Name as ProductName,
			'Model' as RecordSource

FROM		Production.ProductModel


			UNION


SELECT		Name AS ProductName,
			'Product' as RecordSource

FROM		Production.Product

ORDER BY	ProductName ASC;



-- Deduplicated combined list of employees and customers with role label
SELECT      p.FirstName,
            p.LastName,
            'Employee' AS PersonRole

FROM        HumanResources.Employee as e
                INNER JOIN Person.Person as p
                    ON e.BusinessEntityID = p.BusinessEntityID


            UNION


SELECT      p.FirstName,
            p.LastName,
            'Customer' AS PersonRole

FROM        Sales.Customer AS c
                INNER JOIN Person.Person as p
                    ON c.PersonID = p.BusinessEntityID

ORDER BY    FirstName ASC; 



-- 2013 orders ranked by TotalDue descending within the year using DENSE_RANK
SELECT      SalesOrderID,
            TotalDue,
            YEAR(OrderDate) AS OrderYear,
            DENSE_RANK() 
            
            OVER (
                  PARTITION BY YEAR(OrderDate)
                  ORDER BY TotalDue DESC
                  ) AS OrderRank

FROM Sales.SalesOrderHeader

WHERE YEAR(OrderDate) = 2013  

ORDER BY OrderRank ASC, SalesOrderID ASC; -- SalesOrderID as a tie-breaker when TotalDue values match

