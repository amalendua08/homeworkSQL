CREATE DATABASE MobileStoreDB;
USE MobileStoreDB;
CREATE TABLE Mobiles (MobileID INT IDENTITY(1,1) PRIMARY KEY,ModelName VARCHAR(50),Brand VARCHAR(50),Price DECIMAL(10,2),Stock INT
);

USE MobileStoreDB;
INSERT INTO Mobiles (ModelName, Brand, Price, Stock)
VALUES ('Galaxy S21', 'Samsung', 700, 30),
('iPhone 14', 'Apple', 1000, 25),
('Redmi Note 10', 'Xiaomi', 250, 50),
('Pixel 7', 'Google', 650, 20),
('Galaxy A52', 'Samsung', 350, 40),
('iPhone SE', 'Apple', 450, 35);

USE MobileStoreDB;
SELECT  MIN(Price) AS LowestPrice,MAX(Price) AS HighestPrice FROM Mobiles;

USE MobileStoreDB;
SELECT  AVG(Price) AS AveragePrice,SUM(Stock) AS TotalStock FROM Mobiles;

USE MobileStoreDB;
SELECT * FROM Mobiles WHERE Price BETWEEN 300 AND 800;

USE MobileStoreDB;
SELECT * FROM Mobiles WHERE Brand IN ('Samsung', 'Apple');

USE MobileStoreDB;
SELECT * FROM Mobiles WHERE ModelName LIKE '%Galaxy%';

USE MobileStoreDB;
SELECT  ModelName AS [Phone Model],Price AS [Cost] FROM Mobiles;

USE MobileStoreDB;
SELECT ModelName, Brand, Price, Stock FROM Mobiles
UNION ALL
SELECT 'Narzo N55', 'Realme', 220, 45
UNION ALL
SELECT 'Moto G62', 'Motorola', 300, 28;







