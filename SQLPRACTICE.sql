--1.	Show every student’s full name and the name of the department they study in.
SELECT
    S.FirstName + ' ' + S.LastName AS FullName,
    D.DeptName
FROM Students S
INNER JOIN Departments D
    ON S.DeptId = D.DeptId;

--2.	How many students are studying in each DeptId?
SELECT
    DeptId,
    COUNT(*) AS StudentCount
FROM Students
GROUP BY DeptId;

--3.	Which students have a CGPA higher than the college average?
SELECT
    FirstName,
    LastName,
    CGPA
FROM Students
WHERE CGPA > (
    SELECT AVG(CGPA)
    FROM Students
);

--4.	Which last names are shared by more than one student, and how many students have each of them?
SELECT
    LastName,
    COUNT(*) AS StudentCount
FROM Students
GROUP BY LastName
HAVING COUNT(*) > 1;

--5.	Show each student’s name, their mentor’s name and the block their department is in. Leave out students who have no mentor.
SELECT
    S.FirstName + ' ' + S.LastName AS StudentName,
    T.FirstName + ' ' + T.LastName AS MentorName,
    D.Block
FROM Students S
INNER JOIN Teachers T
    ON S.MentorId = T.TeacherId
INNER JOIN Departments D
    ON S.DeptId = D.DeptId;

--6.	Who is the highest-paid teacher in the college? If several earn the same amount, show all of them.
SELECT
    FirstName,
    LastName,
    Salary
FROM Teachers
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Teachers
);

--7.	Show each teacher’s name, their salary, the average salary of their department, and the difference between the two.
SELECT
    T.FirstName + ' ' + T.LastName AS TeacherName,
    T.Salary,
    D.DeptName,
    AVG(T.Salary) OVER (
        PARTITION BY T.DeptId
    ) AS DepartmentAvgSalary,
    T.Salary - AVG(T.Salary) OVER (
        PARTITION BY T.DeptId
    ) AS SalaryDifference
FROM Teachers T
INNER JOIN Departments D
    ON T.DeptId = D.DeptId;

--8.	Which students have a CGPA higher than the average of their own department?
SELECT
    S.FirstName,
    S.LastName,
    S.CGPA,
    S.DeptId
FROM Students S
WHERE S.CGPA > (
    SELECT AVG(S2.CGPA)
    FROM Students S2
    WHERE S2.DeptId = S.DeptId
);

--9.	Which cities are home to more than 10 students?
SELECT
    City,
    COUNT(*) AS StudentCount
FROM Students
GROUP BY City
HAVING COUNT(*) > 10;

--10.	Which teachers do not mentor any student?
SELECT
    T.TeacherId,
    T.FirstName,
    T.LastName
FROM Teachers T
WHERE NOT EXISTS (
    SELECT 1
    FROM Students S
    WHERE S.MentorId = T.TeacherId
);