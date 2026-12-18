/* =====================================================================
   lms_batch2 : practice tables for SQL Server classes
   Tables : Departments, Teachers, Students
   Keys   : every table has a PRIMARY KEY
            Teachers.DeptId    -> Departments.DeptId   (FOREIGN KEY)
            Teachers.ReportsTo -> Teachers.TeacherId   (self-referencing FK)
            Students.DeptId    -> Departments.DeptId   (FOREIGN KEY)
            Students.MentorId  -> Teachers.TeacherId   (FOREIGN KEY)
   Data   : 9 departments, 23 teachers, 200 students
   Database: lms_batch2 (must already exist; this script doesn't create it)
   Run the whole script once with F5.
   Safety: if Departments, Teachers or Students already exists in lms_batch2,
           the script stops with a message and changes nothing.
   ===================================================================== */

USE lms_batch2;
GO

/* Drop child tables first, then parents (an FK blocks dropping the parent) */
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Departments;
GO

/* ---------- 1. Departments (parent) ---------- */
CREATE TABLE Departments (
    DeptId           INT          NOT NULL,
    DeptCode         VARCHAR(10)  NOT NULL,
    DeptName         VARCHAR(60)  NOT NULL,
    Block            CHAR(1)      NOT NULL,      -- building block on campus
    EstablishedYear  SMALLINT     NOT NULL,
    CONSTRAINT PK_Departments          PRIMARY KEY (DeptId),
    CONSTRAINT UQ_Departments_DeptCode UNIQUE (DeptCode)
);

/* ---------- 2. Teachers (child of Departments, and of itself) ---------- */
CREATE TABLE Teachers (
    TeacherId        INT            NOT NULL,
    FirstName        VARCHAR(30)    NOT NULL,
    LastName         VARCHAR(30)    NOT NULL,
    Gender           CHAR(1)        NOT NULL,     -- M / F
    Email            VARCHAR(100)   NOT NULL,
    Phone            VARCHAR(15)    NULL,
    Designation      VARCHAR(30)    NOT NULL,
    DeptId           INT            NULL,         -- NULL: Principal / visiting faculty
    ReportsTo        INT            NULL,         -- TeacherId of their boss (HOD or Principal)
    ExperienceYears  TINYINT        NOT NULL,
    Salary           DECIMAL(10,2)  NOT NULL,     -- monthly, in rupees
    JoiningDate      DATE           NOT NULL,
    City             VARCHAR(30)    NOT NULL,
    CONSTRAINT PK_Teachers           PRIMARY KEY (TeacherId),
    CONSTRAINT UQ_Teachers_Email     UNIQUE (Email),
    CONSTRAINT FK_Teachers_Departments FOREIGN KEY (DeptId)    REFERENCES Departments (DeptId),
    CONSTRAINT FK_Teachers_ReportsTo   FOREIGN KEY (ReportsTo) REFERENCES Teachers (TeacherId)
);

/* ---------- 3. Students (child of Departments and Teachers) ---------- */
CREATE TABLE Students (
    StudentId        INT            NOT NULL,
    FirstName        VARCHAR(30)    NOT NULL,
    LastName         VARCHAR(30)    NOT NULL,
    Gender           CHAR(1)        NOT NULL,     -- M / F
    DateOfBirth      DATE           NOT NULL,
    Email            VARCHAR(100)   NOT NULL,
    Phone            VARCHAR(15)    NULL,
    City             VARCHAR(30)    NOT NULL,
    State            VARCHAR(30)    NOT NULL,
    DeptId           INT            NOT NULL,
    MentorId         INT            NULL,         -- NULL: mentor not assigned yet
    AdmissionYear    SMALLINT       NOT NULL,
    AdmissionType    VARCHAR(12)    NOT NULL,     -- CET / COMEDK / Management
    CGPA             DECIMAL(4,2)   NULL,         -- NULL: first-years, no results yet
    Backlogs         TINYINT        NOT NULL CONSTRAINT DF_Students_Backlogs DEFAULT 0,
    FeesPaid         DECIMAL(10,2)  NOT NULL,     -- this year, in rupees
    Status           VARCHAR(10)    NOT NULL,     -- Active / Inactive
    CONSTRAINT PK_Students             PRIMARY KEY (StudentId),
    CONSTRAINT UQ_Students_Email       UNIQUE (Email),
    CONSTRAINT FK_Students_Departments FOREIGN KEY (DeptId)   REFERENCES Departments (DeptId),
    CONSTRAINT FK_Students_Mentor      FOREIGN KEY (MentorId) REFERENCES Teachers (TeacherId)
);
GO

/* ---------- Data: parents first, then children ---------- */
INSERT INTO Departments (DeptId, DeptCode, DeptName, Block, EstablishedYear) VALUES
(1, 'CSE', 'Computer Science and Engineering', 'A', 1998),
(2, 'ISE', 'Information Science and Engineering', 'A', 2001),
(3, 'ECE', 'Electronics and Communication Engineering', 'B', 1998),
(4, 'EEE', 'Electrical and Electronics Engineering', 'B', 1999),
(5, 'ME', 'Mechanical Engineering', 'C', 1998),
(6, 'CV', 'Civil Engineering', 'C', 2000),
(7, 'AIML', 'Artificial Intelligence and Machine Learning', 'A', 2020),
(8, 'DS', 'Data Science', 'A', 2023),
(9, 'BT', 'Biotechnology', 'D', 2025);

-- Principal first: everyone else reports to someone who must already exist
INSERT INTO Teachers (TeacherId, FirstName, LastName, Gender, Email, Phone, Designation, DeptId, ReportsTo, ExperienceYears, Salary, JoiningDate, City) VALUES
(101, 'Ramesh', 'Kulkarni', 'M', 'ramesh.kulkarni@faculty.example.edu', '9845012345', 'Principal', NULL, NULL, 32, 245000.00, '1996-07-01', 'Bengaluru');

-- HODs and staff who report directly to the Principal
INSERT INTO Teachers (TeacherId, FirstName, LastName, Gender, Email, Phone, Designation, DeptId, ReportsTo, ExperienceYears, Salary, JoiningDate, City) VALUES
(102, 'Lakshmi', 'Iyer', 'F', 'lakshmi.iyer@faculty.example.edu', '9845023456', 'Professor', 1, 101, 26, 198000.00, '2001-08-01', 'Bengaluru'),
(106, 'Suresh', 'Patil', 'M', 'suresh.patil@faculty.example.edu', '9886034567', 'Professor', 2, 101, 21, 176000.00, '2005-07-15', 'Hubballi'),
(109, 'Meena', 'Rao', 'F', 'meena.rao@faculty.example.edu', '9741045678', 'Professor', 3, 101, 24, 189000.00, '2002-06-20', 'Mysuru'),
(112, 'Arvind', 'Deshpande', 'M', 'arvind.deshpande@faculty.example.edu', NULL, 'Professor', 4, 101, 19, 168000.00, '2007-01-10', 'Belagavi'),
(114, 'Joseph', 'Mathew', 'M', 'joseph.mathew@faculty.example.edu', '9447056789', 'Professor', 5, 101, 24, 187000.00, '2003-07-01', 'Kochi'),
(117, 'Kavitha', 'Reddy', 'F', 'kavitha.reddy@faculty.example.edu', '9848067890', 'Professor', 6, 101, 18, 165000.00, '2008-08-05', 'Hyderabad'),
(119, 'Nikhil', 'Joshi', 'M', 'nikhil.joshi@faculty.example.edu', '9822078901', 'Professor', 7, 101, 16, 172000.00, '2010-07-01', 'Pune'),
(122, 'Ayesha', 'Khan', 'F', 'ayesha.khan@faculty.example.edu', '9900089012', 'Assistant Professor', 8, 101, 3, 72000.00, '2023-08-01', 'Bengaluru'),
(123, 'Harish', 'Menon', 'M', 'harish.menon@faculty.example.edu', NULL, 'Visiting Faculty', NULL, 101, 20, 60000.00, '2025-01-06', 'Chennai');

-- Everyone else reports to their HOD
INSERT INTO Teachers (TeacherId, FirstName, LastName, Gender, Email, Phone, Designation, DeptId, ReportsTo, ExperienceYears, Salary, JoiningDate, City) VALUES
(103, 'Anil', 'Kumar', 'M', 'anil.kumar@faculty.example.edu', '9845090123', 'Associate Professor', 1, 102, 14, 128000.00, '2012-07-01', 'Bengaluru'),
(104, 'Deepa', 'Nair', 'F', 'deepa.nair@faculty.example.edu', '9845101234', 'Assistant Professor', 1, 102, 7, 86000.00, '2019-08-01', 'Mangaluru'),
(105, 'Rohit', 'Sharma', 'M', 'rohit.sharma@faculty.example.edu', '9810112345', 'Assistant Professor', 1, 102, 5, 78000.00, '2021-07-15', 'Delhi'),
(107, 'Pooja', 'Hegde', 'F', 'pooja.hegde@faculty.example.edu', '9845123456', 'Associate Professor', 2, 106, 12, 118000.00, '2014-07-01', 'Mangaluru'),
(108, 'Vikram', 'Singh', 'M', 'vikram.singh@faculty.example.edu', NULL, 'Assistant Professor', 2, 106, 6, 82000.00, '2020-08-01', 'Jaipur'),
(110, 'Sneha', 'Kulkarni', 'F', 'sneha.kulkarni@faculty.example.edu', '9900134567', 'Associate Professor', 3, 109, 11, 115000.00, '2015-07-01', 'Belagavi'),
(111, 'Prakash', 'Gowda', 'M', 'prakash.gowda@faculty.example.edu', '9886145678', 'Assistant Professor', 3, 109, 8, 90000.00, '2018-07-15', 'Mysuru'),
(113, 'Farhan', 'Ali', 'M', 'farhan.ali@faculty.example.edu', '9848156789', 'Assistant Professor', 4, 112, 4, 74000.00, '2022-08-01', 'Hyderabad'),
(115, 'Divya', 'Shetty', 'F', 'divya.shetty@faculty.example.edu', '9845167890', 'Associate Professor', 5, 114, 13, 121000.00, '2013-07-01', 'Udupi'),
(116, 'Manoj', 'Pillai', 'M', 'manoj.pillai@faculty.example.edu', '9447178901', 'Assistant Professor', 5, 114, 2, 68000.00, '2024-07-15', 'Kochi'),
(118, 'Rekha', 'Bhat', 'F', 'rekha.bhat@faculty.example.edu', NULL, 'Assistant Professor', 6, 117, 9, 95000.00, '2017-08-01', 'Mangaluru'),
(120, 'Sanjay', 'Verma', 'M', 'sanjay.verma@faculty.example.edu', '9839189012', 'Associate Professor', 7, 119, 10, 112000.00, '2016-07-01', 'Lucknow'),
(121, 'Neha', 'Gupta', 'F', 'neha.gupta@faculty.example.edu', '9826190123', 'Assistant Professor', 7, 119, 3, 72000.00, '2023-07-15', 'Indore');

-- Students 1001 to 1050
INSERT INTO Students (StudentId, FirstName, LastName, Gender, DateOfBirth, Email, Phone, City, State, DeptId, MentorId, AdmissionYear, AdmissionType, CGPA, Backlogs, FeesPaid, Status) VALUES
(1001, 'Faizan', 'Gupta', 'M', '2006-03-14', 'faizan.gupta001@student.example.edu', '6542606599', 'Delhi', 'Delhi', 5, 114, 2023, 'COMEDK', 8.42, 0, 205000.00, 'Active'),
(1002, 'Shreya', 'Hegde', 'F', '2009-04-19', 'shreya.hegde002@student.example.edu', '9597532429', 'Hubballi', 'Karnataka', 6, NULL, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1003, 'Ritu', 'Kumar', 'F', '2006-05-27', 'ritu.kumar003@student.example.edu', '7753618965', 'Hubballi', 'Karnataka', 7, 120, 2023, 'COMEDK', 7.14, 0, 205000.00, 'Active'),
(1004, 'Manish', 'Shetty', 'M', '2006-07-03', 'manish.shetty004@student.example.edu', '6602163740', 'Hyderabad', 'Telangana', 4, 113, 2023, 'COMEDK', 9.86, 0, 205000.00, 'Active'),
(1005, 'Vinay', 'Mukherjee', 'M', '2008-08-08', 'vinay.mukherjee005@student.example.edu', '7912963649', 'Bengaluru', 'Karnataka', 3, 110, 2025, 'CET', 7.30, 0, 98000.00, 'Active'),
(1006, 'Sahana', 'Bhat', 'F', '2005-01-23', 'sahana.bhat006@student.example.edu', '6857753570', 'Chennai', 'Tamil Nadu', 2, 107, 2023, 'CET', 7.33, 0, 98000.00, 'Active'),
(1007, 'Gautham', 'Chatterjee', 'M', '2007-03-01', 'gautham.chatterjee007@student.example.edu', '8908525205', 'Belagavi', 'Karnataka', 7, 121, 2025, 'CET', 6.13, 1, 98000.00, 'Active'),
(1008, 'Akash', 'Naik', 'M', '2006-04-07', 'akash.naik008@student.example.edu', '7122225601', 'Bengaluru', 'Karnataka', 2, 108, 2024, 'COMEDK', 7.93, 0, 102500.00, 'Inactive'),
(1009, 'Kiran', 'Menon', 'M', '2007-05-14', 'kiran.menon009@student.example.edu', '8922530146', 'Bengaluru', 'Karnataka', 2, 108, 2025, 'CET', 9.04, 0, 98000.00, 'Active'),
(1010, 'Vivek', 'Hegde', 'M', '2006-06-20', 'vivek.hegde010@student.example.edu', '6460964668', 'Bengaluru', 'Karnataka', 1, 105, 2024, 'CET', 7.06, 0, 98000.00, 'Active'),
(1011, 'Rahul', 'Sharma', 'M', '2008-07-26', 'rahul.sharma011@student.example.edu', '6807249467', 'Bengaluru', 'Karnataka', 1, NULL, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1012, 'Divya', 'Fernandes', 'F', '2007-09-02', 'divya.fernandes012@student.example.edu', '8108900073', 'Chennai', 'Tamil Nadu', 1, 104, 2025, 'CET', 8.78, 0, 98000.00, 'Active'),
(1013, 'Joel', 'Kulkarni', 'M', '2007-10-09', 'joel.kulkarni013@student.example.edu', '8034295151', 'Hyderabad', 'Telangana', 5, 114, 2025, 'COMEDK', 7.81, 0, 205000.00, 'Active'),
(1014, 'Tejas', 'Verma', 'M', '2005-11-15', 'tejas.verma014@student.example.edu', '8735310172', 'Hubballi', 'Karnataka', 1, 103, 2023, 'Management', 7.37, 0, 350000.00, 'Active'),
(1015, 'Arjun', 'Gupta', 'M', '2006-12-22', 'arjun.gupta015@student.example.edu', '6415372386', 'Hyderabad', 'Telangana', 2, 108, 2024, 'CET', 7.68, 0, 49000.00, 'Inactive'),
(1016, 'Anjali', 'Desai', 'F', '2007-01-28', 'anjali.desai016@student.example.edu', '8729434900', 'Pune', 'Maharashtra', 1, 102, 2024, 'CET', 8.44, 0, 98000.00, 'Active'),
(1017, 'Sneha', 'Iyer', 'F', '2008-03-05', 'sneha.iyer017@student.example.edu', '7680812970', 'Bengaluru', 'Karnataka', 7, 120, 2025, 'COMEDK', 6.47, 2, 205000.00, 'Inactive'),
(1018, 'Suhas', 'Joshi', 'M', '2007-04-12', 'suhas.joshi018@student.example.edu', '8639076474', 'Bengaluru', 'Karnataka', 2, 108, 2024, 'CET', 9.55, 0, 98000.00, 'Active'),
(1019, 'Pavan', 'Menon', 'M', '2008-05-18', 'pavan.menon019@student.example.edu', '6385286934', 'Bengaluru', 'Karnataka', 1, 102, 2025, 'CET', 6.91, 0, 98000.00, 'Active'),
(1020, 'Manish', 'Nair', 'M', '2008-06-24', 'manish.nair020@student.example.edu', '8529089603', 'Mumbai', 'Maharashtra', 5, 115, 2025, 'CET', 7.12, 0, 98000.00, 'Active'),
(1021, 'Pranav', 'Kumar', 'M', '2008-07-31', 'pranav.kumar021@student.example.edu', '9408313641', 'Kolkata', 'West Bengal', 2, 107, 2025, 'COMEDK', 7.75, 0, 205000.00, 'Active'),
(1022, 'Pallavi', 'Gupta', 'F', '2008-01-15', 'pallavi.gupta022@student.example.edu', '9536001522', 'Bengaluru', 'Karnataka', 2, NULL, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1023, 'Kavya', 'Sharma', 'F', '2006-02-21', 'kavya.sharma023@student.example.edu', '9992938966', 'Chennai', 'Tamil Nadu', 7, 119, 2024, 'Management', 5.98, 1, 350000.00, 'Active'),
(1024, 'Swathi', 'Kamath', 'F', '2006-03-30', 'swathi.kamath024@student.example.edu', '6982020925', 'Chennai', 'Tamil Nadu', 3, 110, 2024, 'COMEDK', 8.18, 0, 205000.00, 'Active'),
(1025, 'Meghana', 'Iyer', 'F', '2006-05-06', 'meghana.iyer025@student.example.edu', '8336694476', 'Mysuru', 'Karnataka', 7, 120, 2024, 'CET', 8.69, 0, 98000.00, 'Active'),
(1026, 'Nandini', 'Khan', 'F', '2006-06-12', 'nandini.khan026@student.example.edu', '7156756101', 'Kolkata', 'West Bengal', 4, 112, 2024, 'COMEDK', 7.64, 0, 205000.00, 'Active'),
(1027, 'Imran', 'Rao', 'M', '2005-07-19', 'imran.rao027@student.example.edu', '6172496253', 'Belagavi', 'Karnataka', 1, 103, 2023, 'CET', 6.86, 0, 98000.00, 'Active'),
(1028, 'Swathi', 'Kamath', 'F', '2007-08-25', 'swathi.kamath028@student.example.edu', '9479912613', 'Mangaluru', 'Karnataka', 3, 110, 2025, 'CET', 8.71, 0, 98000.00, 'Inactive'),
(1029, 'Darshan', 'Das', 'M', '2005-10-01', 'darshan.das029@student.example.edu', '9892338686', 'Belagavi', 'Karnataka', 3, 110, 2023, 'CET', 7.09, 0, 98000.00, 'Inactive'),
(1030, 'Manish', 'Jain', 'M', '2007-11-07', 'manish.jain030@student.example.edu', '6717534516', 'Bengaluru', 'Karnataka', 3, 110, 2025, 'CET', 7.58, 0, 98000.00, 'Active'),
(1031, 'Rohan', 'Rao', 'M', '2006-12-14', 'rohan.rao031@student.example.edu', '9928150712', 'Hubballi', 'Karnataka', 3, 110, 2024, 'CET', 7.37, 0, 98000.00, 'Active'),
(1032, 'Anjali', 'Naik', 'F', '2007-01-20', 'anjali.naik032@student.example.edu', '6017177803', 'Mangaluru', 'Karnataka', 5, 114, 2024, 'CET', 7.86, 0, 98000.00, 'Active'),
(1033, 'Akash', 'Jain', 'M', '2009-02-25', 'akash.jain033@student.example.edu', '7794154441', 'Mangaluru', 'Karnataka', 5, NULL, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1034, 'Vivek', 'Hegde', 'M', '2006-04-04', 'vivek.hegde034@student.example.edu', '6467136863', 'Bengaluru', 'Karnataka', 7, 121, 2023, 'CET', 7.73, 0, 98000.00, 'Active'),
(1035, 'Kavya', 'Verma', 'F', '2007-05-11', 'kavya.verma035@student.example.edu', '9609685224', 'Kolkata', 'West Bengal', 2, 106, 2024, 'CET', 7.77, 0, 98000.00, 'Inactive'),
(1036, 'Rahul', 'Jain', 'M', '2007-06-17', 'rahul.jain036@student.example.edu', '8538981285', 'Mumbai', 'Maharashtra', 7, 119, 2024, 'Management', 6.59, 1, 350000.00, 'Active'),
(1037, 'Ritu', 'Patil', 'F', '2007-07-24', 'ritu.patil037@student.example.edu', '6030177380', 'Chennai', 'Tamil Nadu', 1, 104, 2024, 'CET', 8.13, 0, 98000.00, 'Active'),
(1038, 'Varun', 'Mukherjee', 'M', '2006-01-07', 'varun.mukherjee038@student.example.edu', '9222000546', 'Chennai', 'Tamil Nadu', 6, 118, 2024, 'CET', 7.08, 0, 98000.00, 'Active'),
(1039, 'Kiran', 'Patil', 'M', '2006-02-13', 'kiran.patil039@student.example.edu', '7170171547', 'Bengaluru', 'Karnataka', 3, 109, 2024, 'CET', 6.87, 0, 98000.00, 'Active'),
(1040, 'Pavan', 'Chatterjee', 'M', '2005-03-22', 'pavan.chatterjee040@student.example.edu', '9570348919', 'Delhi', 'Delhi', 6, 117, 2023, 'COMEDK', 5.93, 1, 205000.00, 'Active'),
(1041, 'Pooja', 'Kulkarni', 'F', '2006-04-28', 'pooja.kulkarni041@student.example.edu', '9813528462', 'Bengaluru', 'Karnataka', 5, 114, 2024, 'CET', 9.80, 0, 98000.00, 'Active'),
(1042, 'Sana', 'Khan', 'F', '2007-06-04', 'sana.khan042@student.example.edu', '6519846013', 'Bengaluru', 'Karnataka', 2, 106, 2025, 'CET', 9.08, 0, 98000.00, 'Active'),
(1043, 'Ayesha', 'Chatterjee', 'F', '2005-07-11', 'ayesha.chatterjee043@student.example.edu', '6681332748', 'Chennai', 'Tamil Nadu', 3, 111, 2023, 'CET', 8.16, 0, 98000.00, 'Active'),
(1044, 'Varun', 'Shetty', 'M', '2007-08-17', 'varun.shetty044@student.example.edu', NULL, 'Belagavi', 'Karnataka', 2, 108, 2025, 'CET', 8.37, 0, 98000.00, 'Active'),
(1045, 'Nikhil', 'Chatterjee', 'M', '2008-09-22', 'nikhil.chatterjee045@student.example.edu', '6519471580', 'Hubballi', 'Karnataka', 7, NULL, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1046, 'Ritu', 'Gowda', 'F', '2008-10-29', 'ritu.gowda046@student.example.edu', '7546102639', 'Pune', 'Maharashtra', 2, NULL, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1047, 'Sneha', 'Prabhu', 'F', '2007-12-06', 'sneha.prabhu047@student.example.edu', '6413527675', 'Belagavi', 'Karnataka', 6, 117, 2025, 'CET', 7.83, 0, 98000.00, 'Active'),
(1048, 'Lavanya', 'Menon', 'F', '2006-01-12', 'lavanya.menon048@student.example.edu', '9180336546', 'Bengaluru', 'Karnataka', 4, 112, 2023, 'CET', 5.58, 1, 98000.00, 'Active'),
(1049, 'Siddharth', 'Jain', 'M', '2008-02-18', 'siddharth.jain049@student.example.edu', '7530506188', 'Bengaluru', 'Karnataka', 1, 104, 2025, 'CET', 9.55, 0, 98000.00, 'Active'),
(1050, 'Santosh', 'Kamath', 'M', '2008-03-26', 'santosh.kamath050@student.example.edu', '7941801706', 'Hyderabad', 'Telangana', 1, 102, 2025, 'CET', 8.54, 0, 98000.00, 'Active');

-- Students 1051 to 1100
INSERT INTO Students (StudentId, FirstName, LastName, Gender, DateOfBirth, Email, Phone, City, State, DeptId, MentorId, AdmissionYear, AdmissionType, CGPA, Backlogs, FeesPaid, Status) VALUES
(1051, 'Varsha', 'Agarwal', 'F', '2009-05-02', 'varsha.agarwal051@student.example.edu', '8097042683', 'Mumbai', 'Maharashtra', 6, NULL, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1052, 'Ayesha', 'Patil', 'F', '2008-06-08', 'ayesha.patil052@student.example.edu', '9800365587', 'Delhi', 'Delhi', 4, 112, 2025, 'Management', 7.70, 0, 350000.00, 'Active'),
(1053, 'Arjun', 'Shetty', 'M', '2007-07-16', 'arjun.shetty053@student.example.edu', '8814280849', 'Hyderabad', 'Telangana', 1, 105, 2024, 'Management', 7.99, 0, 350000.00, 'Active'),
(1054, 'Akash', 'Gowda', 'M', '2007-08-22', 'akash.gowda054@student.example.edu', '6987285987', 'Mangaluru', 'Karnataka', 6, 117, 2024, 'CET', 8.20, 0, 98000.00, 'Active'),
(1055, 'Vinay', 'Chatterjee', 'M', '2007-02-05', 'vinay.chatterjee055@student.example.edu', NULL, 'Bengaluru', 'Karnataka', 5, 115, 2025, 'COMEDK', 7.15, 0, 205000.00, 'Active'),
(1056, 'Nisha', 'Kumar', 'F', '2008-03-13', 'nisha.kumar056@student.example.edu', NULL, 'Hyderabad', 'Telangana', 1, NULL, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1057, 'Tanvi', 'Reddy', 'F', '2006-04-20', 'tanvi.reddy057@student.example.edu', '6610303070', 'Pune', 'Maharashtra', 7, 119, 2024, 'COMEDK', 5.94, 1, 205000.00, 'Active'),
(1058, 'Varsha', 'Shaikh', 'F', '2005-05-27', 'varsha.shaikh058@student.example.edu', '7470092488', 'Bengaluru', 'Karnataka', 2, 107, 2023, 'CET', 6.74, 1, 98000.00, 'Active'),
(1059, 'Rohan', 'Khan', 'M', '2007-07-03', 'rohan.khan059@student.example.edu', '7246657717', 'Kolkata', 'West Bengal', 3, 110, 2025, 'COMEDK', 7.64, 0, 205000.00, 'Active'),
(1060, 'Pavan', 'Sharma', 'M', '2005-08-09', 'pavan.sharma060@student.example.edu', '6815631962', 'Mumbai', 'Maharashtra', 5, 115, 2023, 'CET', 6.95, 0, 98000.00, 'Active'),
(1061, 'Isha', 'Bhat', 'F', '2007-09-15', 'isha.bhat061@student.example.edu', NULL, 'Bengaluru', 'Karnataka', 7, 121, 2025, 'COMEDK', 7.17, 0, 205000.00, 'Active'),
(1062, 'Priya', 'Sharma', 'F', '2006-10-22', 'priya.sharma062@student.example.edu', '8856983335', 'Bengaluru', 'Karnataka', 1, 103, 2024, 'CET', 9.08, 0, 98000.00, 'Active'),
(1063, 'Swathi', 'Verma', 'F', '2006-11-28', 'swathi.verma063@student.example.edu', '9950021132', 'Belagavi', 'Karnataka', 3, 111, 2024, 'CET', 7.40, 0, 98000.00, 'Active'),
(1064, 'Shreya', 'Naik', 'F', '2007-01-04', 'shreya.naik064@student.example.edu', '8015937779', 'Delhi', 'Delhi', 1, 102, 2024, 'CET', 8.04, 0, 98000.00, 'Active'),
(1065, 'Harsha', 'Hegde', 'M', '2008-02-10', 'harsha.hegde065@student.example.edu', '8478058769', 'Chennai', 'Tamil Nadu', 7, 120, 2025, 'COMEDK', 7.88, 0, 205000.00, 'Active'),
(1066, 'Pooja', 'Kamath', 'F', '2007-03-19', 'pooja.kamath066@student.example.edu', '6695486661', 'Belagavi', 'Karnataka', 7, 119, 2024, 'COMEDK', 6.39, 3, 102500.00, 'Inactive'),
(1067, 'Ritu', 'Agarwal', 'F', '2008-04-24', 'ritu.agarwal067@student.example.edu', '9020468735', 'Bengaluru', 'Karnataka', 3, 111, 2025, 'COMEDK', 7.06, 0, 205000.00, 'Active'),
(1068, 'Yash', 'Nair', 'M', '2008-05-31', 'yash.nair068@student.example.edu', '8028759487', 'Bengaluru', 'Karnataka', 1, 105, 2025, 'COMEDK', 7.53, 0, 205000.00, 'Active'),
(1069, 'Harsha', 'Fernandes', 'M', '2006-07-08', 'harsha.fernandes069@student.example.edu', '8690089641', 'Mysuru', 'Karnataka', 2, 107, 2023, 'COMEDK', 7.57, 0, 205000.00, 'Active'),
(1070, 'Spoorthi', 'Naik', 'F', '2009-08-13', 'spoorthi.naik070@student.example.edu', '6047232794', 'Mysuru', 'Karnataka', 1, 102, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1071, 'Rohan', 'Kulkarni', 'M', '2007-01-28', 'rohan.kulkarni071@student.example.edu', '7621383189', 'Bengaluru', 'Karnataka', 7, 120, 2025, 'CET', 6.77, 1, 98000.00, 'Active'),
(1072, 'Pavan', 'Joshi', 'M', '2007-03-06', 'pavan.joshi072@student.example.edu', '7940619483', 'Delhi', 'Delhi', 7, 120, 2025, 'Management', 7.07, 0, 350000.00, 'Active'),
(1073, 'Sana', 'Bhat', 'F', '2007-04-12', 'sana.bhat073@student.example.edu', '7451376612', 'Hyderabad', 'Telangana', 7, 119, 2025, 'CET', 8.79, 0, 49000.00, 'Inactive'),
(1074, 'Pranav', 'Prabhu', 'M', '2006-05-19', 'pranav.prabhu074@student.example.edu', '8706524211', 'Bengaluru', 'Karnataka', 6, 117, 2024, 'CET', 7.27, 0, 98000.00, 'Inactive'),
(1075, 'Neha', 'Shaikh', 'F', '2007-06-25', 'neha.shaikh075@student.example.edu', '8527069179', 'Bengaluru', 'Karnataka', 3, 111, 2025, 'COMEDK', 5.20, 1, 102500.00, 'Inactive'),
(1076, 'Keerthi', 'Iyer', 'F', '2008-07-31', 'keerthi.iyer076@student.example.edu', '8210740672', 'Bengaluru', 'Karnataka', 6, 117, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1077, 'Anjali', 'Gowda', 'F', '2005-09-07', 'anjali.gowda077@student.example.edu', '8575055280', 'Chennai', 'Tamil Nadu', 3, 111, 2023, 'COMEDK', 6.90, 0, 205000.00, 'Active'),
(1078, 'Neha', 'Das', 'F', '2005-10-14', 'neha.das078@student.example.edu', '8496616378', 'Hubballi', 'Karnataka', 6, 118, 2023, 'CET', 9.75, 0, 98000.00, 'Active'),
(1079, 'Aditya', 'Chatterjee', 'M', '2005-11-20', 'aditya.chatterjee079@student.example.edu', '9778260278', 'Kolkata', 'West Bengal', 2, 108, 2023, 'COMEDK', 8.12, 0, 205000.00, 'Active'),
(1080, 'Nisha', 'Reddy', 'F', '2005-12-27', 'nisha.reddy080@student.example.edu', '7803921674', 'Bengaluru', 'Karnataka', 3, 111, 2023, 'Management', 7.79, 0, 350000.00, 'Active'),
(1081, 'Harsha', 'Kumar', 'M', '2009-02-01', 'harsha.kumar081@student.example.edu', '7490645169', 'Bengaluru', 'Karnataka', 3, 109, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1082, 'Manish', 'Hegde', 'M', '2007-03-11', 'manish.hegde082@student.example.edu', '9318602839', 'Pune', 'Maharashtra', 3, 111, 2024, 'CET', 7.11, 0, 98000.00, 'Active'),
(1083, 'Lavanya', 'Jain', 'F', '2008-04-16', 'lavanya.jain083@student.example.edu', '7747965210', 'Belagavi', 'Karnataka', 5, 115, 2025, 'COMEDK', 7.87, 0, 205000.00, 'Active'),
(1084, 'Aditya', 'Pillai', 'M', '2008-05-23', 'aditya.pillai084@student.example.edu', '6516180529', 'Pune', 'Maharashtra', 1, 105, 2025, 'CET', 7.10, 0, 98000.00, 'Active'),
(1085, 'Shreyas', 'Das', 'M', '2006-06-30', 'shreyas.das085@student.example.edu', '9936018475', 'Chennai', 'Tamil Nadu', 1, 104, 2023, 'COMEDK', 7.20, 0, 205000.00, 'Active'),
(1086, 'Akash', 'Das', 'M', '2009-08-05', 'akash.das086@student.example.edu', '7711384303', 'Mumbai', 'Maharashtra', 7, 119, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1087, 'Rohan', 'Reddy', 'M', '2006-01-20', 'rohan.reddy087@student.example.edu', '7838970914', 'Bengaluru', 'Karnataka', 3, 111, 2024, 'CET', 9.16, 0, 98000.00, 'Active'),
(1088, 'Shreyas', 'Shetty', 'M', '2005-02-26', 'shreyas.shetty088@student.example.edu', '6788632171', 'Chennai', 'Tamil Nadu', 2, 106, 2023, 'CET', 7.00, 0, 98000.00, 'Active'),
(1089, 'Isha', 'Chatterjee', 'F', '2007-04-04', 'isha.chatterjee089@student.example.edu', '7818890469', 'Hyderabad', 'Telangana', 7, 121, 2025, 'COMEDK', 7.46, 0, 205000.00, 'Active'),
(1090, 'Bhavana', 'Naik', 'F', '2007-05-11', 'bhavana.naik090@student.example.edu', '8461153108', 'Mysuru', 'Karnataka', 2, 107, 2025, 'CET', 8.79, 0, 98000.00, 'Active'),
(1091, 'Bhavana', 'Shetty', 'F', '2005-06-17', 'bhavana.shetty091@student.example.edu', '8302221311', 'Pune', 'Maharashtra', 4, 112, 2023, 'CET', 6.00, 3, 98000.00, 'Inactive'),
(1092, 'Manish', 'Hegde', 'M', '2005-07-24', 'manish.hegde092@student.example.edu', '8135615593', 'Pune', 'Maharashtra', 1, 103, 2023, 'CET', 7.61, 0, 98000.00, 'Active'),
(1093, 'Fatima', 'Gowda', 'F', '2005-08-30', 'fatima.gowda093@student.example.edu', '6872118622', 'Belagavi', 'Karnataka', 1, 102, 2023, 'Management', 7.50, 0, 350000.00, 'Active'),
(1094, 'Abhishek', 'Shaikh', 'M', '2005-10-06', 'abhishek.shaikh094@student.example.edu', '7011326954', 'Mysuru', 'Karnataka', 5, 115, 2023, 'COMEDK', 7.30, 0, 205000.00, 'Active'),
(1095, 'Varun', 'Menon', 'M', '2005-11-12', 'varun.menon095@student.example.edu', '9010601456', 'Bengaluru', 'Karnataka', 2, 106, 2023, 'CET', 7.97, 0, 98000.00, 'Active'),
(1096, 'Divya', 'Patil', 'F', '2007-12-19', 'divya.patil096@student.example.edu', '7937393162', 'Vijayawada', 'Andhra Pradesh', 2, 107, 2025, 'COMEDK', 7.68, 0, 205000.00, 'Active'),
(1097, 'Mohammed', 'Menon', 'M', '2009-01-24', 'mohammed.menon097@student.example.edu', '9567519348', 'Vijayawada', 'Andhra Pradesh', 7, 120, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1098, 'Santosh', 'Verma', 'M', '2006-03-03', 'santosh.verma098@student.example.edu', '6345603607', 'Pune', 'Maharashtra', 5, 114, 2023, 'COMEDK', 7.10, 0, 205000.00, 'Active'),
(1099, 'Varun', 'Das', 'M', '2006-04-09', 'varun.das099@student.example.edu', NULL, 'Bengaluru', 'Karnataka', 5, 115, 2023, 'Management', 6.46, 2, 350000.00, 'Inactive'),
(1100, 'Akash', 'Gowda', 'M', '2008-05-15', 'akash.gowda100@student.example.edu', '7537492391', 'Bengaluru', 'Karnataka', 1, 105, 2025, 'COMEDK', 9.71, 0, 205000.00, 'Active');

-- Students 1101 to 1150
INSERT INTO Students (StudentId, FirstName, LastName, Gender, DateOfBirth, Email, Phone, City, State, DeptId, MentorId, AdmissionYear, AdmissionType, CGPA, Backlogs, FeesPaid, Status) VALUES
(1101, 'Ajay', 'Hegde', 'M', '2008-06-21', 'ajay.hegde101@student.example.edu', '6426202234', 'Hyderabad', 'Telangana', 1, 103, 2025, 'CET', 7.64, 0, 98000.00, 'Active'),
(1102, 'Karthik', 'Joshi', 'M', '2006-07-29', 'karthik.joshi102@student.example.edu', '6323245517', 'Pune', 'Maharashtra', 7, 121, 2023, 'CET', 6.49, 4, 49000.00, 'Inactive'),
(1103, 'Aditya', 'Joshi', 'M', '2007-01-12', 'aditya.joshi103@student.example.edu', '7232413499', 'Delhi', 'Delhi', 4, 112, 2025, 'COMEDK', 6.83, 0, 205000.00, 'Active'),
(1104, 'Divya', 'Nair', 'F', '2007-02-18', 'divya.nair104@student.example.edu', '8600148168', 'Hubballi', 'Karnataka', 1, 103, 2025, 'COMEDK', 9.55, 0, 205000.00, 'Active'),
(1105, 'Mohammed', 'Das', 'M', '2006-03-27', 'mohammed.das105@student.example.edu', '9948593112', 'Chennai', 'Tamil Nadu', 3, 109, 2024, 'CET', 7.53, 0, 98000.00, 'Active'),
(1106, 'Pooja', 'Chatterjee', 'F', '2006-05-03', 'pooja.chatterjee106@student.example.edu', '8627163502', 'Mumbai', 'Maharashtra', 2, 106, 2024, 'Management', 7.93, 0, 350000.00, 'Active'),
(1107, 'Rahul', 'Iyer', 'M', '2005-06-09', 'rahul.iyer107@student.example.edu', '8600556294', 'Belagavi', 'Karnataka', 3, 111, 2023, 'CET', 7.96, 0, 98000.00, 'Active'),
(1108, 'Aishwarya', 'Kumar', 'F', '2008-07-15', 'aishwarya.kumar108@student.example.edu', '7303256630', 'Bengaluru', 'Karnataka', 7, 119, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1109, 'Nikhil', 'Khan', 'M', '2005-08-22', 'nikhil.khan109@student.example.edu', '8821225214', 'Hubballi', 'Karnataka', 1, 105, 2023, 'Management', 7.34, 0, 350000.00, 'Active'),
(1110, 'Ayesha', 'Nair', 'F', '2006-09-28', 'ayesha.nair110@student.example.edu', '7378392289', 'Hyderabad', 'Telangana', 5, 114, 2024, 'COMEDK', 6.86, 0, 205000.00, 'Active'),
(1111, 'Sneha', 'Fernandes', 'F', '2006-11-04', 'sneha.fernandes111@student.example.edu', '9178270012', 'Delhi', 'Delhi', 5, 115, 2024, 'CET', 8.85, 0, 98000.00, 'Active'),
(1112, 'Rohan', 'Verma', 'M', '2005-12-11', 'rohan.verma112@student.example.edu', '6255579903', 'Chennai', 'Tamil Nadu', 2, 107, 2023, 'CET', 7.55, 0, 98000.00, 'Active'),
(1113, 'Kiran', 'Shaikh', 'M', '2006-01-17', 'kiran.shaikh113@student.example.edu', '8904877608', 'Bengaluru', 'Karnataka', 2, 106, 2023, 'Management', 6.09, 2, 175000.00, 'Inactive'),
(1114, 'Neha', 'Joshi', 'F', '2008-02-23', 'neha.joshi114@student.example.edu', '6888822300', 'Bengaluru', 'Karnataka', 7, 120, 2025, 'CET', 7.85, 0, 98000.00, 'Active'),
(1115, 'Imran', 'Fernandes', 'M', '2008-03-31', 'imran.fernandes115@student.example.edu', '8454658711', 'Hubballi', 'Karnataka', 3, 109, 2025, 'CET', 6.53, 1, 98000.00, 'Active'),
(1116, 'Vinay', 'Shaikh', 'M', '2008-05-07', 'vinay.shaikh116@student.example.edu', '9040656894', 'Vijayawada', 'Andhra Pradesh', 1, 105, 2025, 'CET', 5.57, 4, 98000.00, 'Inactive'),
(1117, 'Anjali', 'Verma', 'F', '2007-06-14', 'anjali.verma117@student.example.edu', '8936301866', 'Mangaluru', 'Karnataka', 2, 107, 2024, 'CET', 7.05, 0, 98000.00, 'Active'),
(1118, 'Riya', 'Pillai', 'F', '2008-07-20', 'riya.pillai118@student.example.edu', '6892412216', 'Hubballi', 'Karnataka', 1, 102, 2025, 'COMEDK', 6.95, 0, 205000.00, 'Active'),
(1119, 'Tanvi', 'Khan', 'F', '2005-01-04', 'tanvi.khan119@student.example.edu', '8818258578', 'Bengaluru', 'Karnataka', 2, 106, 2023, 'Management', 7.87, 0, 350000.00, 'Active'),
(1120, 'Abhishek', 'Shetty', 'M', '2005-02-10', 'abhishek.shetty120@student.example.edu', '6237872677', 'Pune', 'Maharashtra', 6, 118, 2023, 'COMEDK', 7.43, 0, 205000.00, 'Active'),
(1121, 'Pranav', 'Hegde', 'M', '2006-03-19', 'pranav.hegde121@student.example.edu', '8684531128', 'Bengaluru', 'Karnataka', 6, 117, 2024, 'CET', 9.65, 0, 98000.00, 'Active'),
(1122, 'Shreyas', 'Mukherjee', 'M', '2008-04-24', 'shreyas.mukherjee122@student.example.edu', '7568929119', 'Hubballi', 'Karnataka', 5, 115, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1123, 'Varun', 'Patil', 'M', '2007-06-01', 'varun.patil123@student.example.edu', '8197831510', 'Bengaluru', 'Karnataka', 1, 102, 2025, 'Management', 6.56, 1, 350000.00, 'Active'),
(1124, 'Harsha', 'Gupta', 'M', '2006-07-08', 'harsha.gupta124@student.example.edu', '7974615698', 'Pune', 'Maharashtra', 3, 111, 2024, 'COMEDK', 8.58, 0, 205000.00, 'Active'),
(1125, 'Varun', 'Shetty', 'M', '2005-08-14', 'varun.shetty125@student.example.edu', '8406043538', 'Bengaluru', 'Karnataka', 1, 102, 2023, 'CET', 6.21, 4, 49000.00, 'Inactive'),
(1126, 'Vinay', 'Gowda', 'M', '2007-09-20', 'vinay.gowda126@student.example.edu', '6274089445', 'Hyderabad', 'Telangana', 2, 106, 2025, 'CET', 7.71, 0, 98000.00, 'Active'),
(1127, 'Pooja', 'Iyer', 'F', '2007-10-27', 'pooja.iyer127@student.example.edu', '9340787693', 'Belagavi', 'Karnataka', 7, 120, 2025, 'CET', 8.76, 0, 98000.00, 'Active'),
(1128, 'Kavya', 'Prabhu', 'F', '2005-12-03', 'kavya.prabhu128@student.example.edu', '9087599107', 'Bengaluru', 'Karnataka', 1, 103, 2023, 'COMEDK', 8.87, 0, 205000.00, 'Active'),
(1129, 'Sana', 'Kamath', 'F', '2009-01-08', 'sana.kamath129@student.example.edu', '8757763578', 'Mysuru', 'Karnataka', 6, 117, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1130, 'Riya', 'Kumar', 'F', '2009-02-14', 'riya.kumar130@student.example.edu', '8096572807', 'Hubballi', 'Karnataka', 3, 111, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1131, 'Bhavana', 'Khan', 'F', '2007-03-24', 'bhavana.khan131@student.example.edu', '9764229943', 'Kolkata', 'West Bengal', 4, 112, 2024, 'CET', 7.32, 0, 98000.00, 'Active'),
(1132, 'Priya', 'Singh', 'F', '2006-04-30', 'priya.singh132@student.example.edu', '8706698391', 'Mangaluru', 'Karnataka', 4, 112, 2023, 'CET', 8.46, 0, 98000.00, 'Active'),
(1133, 'Rahul', 'Mukherjee', 'M', '2009-06-05', 'rahul.mukherjee133@student.example.edu', '9039507624', 'Pune', 'Maharashtra', 5, 114, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1134, 'Riya', 'Desai', 'F', '2007-07-13', 'riya.desai134@student.example.edu', '9890693721', 'Vijayawada', 'Andhra Pradesh', 2, 108, 2024, 'CET', 7.85, 0, 49000.00, 'Inactive'),
(1135, 'Imran', 'Iyer', 'M', '2007-08-19', 'imran.iyer135@student.example.edu', '6115944625', 'Belagavi', 'Karnataka', 4, 113, 2024, 'CET', 8.02, 0, 98000.00, 'Inactive'),
(1136, 'Sneha', 'Khan', 'F', '2006-02-02', 'sneha.khan136@student.example.edu', '8537402272', 'Hubballi', 'Karnataka', 4, 113, 2024, 'CET', 7.49, 0, 98000.00, 'Active'),
(1137, 'Sahana', 'Nair', 'F', '2005-03-11', 'sahana.nair137@student.example.edu', '9018724087', 'Bengaluru', 'Karnataka', 1, 105, 2023, 'COMEDK', 8.75, 0, 205000.00, 'Active'),
(1138, 'Shreyas', 'Gupta', 'M', '2005-04-17', 'shreyas.gupta138@student.example.edu', '8094070562', 'Hyderabad', 'Telangana', 1, 105, 2023, 'CET', 8.00, 0, 98000.00, 'Active'),
(1139, 'Ananya', 'Agarwal', 'F', '2006-05-24', 'ananya.agarwal139@student.example.edu', '8611400518', 'Hubballi', 'Karnataka', 3, 111, 2024, 'Management', 7.61, 0, 350000.00, 'Active'),
(1140, 'Shreyas', 'Sharma', 'M', '2008-06-29', 'shreyas.sharma140@student.example.edu', '6769945554', 'Bengaluru', 'Karnataka', 1, 105, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1141, 'Pavan', 'Mukherjee', 'M', '2005-08-06', 'pavan.mukherjee141@student.example.edu', '7239837331', 'Delhi', 'Delhi', 7, 120, 2023, 'CET', 8.54, 0, 98000.00, 'Active'),
(1142, 'Joel', 'Kumar', 'M', '2005-09-12', 'joel.kumar142@student.example.edu', '8109791417', 'Pune', 'Maharashtra', 3, 109, 2023, 'COMEDK', 7.49, 0, 205000.00, 'Active'),
(1143, 'Darshan', 'Shaikh', 'M', '2007-10-19', 'darshan.shaikh143@student.example.edu', NULL, 'Mumbai', 'Maharashtra', 3, 110, 2025, 'CET', 8.66, 0, 49000.00, 'Inactive'),
(1144, 'Santosh', 'Jain', 'M', '2007-11-25', 'santosh.jain144@student.example.edu', '7050887388', 'Chennai', 'Tamil Nadu', 1, 102, 2025, 'CET', 7.19, 0, 98000.00, 'Active'),
(1145, 'Vivek', 'Nair', 'M', '2006-01-01', 'vivek.nair145@student.example.edu', '8314325447', 'Hubballi', 'Karnataka', 6, 117, 2023, 'Management', 7.02, 0, 350000.00, 'Active'),
(1146, 'Isha', 'Sharma', 'F', '2008-02-07', 'isha.sharma146@student.example.edu', '6771031051', 'Mysuru', 'Karnataka', 6, 117, 2025, 'COMEDK', 6.97, 0, 205000.00, 'Active'),
(1147, 'Nikhil', 'Agarwal', 'M', '2008-03-15', 'nikhil.agarwal147@student.example.edu', '7087434842', 'Bengaluru', 'Karnataka', 5, 114, 2025, 'CET', 6.34, 1, 98000.00, 'Active'),
(1148, 'Manish', 'Chatterjee', 'M', '2007-04-22', 'manish.chatterjee148@student.example.edu', '6002470621', 'Hubballi', 'Karnataka', 1, 103, 2024, 'CET', 7.13, 0, 98000.00, 'Active'),
(1149, 'Arjun', 'Das', 'M', '2008-05-28', 'arjun.das149@student.example.edu', '9999077730', 'Bengaluru', 'Karnataka', 1, 104, 2025, 'COMEDK', 7.49, 0, 205000.00, 'Active'),
(1150, 'Vivek', 'Gowda', 'M', '2008-07-04', 'vivek.gowda150@student.example.edu', '7788573160', 'Chennai', 'Tamil Nadu', 3, 109, 2025, 'COMEDK', 6.75, 1, 205000.00, 'Active');

-- Students 1151 to 1200
INSERT INTO Students (StudentId, FirstName, LastName, Gender, DateOfBirth, Email, Phone, City, State, DeptId, MentorId, AdmissionYear, AdmissionType, CGPA, Backlogs, FeesPaid, Status) VALUES
(1151, 'Rahul', 'Sharma', 'M', '2009-08-10', 'rahul.sharma151@student.example.edu', NULL, 'Delhi', 'Delhi', 3, 110, 2026, 'Management', NULL, 0, 350000.00, 'Inactive'),
(1152, 'Aishwarya', 'Gupta', 'F', '2006-01-25', 'aishwarya.gupta152@student.example.edu', '8333159281', 'Bengaluru', 'Karnataka', 3, 111, 2024, 'CET', 8.08, 0, 98000.00, 'Active'),
(1153, 'Riya', 'Sharma', 'F', '2008-03-02', 'riya.sharma153@student.example.edu', NULL, 'Belagavi', 'Karnataka', 5, 114, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1154, 'Vivek', 'Gowda', 'M', '2008-04-08', 'vivek.gowda154@student.example.edu', '9524396735', 'Pune', 'Maharashtra', 2, 108, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1155, 'Kiran', 'Shaikh', 'M', '2005-05-16', 'kiran.shaikh155@student.example.edu', '8884217064', 'Mysuru', 'Karnataka', 7, 120, 2023, 'COMEDK', 7.30, 0, 205000.00, 'Active'),
(1156, 'Nisha', 'Shaikh', 'F', '2007-06-22', 'nisha.shaikh156@student.example.edu', '7913176611', 'Hubballi', 'Karnataka', 2, 107, 2025, 'COMEDK', 6.72, 1, 205000.00, 'Active'),
(1157, 'Rohan', 'Khan', 'M', '2007-07-29', 'rohan.khan157@student.example.edu', '8755148991', 'Mysuru', 'Karnataka', 4, 113, 2025, 'CET', 8.31, 0, 98000.00, 'Active'),
(1158, 'Harsha', 'Pillai', 'M', '2007-09-04', 'harsha.pillai158@student.example.edu', '9188464496', 'Kochi', 'Kerala', 1, 105, 2025, 'CET', 7.83, 0, 98000.00, 'Active'),
(1159, 'Akash', 'Verma', 'M', '2006-10-11', 'akash.verma159@student.example.edu', '8243168101', 'Pune', 'Maharashtra', 1, 103, 2024, 'CET', 9.55, 0, 98000.00, 'Active'),
(1160, 'Karthik', 'Naik', 'M', '2005-11-17', 'karthik.naik160@student.example.edu', '7798026763', 'Hubballi', 'Karnataka', 1, 102, 2023, 'CET', 6.13, 1, 98000.00, 'Active'),
(1161, 'Nisha', 'Shetty', 'F', '2006-12-24', 'nisha.shetty161@student.example.edu', NULL, 'Bengaluru', 'Karnataka', 4, 113, 2024, 'CET', 7.33, 0, 98000.00, 'Active'),
(1162, 'Pranav', 'Gowda', 'M', '2008-01-30', 'pranav.gowda162@student.example.edu', '8141231575', 'Delhi', 'Delhi', 5, 115, 2025, 'CET', 9.65, 0, 98000.00, 'Active'),
(1163, 'Yash', 'Pillai', 'M', '2009-03-07', 'yash.pillai163@student.example.edu', '9820635560', 'Bengaluru', 'Karnataka', 5, 114, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1164, 'Pavan', 'Verma', 'M', '2008-04-13', 'pavan.verma164@student.example.edu', '9810128405', 'Bengaluru', 'Karnataka', 2, 108, 2025, 'Management', 7.61, 0, 350000.00, 'Active'),
(1165, 'Aditya', 'Nair', 'M', '2007-05-21', 'aditya.nair165@student.example.edu', '6522817385', 'Kochi', 'Kerala', 4, 113, 2024, 'CET', 9.06, 0, 98000.00, 'Active'),
(1166, 'Neha', 'Patil', 'F', '2008-06-26', 'neha.patil166@student.example.edu', '8083663423', 'Hyderabad', 'Telangana', 7, 120, 2025, 'CET', 8.33, 0, 98000.00, 'Active'),
(1167, 'Shreya', 'Sharma', 'F', '2008-08-02', 'shreya.sharma167@student.example.edu', '6674664344', 'Chennai', 'Tamil Nadu', 1, 102, 2025, 'CET', 7.13, 0, 98000.00, 'Active'),
(1168, 'Anjali', 'Iyer', 'F', '2008-01-17', 'anjali.iyer168@student.example.edu', '9315824374', 'Mysuru', 'Karnataka', 1, 104, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1169, 'Deepika', 'Shaikh', 'F', '2006-02-23', 'deepika.shaikh169@student.example.edu', '7701747210', 'Bengaluru', 'Karnataka', 3, 110, 2024, 'Management', 7.18, 0, 350000.00, 'Active'),
(1170, 'Siddharth', 'Menon', 'M', '2006-04-01', 'siddharth.menon170@student.example.edu', NULL, 'Bengaluru', 'Karnataka', 6, 118, 2024, 'Management', 8.96, 0, 350000.00, 'Active'),
(1171, 'Ananya', 'Patil', 'F', '2008-05-07', 'ananya.patil171@student.example.edu', '9397371203', 'Bengaluru', 'Karnataka', 1, 105, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1172, 'Meghana', 'Kulkarni', 'F', '2008-06-13', 'meghana.kulkarni172@student.example.edu', '9490595765', 'Mysuru', 'Karnataka', 4, 113, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1173, 'Varun', 'Shaikh', 'M', '2005-07-21', 'varun.shaikh173@student.example.edu', '9051103055', 'Vijayawada', 'Andhra Pradesh', 7, 119, 2023, 'COMEDK', 7.57, 0, 205000.00, 'Active'),
(1174, 'Aditya', 'Kamath', 'M', '2007-08-27', 'aditya.kamath174@student.example.edu', '7188538373', 'Kolkata', 'West Bengal', 4, 112, 2025, 'CET', 6.44, 3, 98000.00, 'Inactive'),
(1175, 'Joel', 'Joshi', 'M', '2007-10-03', 'joel.joshi175@student.example.edu', '7096522362', 'Hubballi', 'Karnataka', 6, 117, 2025, 'Management', 7.28, 0, 350000.00, 'Active'),
(1176, 'Aishwarya', 'Das', 'F', '2007-11-09', 'aishwarya.das176@student.example.edu', '7595319016', 'Hyderabad', 'Telangana', 6, 118, 2025, 'CET', 7.71, 0, 98000.00, 'Active'),
(1177, 'Sahana', 'Menon', 'F', '2008-12-15', 'sahana.menon177@student.example.edu', '7410811374', 'Mangaluru', 'Karnataka', 1, 105, 2026, 'Management', NULL, 0, 350000.00, 'Active'),
(1178, 'Tejas', 'Chatterjee', 'M', '2006-01-22', 'tejas.chatterjee178@student.example.edu', '6092593458', 'Bengaluru', 'Karnataka', 3, 109, 2023, 'CET', 6.91, 0, 98000.00, 'Active'),
(1179, 'Deepika', 'Fernandes', 'F', '2006-02-28', 'deepika.fernandes179@student.example.edu', '8074672245', 'Hyderabad', 'Telangana', 4, 113, 2023, 'Management', 7.26, 0, 350000.00, 'Active'),
(1180, 'Kiran', 'Reddy', 'M', '2007-04-06', 'kiran.reddy180@student.example.edu', NULL, 'Chennai', 'Tamil Nadu', 5, 115, 2024, 'Management', 6.77, 2, 175000.00, 'Inactive'),
(1181, 'Tanvi', 'Singh', 'F', '2009-05-12', 'tanvi.singh181@student.example.edu', NULL, 'Bengaluru', 'Karnataka', 3, 110, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1182, 'Aishwarya', 'Nair', 'F', '2006-06-19', 'aishwarya.nair182@student.example.edu', '9907550988', 'Belagavi', 'Karnataka', 5, 115, 2023, 'COMEDK', 9.55, 0, 205000.00, 'Active'),
(1183, 'Varun', 'Hegde', 'M', '2007-07-26', 'varun.hegde183@student.example.edu', '7481723287', 'Bengaluru', 'Karnataka', 4, 112, 2024, 'CET', 8.49, 0, 49000.00, 'Inactive'),
(1184, 'Nikhil', 'Das', 'M', '2007-01-09', 'nikhil.das184@student.example.edu', '6483032762', 'Chennai', 'Tamil Nadu', 1, 104, 2025, 'CET', 8.11, 0, 98000.00, 'Active'),
(1185, 'Tejas', 'Prabhu', 'M', '2008-02-15', 'tejas.prabhu185@student.example.edu', '7396911911', 'Chennai', 'Tamil Nadu', 7, 121, 2026, 'COMEDK', NULL, 0, 205000.00, 'Active'),
(1186, 'Pallavi', 'Shetty', 'F', '2006-03-24', 'pallavi.shetty186@student.example.edu', '6054711590', 'Belagavi', 'Karnataka', 6, 117, 2024, 'CET', 8.15, 0, 98000.00, 'Active'),
(1187, 'Darshan', 'Prabhu', 'M', '2008-04-29', 'darshan.prabhu187@student.example.edu', '8934014570', 'Mysuru', 'Karnataka', 1, 104, 2026, 'CET', NULL, 0, 98000.00, 'Active'),
(1188, 'Abhishek', 'Kulkarni', 'M', '2006-06-06', 'abhishek.kulkarni188@student.example.edu', '7104686462', 'Pune', 'Maharashtra', 2, 107, 2024, 'CET', 8.59, 0, 98000.00, 'Active'),
(1189, 'Pavan', 'Desai', 'M', '2007-07-13', 'pavan.desai189@student.example.edu', '6983603863', 'Bengaluru', 'Karnataka', 6, 118, 2025, 'CET', 6.90, 0, 98000.00, 'Active'),
(1190, 'Harini', 'Naik', 'F', '2006-08-19', 'harini.naik190@student.example.edu', '8328997984', 'Bengaluru', 'Karnataka', 1, 102, 2024, 'CET', 8.77, 0, 98000.00, 'Active'),
(1191, 'Pooja', 'Naik', 'F', '2005-09-25', 'pooja.naik191@student.example.edu', '7697107347', 'Pune', 'Maharashtra', 4, 113, 2023, 'Management', 6.63, 2, 350000.00, 'Inactive'),
(1192, 'Aarav', 'Singh', 'M', '2005-11-01', 'aarav.singh192@student.example.edu', '9439227887', 'Chennai', 'Tamil Nadu', 5, 115, 2023, 'CET', 6.97, 0, 49000.00, 'Inactive'),
(1193, 'Pavan', 'Kamath', 'M', '2006-12-08', 'pavan.kamath193@student.example.edu', '8067499441', 'Mysuru', 'Karnataka', 7, 120, 2024, 'CET', 7.93, 0, 49000.00, 'Inactive'),
(1194, 'Tanvi', 'Kamath', 'F', '2006-01-14', 'tanvi.kamath194@student.example.edu', '7054200199', 'Chennai', 'Tamil Nadu', 6, 118, 2023, 'CET', 8.54, 0, 98000.00, 'Inactive'),
(1195, 'Santosh', 'Menon', 'M', '2006-02-20', 'santosh.menon195@student.example.edu', '7076994170', 'Vijayawada', 'Andhra Pradesh', 5, 115, 2023, 'CET', 6.89, 0, 98000.00, 'Active'),
(1196, 'Vivek', 'Singh', 'M', '2006-03-29', 'vivek.singh196@student.example.edu', '8917573446', 'Hubballi', 'Karnataka', 5, 115, 2023, 'CET', 8.50, 0, 98000.00, 'Active'),
(1197, 'Joel', 'Gupta', 'M', '2007-05-05', 'joel.gupta197@student.example.edu', '7689701322', 'Bengaluru', 'Karnataka', 7, 119, 2024, 'CET', 9.55, 0, 98000.00, 'Active'),
(1198, 'Ritu', 'Prabhu', 'F', '2006-06-11', 'ritu.prabhu198@student.example.edu', NULL, 'Hyderabad', 'Telangana', 2, 108, 2023, 'Management', 6.65, 4, 350000.00, 'Inactive'),
(1199, 'Isha', 'Agarwal', 'F', '2006-07-18', 'isha.agarwal199@student.example.edu', '7753872967', 'Bengaluru', 'Karnataka', 4, 112, 2023, 'CET', 7.62, 0, 98000.00, 'Active'),
(1200, 'Priya', 'Fernandes', 'F', '2006-01-01', 'priya.fernandes200@student.example.edu', NULL, 'Mangaluru', 'Karnataka', 1, 103, 2024, 'COMEDK', 7.27, 0, 205000.00, 'Active');

GO

/* Quick check: should show 9, 23 and 200 */
SELECT (SELECT COUNT(*) FROM Departments) AS Departments,
       (SELECT COUNT(*) FROM Teachers)    AS Teachers,
       (SELECT COUNT(*) FROM Students)    AS Students;
GO

SET NOEXEC OFF;   -- back to normal (only matters if the script stopped above)
GO
