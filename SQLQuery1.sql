-- Create the database
CREATE DATABASE swimming_academy;

-- Switch to the new database
USE swimming_academy;

-- Instructor Table
CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY,
    F_name VARCHAR(50),
    L_name VARCHAR(50),
    Birth_date DATE,
    Hire_date DATE,
    Email VARCHAR(100),
    Gender CHAR(1),
    Kids_instructor_flag TINYINT,
    Teenager_instructor_flag TINYINT,
    Adult_instructor_flag TINYINT
);

-- Instructor Phone Numbers (1:M)
CREATE TABLE Instructor_Phone_Number (
    InstructorID INT,
    phone_Number char(10),
    PRIMARY KEY (InstructorID, phone_Number),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Salaried Instructor Subtype
CREATE TABLE Salaried_Instructor (
    InstructorID INT PRIMARY KEY,
    Salary DECIMAL(10, 2),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Hourly Instructor Subtype
CREATE TABLE Hourly_Instructor (
    InstructorID INT PRIMARY KEY,
    Pay_scale DECIMAL(10, 2),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Class Table
CREATE TABLE Class (
    ClassID INT PRIMARY KEY,
    Name VARCHAR(50),
    description TEXT,
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Schedule Table
CREATE TABLE Schedule (
    sch_id INT PRIMARY KEY,
    ClassID INT,
    Start_time TIME,
    End_time TIME,
    Days VARCHAR(50),
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

-- Student Table
CREATE TABLE Student (
    std_id INT PRIMARY KEY,
    F_name VARCHAR(50),
    L_name VARCHAR(50),
    Gender CHAR(1),
    Birth_date DATE
);

-- Student Phone Numbers (1:M)
CREATE TABLE Student_phoneNumber (
    std_id INT,
    phone_Number VARCHAR(20),
    PRIMARY KEY (std_id, phone_Number),
    FOREIGN KEY (std_id) REFERENCES Student(std_id)
);

-- Enrollment Table (M:N)
CREATE TABLE Enrolls (
    ClassID INT,
    std_id INT,
    Date DATE,
    PRIMARY KEY (ClassID, std_id),
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID),
    FOREIGN KEY (std_id) REFERENCES Student(std_id)
);

-- Payment Table
CREATE TABLE Payment (
    paymentID INT PRIMARY KEY,
    std_id INT,
    Date DATE,
    Amount DECIMAL(10, 2),
    Method VARCHAR(20),
    Card_num VARCHAR(20),
    FOREIGN KEY (std_id) REFERENCES Student(std_id)
);

-- Insert into Instructor
INSERT INTO Instructor
VALUES
(1, 'ibrahim', 'mryan', '2002-02-8', '2023-06-01', 'ibrahim@example.com', 'M', 1, 1, 1),
(2, 'mohammed', 'yosef', '1975-08-22', '2022-03-15', 'mohammed@example.com', 'M', 1, 1, 1),
(3, 'ahmed', 'saif', '1990-11-05', '2023-01-10', 'ahmed@example.com', 'M', 0, 1, 1),
(4, 'hammam', 'abaddi', '1985-02-28', '2020-09-20', 'hammam@example.com', 'M', 1, 0, 1),
(5, 'faris', 'tamimi', '1978-07-18', '2021-12-05', 'faris@example.com', 'M', 0, 1, 1),
(6, 'rashed', 'ashour', '1983-05-30', '2021-07-13', 'rashed@example.com', 'M', 1, 0, 0),
(7, 'ahmed', 'tbaishat', '1992-09-14', '2020-04-25', 'ahmed@example.com', 'M', 0, 1, 1),
(8, 'anas', 'bni ata', '1988-12-12', '2022-11-30', 'anas@example.com', 'M', 1, 1, 1),
(9, 'husam', 'ahmed', '1973-01-09', '2024-05-10', 'husam@example.com', 'M', 0, 0, 1),
(10, 'suliman', 'waleed', '1981-04-20', '2025-08-17', 'suliman@example.com', 'M', 1, 1, 1);


-- Insert into Instructor_Phone_Number
INSERT INTO Instructor_Phone_Number
VALUES
(1, '0775779980'), (1, '0777490029'),
(2, '0779654375'),
(3, '0795379460'), (3, '0782136497'),
(4, '0777645978'),
(5, '0798310087'), (5, '0798634710'),
(6, '0771236547'),
(7, '0788864347'),
(8, '0777771237'), (8, '0788837964'),
(9, '0776430047'),
(10, '0798463120');

-- Insert into Salaried_Instructor
INSERT INTO Salaried_Instructor 
VALUES
(1, 500.60),
(2, 600.00),
(4, 550.50),
(6, 480.00),
(8, 620.00),
(10, 580.00);

-- Insert into Hourly_Instructor
INSERT INTO Hourly_Instructor 
VALUES
(3, 10.00),
(5, 10.00),
(7, 10.00),
(9, 10.00);


-- Insert into Class
INSERT INTO Class 
VALUES
(1, 'level 1', 'Introduction to swimming for kids', 1),
(2, 'level 2', 'freesyle', 3),
(3, 'level 3', 'bacckstrok', 5),
(4, 'level 4', 'breststroke', 2),
(5, 'level 5', 'butterfly', 9),
(6, 'diving skills', 'learn how to dive', 4),
(7, 'advanced 1', 'Improve swimming stroke', 7),
(8, 'advanced 2', 'Improve swimming stroke', 8),
(9, 'swim team 1', '', 6),
(10, 'swim team 2', '', 10);

-- Insert into Schedule
INSERT INTO Schedule (sch_id, ClassID, Start_time, End_time, Days) VALUES
(1, 1, '16:00', '17:00', 'Saturday, Monday, Wednesday'),
(2, 2, '16:00', '17:00', 'Saturday, Monday, Wednesday'),
(3, 3, '16:00', '17:00', 'Saturday, Monday, Wednesday'),
(4, 4, '16:00', '17:00', 'Sunday,Tuesday, Thursday'),
(5, 5, '17:00', '18:00', 'Sunday,Tuesday, Thursday'),
(6, 6, '17:00', '18:00', 'Sunday,Tuesday, Thursday'),
(7, 7, '17:00', '18:00', 'Sunday,Tuesday, Thursday'),
(8, 8, '18:00', '19:00', 'Saturday, Monday, Wednesday'),
(9, 9, '18:00', '19:30', 'Saturday, Monday, Wednesday'),
(10, 10, '18:00', '19:30', 'Sunday,Tuesday, Thursday');


-- Insert into Student
INSERT INTO Student (std_id, F_name, L_name, Gender, Birth_date) VALUES
(1, 'sama', 'bni hani', 'F', '2015-04-10'),
(2, 'omar', 'bni hani', 'M', '2007-11-22'),
(3, 'ahmed', 'alhindi', 'M', '1985-07-15'),
(4, 'Diana', 'ashour', 'F', '1990-01-20'),
(5, 'yamen', 'bakkar', 'M', '2010-09-30'),
(6, 'toleen', 'tbaishat', 'F', '2005-03-17'),
(7, 'talal', 'tbaishat', 'M', '1998-12-12'),
(8, 'kinda', 'albitar', 'F', '2012-06-25'),
(9, 'abdalrahman', 'qwasmei', 'M', '1987-02-05'),
(10, 'milana', 'mryan', 'F', '2000-10-11');



-- Insert into Student_phoneNumber
INSERT INTO Student_phoneNumber 
VALUES
(1, '0776314795'),
(2, '0798831879'), (2, '0776453189'),
(3, '0799973104'),
(4, '0788931746'),
(5, '0777764004'),
(6, '0776984201'),
(7, '0799647830'),
(8, '0790310460'),
(9, '0770046008'),
(10, '0774853147'), (10, '0779654138');



-- Insert into Enrolls
INSERT INTO Enrolls 
VALUES
(1, 1, '2024-01-15'),
(2, 2, '2024-02-10'),
(3, 3, '2024-03-05'),
(1, 5, '2024-01-20'),
(4, 8, '2024-02-25'),
(5, 7, '2024-03-12'),
(6, 4, '2024-01-30'),
(7, 9, '2024-02-18'),
(8, 6, '2024-03-22'),
(10, 10, '2024-01-28');



-- Insert into Payment
INSERT INTO Payment 
VALUES
(1, 1, '2024-01-10', 100.00, 'Credit Card', '4111111111111111'),
(2, 2, '2024-02-15', 120.00, 'Cash', NULL),
(3, 3, '2024-03-10', 90.00, 'Credit Card', '4222222222222222'),
(4, 4, '2024-01-18', 110.00, 'Debit Card', '5333333333333333'),
(5, 5, '2024-01-25', 95.00, 'Credit Card', '5444444444444444'),
(6, 6, '2024-02-20', 130.00, 'Cash', NULL),
(7, 7, '2024-03-15', 100.00, 'Debit Card', '5555555555555555'),
(8, 8, '2024-02-28', 115.00, 'Credit Card', '5666666666666666'),
(9, 9, '2024-03-05', 105.00, 'Cash', NULL),
(10, 10, '2024-01-30', 125.00, 'Credit Card', '5777777777777777');









-- 1. List the class ID, class names, and instructor names for all classes.
SELECT c.ClassID, c.Name AS Class_Name, CONCAT(i.F_name, ' ', i.L_name) AS Instructor_Name
FROM Class c JOIN Instructor i ON c.InstructorID = i.InstructorID;



-- 2. List the student ID and full names of students enrolled in class ID 1
SELECT s.std_id, CONCAT(s.F_name, ' ', s.L_name) AS Student_Name
FROM Enrolls e JOIN Student s ON e.std_id = s.std_id
WHERE e.ClassID = 1 ;




-- 3.List the class names, days, start times, and end times for all classes scheduled on Saturday, Monday, Wednesday
SELECT  c.Name AS Class_Name, sch.Days, sch.Start_time, sch.End_time
FROM Schedule sch JOIN Class c ON sch.ClassID = c.ClassID
WHERE sch.Days LIKE '%Saturday, Monday, Wednesday%';




-- 4. increase the salary for the instructor who spent more than one year in the adademy 
update si 
set si.Salary = si.Salary * 1.1
from Salaried_Instructor si 
join Instructor i on si.InstructorID = i.InstructorID
where DATEDIFF(year , i.Hire_date , getdate()) >=1;





-- 5. Create a trigger that logs a message in English after a payment is inserted, including the amount, student ID, and date."
CREATE TABLE Payment_Log (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    log_message VARCHAR(255),
    log_time DATETIME DEFAULT GETDATE()
);

CREATE TRIGGER trg_AfterPaymentInsert
ON Payment
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Payment_Log (log_message)
    SELECT 
        CONCAT('A payment of $', Amount, ' was made by student with ID ', std_id, ' on ', CONVERT(VARCHAR, Date, 111))
    FROM inserted;
END;





SELECT * FROM Payment_Log;


