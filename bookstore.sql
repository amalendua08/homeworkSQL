CREATE DATABASE BookStoreDB;
USE BookStoreDB;
CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(100),
    Category VARCHAR(50),
    Price INT,
    Stock INT,
    Sold INT
);

USE BookStoreDB;
INSERT INTO Books (Title, Category, Price, Stock, Sold) VALUES
('Learn SQL Fast', 'Programming', 500, 20, 12),
('Cooking Made Simple', 'Cooking', 300, 30, 15),
('Python for Starters', 'Programming', 600, 25, 10),
('The Art of Baking', 'Cooking', 450, 18, 9),
('Gardening Basics', 'Gardening', 250, 40, 25),
('Advanced SQL', 'Programming', 700, 10, 4),
('Green Living Guide', 'Gardening', 350, 35, 20);

USE BookStoreDB;
SELECT 
    MIN(Price) AS MinPrice,
    MAX(Price) AS MaxPrice
FROM Books;

USE BookStoreDB;
SELECT 
    Category, 
    AVG(Sold) AS AvgSold
FROM Books
GROUP BY Category;

USE BookStoreDB;
SELECT 
    Category, 
    COUNT(*) AS BookCount
FROM Books
GROUP BY Category
HAVING COUNT(*) > 2;

USE BookStoreDB;
SELECT *
FROM Books
WHERE Sold BETWEEN 10 AND 20;

USE BookStoreDB;
SELECT *
FROM Books
WHERE Category IN ('Programming', 'Gardening');

USE BookStoreDB;
SELECT *
FROM Books
WHERE Title LIKE '%SQL%';

USE BookStoreDB;
SELECT 
    Title AS [Book Name],
    Sold AS [Copies Sold],
    Category,
    Price
FROM Books;

USE BookStoreDB;
SELECT *
FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);

USE BookStoreDB;
SELECT *
FROM Books
WHERE Category IN (
    SELECT Category
    FROM Books
    WHERE Sold > 20
);

