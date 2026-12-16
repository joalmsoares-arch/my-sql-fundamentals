/*
    Database: AdventureWorks2022
    Fundamental consultations & primary aggregations
    Tables: Person.Person, Production.Product
*/

-- Contacts extraction (first name, last name, and title) from Person.Person
SELECT  FirstName,
        LastName,
        Title
  
FROM    Person.Person;


-- Catalog filtering: products with a list price above 100
SELECT  *

FROM    Production.Product

WHERE   ListPrice > 100;


-- Catalog sorting by list price (from most expensive to least expensive)
SELECT    Name,
          ListPrice

FROM      Production.Product

ORDER BY  ListPrice DESC;


-- Total count of records in Production.Product
SELECT COUNT(*) AS  TotalProducts

FROM                Production.Product;


-- Statistical summary of list prices (minimum, maximum, and average)
SELECT  MIN(ListPrice) AS MinPrice,
        MAX(ListPrice) AS MaxPrice,
        AVG(ListPrice) AS AvgPrice

FROM    Production.Product;


-- Alphabetical list of unique first names (duplicates removed)
SELECT DISTINCT  FirstName

FROM             Person.Person

ORDER BY         FirstName ASC;
