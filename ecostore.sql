CREATE DATABASE EcoStoreDB;
USE EcoStoreDB;

CREATE TABLE Customers(CustomerID INT IDENTITY(1,1) PRIMARY KEY, CustomerName NVARCHAR(50),City VARCHAR(15),PostalCode VARCHAR(15),Country VARCHAR(10));
INSERT INTO Customers(CustomerName,City,PostalCode,Country) VALUES ('Sara','Mumbai','400001','India'),('Tom','Sydney','2000','Australia'),('Aisha','Cario','11511','Egypt'),('Raj','Delhi','110001','India'),('Tom','Perth','6000','Australia'),('Ana','Lisbon','1100-052','Portugal'),('Khalid','Riyadh','12211','Saudi Arabia');
USE EcoStoreDB;
SELECT * FROM Customers WHERE (Country='India' AND City='Mumbai') OR Country='Australia';
USE EcoStoreDB;
SELECT DISTINCT Country FROM Customers;
USE EcoStoreDB;
SELECT * FROM Customers ORDER BY CustomerName ASC;