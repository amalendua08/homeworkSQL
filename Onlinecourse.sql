CREATE DATABASE OnlineCourses;
USE OnlineCourses;
CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentName VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE Courses (
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseName VARCHAR(100),
    Instructor VARCHAR(100)
);

CREATE TABLE Enrollments (
    StudentID INT,
    CourseID INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students (StudentName, Email)
VALUES
('Sara', 'sara@mail.com'),
('John', 'john@mail.com'),
('Meena', 'meena@mail.com');


INSERT INTO Courses (CourseName, Instructor)
VALUES
('Web Development', 'Mr. Sam'),
('SQL Basics', 'Ms. Rachel');

INSERT INTO Enrollments (StudentID, CourseID)
VALUES
(1, 1),
(2, 1),
(2, 2),
(3, 2);

USE OnlineCourses;
SELECT Students.StudentName, Courses.CourseName
FROM Enrollments
INNER JOIN Students ON Enrollments.StudentID = Students.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

USE OnlineCourses;
SELECT Students.StudentName, Courses.CourseName
FROM Students
LEFT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

USE OnlineCourses;
SELECT Students.StudentName, Courses.CourseName
FROM Students
RIGHT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
RIGHT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

USE OnlineCourses;
SELECT Students.StudentName, Courses.CourseName
FROM Students
FULL JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
FULL JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

USE OnlineCourses;
SELECT Students.StudentName, Courses.CourseName
FROM Students
CROSS JOIN Courses;
