CREATE DATABASE CollegeDB;
USE CollegeDB;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

INSERT INTO Departments VALUES (101,'CSE');
INSERT INTO Departments VALUES (102,'ECE');
INSERT INTO Departments VALUES (103,'EEE');
INSERT INTO Departments VALUES (104,'ME');

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    CGPA DECIMAL(3,2),
    DeptID INT
);

INSERT INTO Students VALUES (1,'Rahul',20,8.50,101);
INSERT INTO Students VALUES (2,'Priya',21,9.10,102);
INSERT INTO Students VALUES (3,'Amit',22,8.20,103);
INSERT INTO Students VALUES (4,'Sneha',20,9.00,101);
INSERT INTO Students VALUES (5,'Karan',21,7.80,105);

SELECT Students.StudentID,
       Students.Name,
       Students.Age,
       Students.CGPA,
       Departments.DeptName
FROM Students
LEFT JOIN Departments
ON Students.DeptID = Departments.DeptID;

SELECT Students.Name,
       Departments.DeptName
FROM Students
LEFT JOIN Departments
ON Students.DeptID = Departments.DeptID
WHERE Students.CGPA > 8.0;

SELECT *
FROM Students
LEFT JOIN Departments
ON Students.DeptID = Departments.DeptID;