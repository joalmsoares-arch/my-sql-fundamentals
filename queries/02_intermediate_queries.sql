/*
    Database: AdventureWorks2022
    Intermediate queries: filtering, dates, string functions, and grouped aggregations
    Tables: Sales.SalesOrderHeader, Production.Product
*/

/*
    Database: AdventureWorks2022
    Intermediate queries: filtering, dates, string functions, and grouped aggregations
    Tables: Sales.SalesOrderHeader, Production.Product
*/

-- Orders placed during the year 2013
SELECT  *

FROM    Sales.SalesOrderHeader

WHERE OrderDate >= '2013-01-01'
AND   OrderDate <  '2014-01-01';


-- Products colored Red or Black, ordered by color
SELECT    ProductID,
          Name,
          Color

FROM      Production.Product

WHERE     Color IN ('Red', 'Black')

ORDER BY  Color ASC;


-- Orders with TotalDue between 1,000 and 5,000, sorted from highest to lowest total
SELECT    *
  
FROM      Sales.SalesOrderHeader
  
WHERE     TotalDue BETWEEN 1000 AND 5000
  
ORDER BY  TotalDue DESC;


-- Products whose name contains the word 'Bike'
SELECT  *
  
FROM    Production.Product
  
WHERE   Name LIKE '%Bike%';


-- Products with no assigned color (NULL values)
SELECT  *
  
FROM    Production.Product
  
WHERE   Color IS NULL;


-- Products with name length greater than 20 characters
SELECT    Name,
          LEN(Name) AS NameLength

FROM      Production.Product
  
WHERE     LEN(Name) > 20
  
ORDER BY  NameLength DESC, Name ASC;


-- Days elapsed from each order date to today, ordered from most recent to oldest
SELECT    OrderDate,
          DATEDIFF(DD, OrderDate, GETDATE()) AS OrderDays

FROM      Sales.SalesOrderHeader
  
ORDER BY  OrderDate DESC;


-- Total number of orders per year, ordered chronologically
SELECT    YEAR(OrderDate) AS OrderYear,
          COUNT(SalesOrderID) AS OrderCount
  
FROM      Sales.SalesOrderHeader
  
GROUP BY  YEAR(OrderDate)
  
ORDER BY OrderYear ASC;


-- Customers with more than 20 orders placed
SELECT    CustomerID,
          COUNT(SalesOrderID) AS OrderCount
  
FROM      Sales.SalesOrderHeader
  
GROUP BY  CustomerID
  
HAVING    COUNT(SalesOrderID) > 20
  
ORDER BY  OrderCount DESC;


-- Average list price by color (excluding NULLs), filtered to averages above 200
SELECT    Color,
          AVG(ListPrice) AS AverageListPrice
  
FROM      Production.Product
  
WHERE     Color IS NOT NULL
  
GROUP BY  Color
  
HAVING    AVG(ListPrice) > 200
  
ORDER BY  AverageListPrice DESC;
