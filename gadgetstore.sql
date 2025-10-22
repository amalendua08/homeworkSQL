CREATE DATABASE GadgetStore;
USE GadgetStore;
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price INT,
    StockCount INT
);

USE GadgetStore;
INSERT INTO Products (ProductName, Category, Price, StockCount) VALUES
('Bluetooth Speaker', 'Audio', 3000, 50),
('Wireless Mouse', 'Accessories', 1200, 150),
('Webcam', 'Accessories', 2700, 70);

USE GadgetStore;
ALTER TABLE Products
ADD Brand VARCHAR(50);

USE GadgetStore;
ALTER TABLE Products
ALTER COLUMN Price DECIMAL(10,2);

USE GadgetStore;
EXEC sp_rename 'Products.StockCount', 'AvailableStock', 'COLUMN';

USE GadgetStore;
ALTER TABLE Products
DROP COLUMN Category;

USE GadgetStore;
TRUNCATE TABLE Products;

USE GadgetStore;
DROP TABLE Products;
