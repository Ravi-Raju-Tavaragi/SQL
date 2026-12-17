-- HW1. [Simple] Show every column of the Teachers table.
--      Table: Teachers
SELECT *
FROM Teachers;


-- HW2. [Simple] The transport office needs each student's FirstName, LastName, City and State.
--      Table: Students
SELECT
    FirstName,
    LastName,
    City,
    State
FROM Students;

-- HW3. [Simple] Show each department's DeptName and the Block it is located in.
--      Table: Departments
SELECT
    DeptName,
    Block
FROM Departments;

-- HW4. [Simple] Show each student's StudentId, FirstName, AdmissionYear and AdmissionType.
--      Table: Students
SELECT
    StudentId,
    FirstName,
    AdmissionYear,
    AdmissionType
FROM Students;

-- HW5. [Simple] Show each teacher's FirstName and Phone. Display the Phone column with the heading [Contact Number].
--      Table: Teachers
SELECT
    FirstName,
    Phone AS [Contact Number]
FROM Teachers;

-- HW6. [Medium] Fees are paid in two equal parts, one per semester. Show each student's FirstName, FeesPaid,
--      and the amount per semester in a column called FeesPerSemester.
--      Table: Students
SELECT
    FirstName,
    FeesPaid,
    FeesPaid / 2 AS FeesPerSemester
FROM Students;

-- HW7. [Medium] Show each teacher's FirstName, ExperienceYears, and their experience in months
--      in a column called ExperienceMonths.
--SELECT
    SELECT
    FirstName,
    ExperienceYears,
    ExperienceYears * 12 AS ExperienceMonths
    FROM Teachers;


-- HW8. [Medium] A BE degree takes 4 years. Show each student's FirstName, AdmissionYear, and the year
--      they are expected to graduate in a column called GraduationYear.
--      Table: Students
SELECT
    FirstName,
    AdmissionYear,
    AdmissionYear + 4 AS GraduationYear
FROM Students;

-- HW9. [Medium] Show each teacher's full name (first name, a space, last name) in one column called
--      TeacherName, along with their Designation.
--      Table: Teachers
SELECT
    CONCAT(FirstName, ' ', LastName) AS TeacherName,
    Designation
FROM Teachers;

-- HW10. [Medium] For the notice board, show every department in one column called Department,
--       in the form  CSE - Computer Science and Engineering.
--       Table: Departments
SELECT
    CONCAT(DeptCode, ' - ', DeptName) AS Department
FROM Departments;

-- HW11. [Medium] Show each student's FirstName and LastName, and one column called Location
--       in the form  Mysuru, Karnataka.
--       Table: Students
SELECT
    FirstName,
    LastName,
    CONCAT(City, ', ', State) AS Location
FROM Students;

-- HW12. [Medium] A month has 26 working days. Show each teacher's FirstName, monthly Salary, and the
--       salary per working day in a column called DailySalary.
--       Table: Teachers
SELECT
    FirstName,
    Salary,
    Salary / 26.0 AS DailySalary
FROM Teachers;

-- HW13. [Medium] House rent allowance (HRA) is 20% of the monthly salary. Show each teacher's FirstName,
--       Salary, the HRA amount in a column called HRA, and Salary plus HRA in a column called GrossSalary.
--       Table: Teachers
SELECT
    FirstName,
    Salary,
    Salary * 0.20 AS HRA,
    Salary + (Salary * 0.20) AS GrossSalary
FROM Teachers;

-- HW14. [Medium] Next year every student gets a 10% fee concession. Show each student's FirstName,
--       FeesPaid this year, and the fee after the concession in a column called NextYearFees.
--       Table: Students
SELECT
    FirstName,
    FeesPaid,
    FeesPaid - (FeesPaid * 0.10) AS NextYearFees
FROM Students;

-- HW15. [Medium] Show each student's FirstName, LastName and Email with the headings
--       [First Name], [Last Name] and [Email ID].
--       Table: Students
SELECT
    FirstName AS [First Name],
    LastName AS [Last Name],
    Email AS [Email ID]
FROM Students;

-- HW16. [Complex] Make an email "To" line for every teacher in the form
--       Lakshmi Iyer <lakshmi.iyer@faculty.example.edu>  in a column called EmailTo.
--       Table: Teachers
SELECT
    CONCAT(
        FirstName,
        ' ',
        LastName,
        ' <',
        Email,
        '>'
    ) AS EmailTo
FROM Teachers;

-- HW17. [Complex] Convert CGPA to a percentage with the formula  (CGPA - 0.75) x 10.
--       Show each student's FirstName, CGPA and the result in a column called Percentage.
--       Why is Percentage empty (NULL) for some students?
--       Table: Students
SELECT
    FirstName,
    CGPA,
    (CGPA - 0.75) * 10 AS Percentage
FROM Students;

-- HW18. [Complex] Every teacher needs a staff code like T-101 (the text T- followed by the TeacherId).
--       Show TeacherId, FirstName and the code in a column called StaffCode.
--       Table: Teachers
SELECT
    TeacherId,
    FirstName,
    CONCAT('T-', TeacherId) AS StaffCode
FROM Teachers;

-- HW19. [Complex] Write one sentence per teacher in a column called JoiningInfo, like:
--       Lakshmi Iyer joined on 2001-08-01
--       Table: Teachers
SELECT
    CONCAT(
        FirstName,
        ' ',
        LastName,
        ' joined on ',
        CONVERT(VARCHAR(10), JoiningDate, 23)
    ) AS JoiningInfo
FROM Teachers;

-- HW20. [Complex] Make a one-line summary for every student in a column called Summary, like:
--       Faizan Gupta - 2023 batch - CGPA 8.42
--       (First-year students have no CGPA yet, so nothing will appear after the word CGPA for them.)
--       Table: Students
SELECT
    CONCAT(
        FirstName,
        ' ',
        LastName,
        ' - ',
        AdmissionYear,
        ' batch - CGPA ',
        CGPA
    ) AS Summary
FROM Students;