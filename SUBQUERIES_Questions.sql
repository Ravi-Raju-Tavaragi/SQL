/* =====================================================================
   10. SUBQUERIES
   Scalar subqueries, IN / NOT IN, EXISTS / NOT EXISTS, correlated subqueries,
   subqueries in SELECT, derived tables (subquery in FROM), ALL
   No window functions or CTEs yet: solve everything with subqueries.
   Class questions : 12 (4 Simple, 4 Medium, 4 Complex)
   Homework        : 25 (5 Simple, 10 Medium, 10 Complex)
   Write your query below each question.
   ===================================================================== */

USE Practice;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show the FirstName and CGPA of the students whose CGPA is higher than the average CGPA
--     of all students.
--     Table: Students
select FirstName, CGPA from Students
where CGPA > (select avg(CGPA) From Students);


-- Q2. [Simple] Who is the highest-paid teacher? Show FirstName and Salary.
--     Do it with a subquery: no TOP and no ORDER BY.
--     Table: Teachers
select FirstName, Salary from Teachers
where Salary = (select max(Salary) from Teachers);

-- Q3. [Simple] Show the FirstName and DeptId of the students whose department is in Block A.
--     Use IN with a subquery on Departments (no JOIN).
--     Tables: Departments, Students
select * from Students;
select * from Departments;

select FirstName, DeptId from Students
where DeptId IN (select DeptId from Departments where Block = 'A')

-- Q4. [Simple] Show the FirstName of the students who have the same mentor as student 1001 (Faizan).
--     Don't include Faizan himself.
--     Table: Students
select FirstName, MentorId from Students
where MentorId IN (select MentorId from Students where MentorId = 114);

-- Q5. [Medium] Which teachers are not mentoring any student? Show their FirstName.
--     First try: WHERE TeacherId NOT IN (SELECT MentorId FROM Students)
--     Why does it return 0 rows? Fix it in two ways: with IS NOT NULL inside the subquery,
--     and with NOT EXISTS.
--     Tables: Students, Teachers
select * from Students;
select * from Teachers;

select FirstName from Teachers
where TeacherId not in (select MentorId from Students where MentorId IS NOT NULL);

select distinct FirstName, TeacherId from Teachers
where TeacherId not in(
select distinct MentorId from Students where MentorId is not null);

select distinct FirstName, TeacherId from Teachers T1
where not exists (select * from Students S where S.MentorId = T1.TeacherId);


-- Q6. [Medium] Which departments have at least one teacher with more than 20 years of experience?
--     Show DeptCode and DeptName. Use EXISTS.
--     Tables: Departments, Teachers
select * from Departments;
select * from Teachers;

select DeptCode, DeptName from Departments D
where Exists (select * from Teachers T where T.ExperienceYears > 20 AND T.DeptId = D.DeptId);


-- Q7. [Medium] Show every department's DeptName and how many students it has (StudentCount), using a
--     subquery inside the SELECT list (no JOIN, no GROUP BY). Departments with no students must show 0.
--     Tables: Departments, Students
select * from Departments;
select * from Students;

SELECT D.DeptName, (SELECT COUNT(*) FROM Students S WHERE S.DeptId = D.DeptId) AS StudentCount
FROM Departments D;

-- Q8. [Medium] Find the second-highest teacher salary (SecondHighest) using MAX and a subquery.
--     No TOP, no OFFSET.
--     Table: Teachers
select Salary from Teachers Order By Salary Desc;

SELECT MAX(Salary) AS SecondHighest FROM Teachers WHERE Salary < (SELECT MAX(Salary) FROM Teachers);

SELECT MAX(Salary) AS ThirdHighest
FROM Teachers
WHERE Salary <
(SELECT MAX(Salary) FROM Teachers WHERE Salary < (SELECT MAX(Salary) FROM Teachers));

-- Q9. [Complex] Show the teachers who earn more than the average salary of their OWN department:
--     FirstName, DeptId and Salary. (Hint: correlated subquery.) What happens to the teachers
--     who have no department?
--     Table: Teachers
SELECT T.FirstName, T.DeptId, T.Salary FROM Teachers T
WHERE T.Salary > (SELECT AVG(Salary) FROM Teachers WHERE DeptId = T.DeptId);



-- Q10. [Complex] Which departments have an average student CGPA higher than the college's overall average CGPA?
--      Show DeptName and AvgCGPA, best first.
--      Tables: Departments, Students
select * from Departments;
select * from Students;

select D.DeptName, AVG(S.CGPA) as AvgCGPA from Departments D
JOIN Students S on D.DeptId = S.DeptId
group by D.DeptId, D.DeptName
having AVG(S.CGPA) > (select AVG(CGPA) from Students)
order by AvgCGPA desc;

-- Q11. [Complex] Which departments have more students than the average department?
--      Step 1: write a query that counts students per department.
--      Step 2: use it as a derived table (subquery in FROM) to get the average of those counts.
--      Step 3: show DeptId and StudentCount for the departments above that average.
--      (Count only departments that have students. Watch out for the INT average trap.)
--      Table: Students
select * from Students;

select DeptID, count(*) As DeptCount from Students S
group by DeptId
Having count(*) > (
select Avg(DeptCount) From (
select DeptID, count(*) As DeptCount from Students S
Group by DeptId) as Temp)

SELECT
    DeptId,
    StudentCount
FROM
(
    SELECT
        DeptId,
        COUNT(*) AS StudentCount
    FROM Students
    WHERE DeptId IS NOT NULL
    GROUP BY DeptId
) AS DepartmentCounts
WHERE StudentCount >
(
    SELECT AVG(CAST(StudentCount AS DECIMAL(10,2)))
    FROM
    (
        SELECT
            DeptId,
            COUNT(*) AS StudentCount
        FROM Students
        WHERE DeptId IS NOT NULL
        GROUP BY DeptId
    ) AS AverageCounts
);


-- Q12. [Complex] Find the teacher(s) with the 3rd-highest salary without TOP or OFFSET. For each teacher,
--      count how many DISTINCT salaries are higher than theirs (correlated subquery).
--      The 3rd highest has exactly 2 higher salaries. Show FirstName and Salary.
--      Table: Teachers
--SELECT T1.FirstName, T1.Salary FROM Teachers T1
--WHERE 2 = (SELECT COUNT(DISTINCT T2.Salary) FROM Teachers T2 WHERE T2.Salary > T1.Salary);
select FirstName, Salary from Teachers T1
where 4 =
(select count(Distinct Salary) from Teachers T2 where T2.Salary > T1.Salary);


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the FirstName and ExperienceYears of the teachers whose experience is above the average
--      experience of all teachers.
--      Table: Teachers
SELECT FirstName, ExperienceYears
FROM Teachers
WHERE ExperienceYears > (
    SELECT AVG(ExperienceYears)
    FROM Teachers
);

-- HW2. [Simple] Show the FirstName and LastName of the students in the 'Civil Engineering' department.
--      Find the DeptId with a subquery (no JOIN).
--      Tables: Departments, Students
SELECT FirstName, LastName
FROM Students
WHERE DeptId = (
    SELECT DeptId
    FROM Departments
    WHERE DeptName = 'Civil Engineering'
);

-- HW3. [Simple] Who is the lowest-paid teacher? Show FirstName and Salary. No TOP, no ORDER BY.
--      Table: Teachers
SELECT FirstName, Salary
FROM Teachers
WHERE Salary = (
    SELECT MIN(Salary)
    FROM Teachers
);

-- HW4. [Simple] Show the FirstName of the students whose mentor's Designation is 'Professor'.
--      Use IN with a subquery on Teachers.
--      Tables: Students, Teachers
SELECT FirstName
FROM Students
WHERE MentorId IN (
    SELECT TeacherId
    FROM Teachers
    WHERE Designation = 'Professor'
);

-- HW5. [Simple] Show the FirstName and LastName of the students admitted in the same year as student 1001.
--      Table: Students
SELECT FirstName, LastName
FROM Students
WHERE AdmissionYear = (
    SELECT AdmissionYear
    FROM Students
    WHERE StudentId = 1001
);

-- HW6. [Medium] Which departments have no teachers at all? Show DeptCode and DeptName. Use NOT EXISTS.
--      Tables: Departments, Teachers
SELECT DeptCode, DeptName
FROM Departments D
WHERE NOT EXISTS (
    SELECT 1
    FROM Teachers T
    WHERE T.DeptId = D.DeptId
);

-- HW7. [Medium] Which departments have no students? Show DeptCode and DeptName, using NOT IN.
--      Is NOT IN safe here? Check whether Students.DeptId can be NULL.
--      Tables: Departments, Students
SELECT DeptCode, DeptName
FROM Departments
WHERE DeptId NOT IN (
    SELECT DeptId
    FROM Students
    WHERE DeptId IS NOT NULL
);

-- HW8. [Medium] Show the FirstName and Designation of the teachers who mentor at least one Inactive student.
--      Tables: Students, Teachers
SELECT FirstName, Designation
FROM Teachers
WHERE TeacherId IN (
    SELECT MentorId
    FROM Students
    WHERE Status = 'Inactive'
);

-- HW9. [Medium] Find the second-lowest teacher salary (SecondLowest) using MIN and a subquery.
--      Table: Teachers
SELECT MIN(Salary) AS SecondLowest
FROM Teachers
WHERE Salary > (
    SELECT MIN(Salary)
    FROM Teachers
);

-- HW10. [Medium] Show every teacher's FirstName and how many students they mentor (MenteeCount), using a
--       subquery in the SELECT list. Teachers who mentor nobody must show 0.
--       Tables: Students, Teachers
SELECT
    FirstName,
    (
        SELECT COUNT(*)
        FROM Students S
        WHERE S.MentorId = T.TeacherId
    ) AS MenteeCount
FROM Teachers T;

-- HW11. [Medium] Show the FirstName of the students who are in the same department AND the same admission year
--       as student 1001. Don't include student 1001.
--       Table: Students
SELECT FirstName
FROM Students
WHERE DeptId = (
    SELECT DeptId
    FROM Students
    WHERE StudentId = 1001
)
AND AdmissionYear = (
    SELECT AdmissionYear
    FROM Students
    WHERE StudentId = 1001
)
AND StudentId <> 1001;

-- HW12. [Medium] Which teachers earn more than Lakshmi? Show FirstName and Salary.
--       Table: Teachers
SELECT FirstName, Salary
FROM Teachers
WHERE Salary > (
    SELECT Salary
    FROM Teachers
    WHERE FirstName = 'Lakshmi'
);

-- HW13. [Medium] Show each student's FirstName, CGPA and how far their CGPA is from the overall average CGPA
--       (DiffFromAvg). Only students who have a CGPA.
--       Table: Students
SELECT
    FirstName,
    CGPA,
    CGPA - (
        SELECT AVG(CGPA)
        FROM Students
    ) AS DiffFromAvg
FROM Students
WHERE CGPA IS NOT NULL;

-- HW14. [Medium] Which departments were established before the AIML department? Show DeptCode and EstablishedYear.
--       Table: Departments
SELECT DeptCode, EstablishedYear
FROM Departments
WHERE EstablishedYear < (
    SELECT EstablishedYear
    FROM Departments
    WHERE DeptName = 'AIML'
);

-- HW15. [Medium] Show the FirstName and Backlogs of the students who have more backlogs than the average.
--       Backlogs is a whole-number column: remember the AVG trap.
--       Table: Students
SELECT FirstName, Backlogs
FROM Students
WHERE Backlogs > (
    SELECT AVG(CAST(Backlogs AS DECIMAL(10,2)))
    FROM Students
);

-- HW16. [Complex] Show the students whose CGPA is higher than the average CGPA of their OWN department:
--       FirstName, DeptId and CGPA.
--       Table: Students
SELECT
    FirstName,
    DeptId,
    CGPA
FROM Students S1
WHERE CGPA > (
    SELECT AVG(CGPA)
    FROM Students S2
    WHERE S2.DeptId = S1.DeptId
);

-- HW17. [Complex] Show the topper(s) of each department: FirstName, DeptId and CGPA of the students whose CGPA is
--       the highest in their own department.
--       Table: Students
SELECT
    FirstName,
    DeptId,
    CGPA
FROM Students S1
WHERE CGPA = (
    SELECT MAX(CGPA)
    FROM Students S2
    WHERE S2.DeptId = S1.DeptId
);

-- HW18. [Complex] Show every teacher's FirstName, Salary and the average salary of their own department
--       (DeptAvgSalary), using a correlated subquery in the SELECT list.
--       What do the teachers with no department show, and why?
--       Table: Teachers
SELECT
    FirstName,
    Salary,
    (
        SELECT AVG(Salary)
        FROM Teachers T2
        WHERE T2.DeptId = T1.DeptId
    ) AS DeptAvgSalary
FROM Teachers T1;

-- HW19. [Complex] Which departments pay their teachers more on average than the college-wide average teacher salary?
--       Show DeptId and AvgSalary.
--       Table: Teachers
SELECT
    DeptId,
    AVG(Salary) AS AvgSalary
FROM Teachers
GROUP BY DeptId
HAVING AVG(Salary) > (
    SELECT AVG(Salary)
    FROM Teachers
);

-- HW20. [Complex] Which department has the most students? Show DeptId and StudentCount, without TOP or ORDER BY.
--       (Hint: compare COUNT(*) with the MAX of the per-department counts from a derived table.)
--       Table: Students
SELECT
    DeptId,
    COUNT(*) AS StudentCount
FROM Students
GROUP BY DeptId
HAVING COUNT(*) = (
    SELECT MAX(StudentCount)
    FROM (
        SELECT COUNT(*) AS StudentCount
        FROM Students
        GROUP BY DeptId
    ) AS DepartmentCounts
);

-- HW21. [Complex] Find the student(s) with the 2nd-highest CGPA using the 'count the higher values' method
--       (correlated subquery with COUNT(DISTINCT ...)). Show FirstName and CGPA.
--       Table: Students
SELECT
    FirstName,
    CGPA
FROM Students S1
WHERE CGPA IS NOT NULL
AND 1 = (
    SELECT COUNT(DISTINCT S2.CGPA)
    FROM Students S2
    WHERE S2.CGPA > S1.CGPA
);

-- HW22. [Complex] Which teachers have nobody reporting to them? Show FirstName and Designation.
--       First try NOT IN (SELECT ReportsTo FROM Teachers) and explain the result. Then fix it.
--       Table: Teachers
SELECT
    T1.FirstName,
    T1.Designation
FROM Teachers T1
WHERE NOT EXISTS (
    SELECT 1
    FROM Teachers T2
    WHERE T2.ReportsTo = T1.TeacherId
);

-- HW23. [Complex] Show the FirstName and CGPA of the students whose CGPA is higher than EVERY student in the
--       ECE department, using > ALL. Run it first as it is. Why do you get no rows?
--       (Hint: some ECE students have no CGPA yet.) Then fix it.
--       Tables: Departments, Students
SELECT FirstName, CGPA
FROM Students
WHERE CGPA IS NOT NULL
AND CGPA > ALL (
    SELECT S.CGPA
    FROM Students S
    WHERE S.DeptId = (
        SELECT DeptId
        FROM Departments
        WHERE DeptName = 'ECE'
    )
    AND S.CGPA IS NOT NULL
);

-- HW24. [Complex] Show every department's DeptName with its number of students (StudentCount) and number of
--       teachers (TeacherCount) in one row, including 0s. Use two subqueries in the SELECT list.
--       Why is this safer than joining Departments to both Students and Teachers?
--       Tables: Departments, Students, Teachers
SELECT
    D.DeptName,

    (
        SELECT COUNT(*)
        FROM Students S
        WHERE S.DeptId = D.DeptId
    ) AS StudentCount,

    (
        SELECT COUNT(*)
        FROM Teachers T
        WHERE T.DeptId = D.DeptId
    ) AS TeacherCount

FROM Departments D;

-- HW25. [Complex] Find the students who share their CGPA with at least one other student.
--       Show FirstName and CGPA, sorted by CGPA (highest first). Use EXISTS.
--       Table: Students
SELECT
    S1.FirstName,
    S1.CGPA
FROM Students S1
WHERE S1.CGPA IS NOT NULL
AND EXISTS (
    SELECT 1
    FROM Students S2
    WHERE S2.CGPA = S1.CGPA
    AND S2.StudentId <> S1.StudentId
)
ORDER BY CGPA DESC;