/* =====================================================================
   09. JOINS
   INNER JOIN, LEFT JOIN, FULL OUTER JOIN, CROSS JOIN, self join
   Use short table aliases (s, t, d) and put the alias in front of every column.
   Class questions : 12 (Simple, Medium, Complex)
   Homework        : 25 (5 Simple, 10 Medium, 10 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show each student's FirstName, LastName and the name of their department (DeptName).
--     Tables: Departments, Students
select * from Students;
select * from Departments;

select FirstName, LastName, DeptName from Students S
INNER JOIN Departments D
on S.DeptId = D.DeptId

select FirstName, LastName, DeptName from Students S
LEFT JOIN Departments D
on S.DeptId = D.DeptId


-- Q2. [Simple] Show each teacher's FirstName, Designation and department code (DeptCode) using INNER JOIN.
--     There are 23 teachers. Why do only 21 appear?
--     Tables: Departments, Teachers
select * from Teachers;
select FirstName, Designation, DeptId from Teachers;

select FirstName, Designation, DeptCode from Teachers T
INNER JOIN Departments D
on T.DeptId = D.DeptId

-- Q3. [Simple] Show the FirstName and LastName of the students in the Mechanical Engineering department.
--     Filter by the department NAME, not by DeptId.
--     Tables: Departments, Students
select * from Students;
select * from Departments;

select FirstName, LastName, DeptName from Students S
INNER JOIN Departments D
on S.DeptId = D.DeptId
where DeptName = 'Mechanical Engineering'
-- Q4. [Simple] Show every student's FirstName and their mentor's first name (in a column called MentorName).
--     Students who don't have a mentor yet must still appear.
--     Tables: Students, Teachers
select * from Students;
select * from Teachers;

select * from Students S
LEFT JOIN Teachers T
on S.MentorId = T.TeacherId
where S.MentorId IS NULL

-- Q5. [Medium] Show each student's FirstName, DeptCode and their mentor's first name (MentorName),
--     using INNER JOIN for both joins. How many rows do you get, and who is missing compared with Q4?
--     Tables: Departments, Students, Teachers
select * from Students;
select * from Teachers;
select * from Departments;

select S.FirstName, D.DeptCode, T.FirstName  from Students S
INNER JOIN Teachers T on S.MentorId = T.TeacherId
INNER JOIN Departments D on D.DeptId = S.DeptId

-- Q6. [Medium] Which departments don't have any students yet? Show DeptCode and DeptName.
--     Tables: Departments, Students
select * from Students;
select * from Departments;

select D.DeptCode, D.DeptName from Departments D
LEFT JOIN Students S on D.DeptId = S.DeptId
where S.DeptId IS NULL;

-- Q7. [Medium] Which teachers are not mentoring any student? Show their FirstName and Designation.
--     Tables: Students, Teachers
select * from Students;
select * from Teachers;

select T.FirstName, T.Designation from Teachers T
LEFT JOIN Students S on T.TeacherId = S.MentorId
where S.MentorId IS NULL;


-- Q8. [Medium] How many students are there in each department? Show the department NAME (DeptName)
--     and StudentCount, biggest department first.
--     Tables: Departments, Students
select * from Students
where DeptId = 8 or DeptId = 9;

select * from Departments;

select D.DeptName, count(StudentId) as SCount from Departments D
LEFT JOIN Students S on D.DeptId = S.DeptId
Group By D.DeptName
order by SCount DESC

select D.DeptName, count(*) as SCount from Departments D
LEFT JOIN Students S on D.DeptId = S.DeptId
Group By D.DeptName
order by SCount DESC

-- Q9. [Complex] Show the number of students in EVERY department (DeptCode and StudentCount), including departments
--     that have no students, which must show 0. Why must you use COUNT(s.StudentId) and not COUNT(*)?
--     Tables: Departments, Students
select * from Students;
select * from Departments;

select D.DeptCode, count(S.DeptId) as StudentCount from Departments D
LEFT JOIN Students S on D.DeptId = S.DeptId
Group By D.DeptCode

select D.DeptCode, count(*) as StudentCount from Departments D
LEFT JOIN Students S on D.DeptId = S.DeptId
Group By D.DeptCode

select D.DeptCode, count(S.DeptId) as StudentCount from Departments D
INNER JOIN Students S on D.DeptId = S.DeptId
Group By D.DeptCode

-- Q10. [Complex] For every department, list its Active students (DeptCode, FirstName). Departments with no Active
--      students must still appear. First put Status = 'Active' in the WHERE clause, then move it into the
--      ON clause. Which version is correct, and why does the other one lose departments?
--      Tables: Departments, Students
select * from Students;
select * from Departments;

select D.DeptCode, S.FirstName  from Students S
INNER JOIN Departments D on S.DeptId = D.DeptId
where S.Status = 'Active'
--where S.Status = 'INActive'


-- Q11. [Complex] Show all teachers and all departments in one result: teacher FirstName and DeptCode.
--      Include teachers who have no department AND departments that have no teacher .
--      Which rows have NULLs, and why?
--      Tables: Departments, Teachers
select * from Departments;
select * from Teachers;

select T.FirstName, D.DeptCode from Teachers T
INNER JOIN Departments D on T.DeptId = D.DeptId

select T.FirstName, D.DeptCode from Teachers T
LEFT JOIN Departments D on T.DeptId = D.DeptId
where D.DeptId IS NULL


--UNION ON TWO TABLES
select T.FirstName, D.DeptCode from Teachers T
LEFT JOIN Departments D on T.DeptId = D.DeptId
union all
select T.FirstName, D.DeptCode from Departments D
LEFT JOIN Teachers T on D.DeptId = T.DeptId
where T.DeptId IS NULL

--FULL JOIN
select T.FirstName, D.DeptCode from Teachers T
FULL JOIN Departments D on T.DeptId = D.DeptId

-- Q12. [Complex] The sports committee is planning an inter-department cricket league where every department plays
--      every other department exactly once. List all the matches as Team1 and Team2 (DeptCode).
--      How many matches are there? (Hint: CROSS JOIN the Departments table with itself.)
--      Table: Departments
select * from Departments;

select D.DeptName, D1.DeptName from Departments D
CROSS JOIN Departments D1 
where D.DeptId < D1.DeptId AND D.DeptId != D1.DeptId
ORDER BY D.DeptName, D1.DeptName

SELECT D.DeptCode AS Team1, D1.DeptCode AS Team2
FROM Departments D
CROSS JOIN Departments D1
WHERE D.DeptId < D1.DeptId
ORDER BY Team1, Team2;	


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show each teacher's FirstName, LastName and the name of their department (DeptName).
--      Tables: Departments, Teachers
SELECT T.FirstName, T.LastName, D.DeptName
FROM Teachers T
INNER JOIN Departments D
ON T.DeptCode = D.DeptCode;

-- HW2. [Simple] Show each student's StudentId, FirstName and department code (DeptCode).
--      Tables: Departments, Students
SELECT S.StudentId, S.FirstName, D.DeptCode
FROM Students S
INNER JOIN Departments D
ON S.DeptCode = D.DeptCode;

-- HW3. [Simple] Show the FirstName and LastName of the students in the Civil Engineering department.
--      Filter by the department name.
--      Tables: Departments, Students
SELECT S.FirstName, S.LastName
FROM Students S
INNER JOIN Departments D
ON S.DeptCode = D.DeptCode
WHERE D.DeptName = 'Civil Engineering';

-- HW4. [Simple] Show the FirstName and DeptCode of the teachers whose department is in Block A.
--      Tables: Departments, Teachers
SELECT T.FirstName, D.DeptCode
FROM Teachers T
INNER JOIN Departments D
ON T.DeptCode = D.DeptCode
WHERE D.Block = 'A';

-- HW5. [Simple] Show every teacher's FirstName and DeptCode, including the teachers who don't belong to a department.
--      Tables: Departments, Teachers
SELECT T.FirstName, T.DeptCode
FROM Teachers T
LEFT JOIN Departments D
ON T.DeptCode = D.DeptCode;

-- HW6. [Medium] Mentors are following up with Inactive students. Show each Inactive student's FirstName and
--      their mentor's email (MentorEmail). Only students who have a mentor.
--      Tables: Students, Teachers
SELECT S.FirstName, T.Email AS MentorEmail
FROM Students S
INNER JOIN Teachers T
ON S.MentorId = T.TeacherId
WHERE S.Status = 'Inactive';

-- HW7. [Medium] Show the students whose mentor is an Assistant Professor: student FirstName and mentor FirstName
--      (MentorName).
--      Tables: Students, Teachers
SELECT S.FirstName, T.FirstName AS MentorName
FROM Students S
INNER JOIN Teachers T
ON S.MentorId = T.TeacherId
WHERE T.Designation = 'Assistant Professor';

-- HW8. [Medium] find the students who have no mentor.
--      Show their FirstName and AdmissionYear.
--      Tables: Students, Teachers
select * from Students;
select * from Teachers;

select S.FirstName, S.AdmissionYear from Students S
LEFT JOIN Teachers T on S.MentorId = T.TeacherId
where S.MentorId IS NULL

-- HW9. [Medium] Show each student's FirstName and DeptName, sorted by DeptName and then FirstName.
--      Tables: Departments, Students
SELECT S.FirstName, D.DeptName
FROM Students S
INNER JOIN Departments D
ON S.DeptCode = D.DeptCode
ORDER BY D.DeptName ASC, S.FirstName ASC;

-- HW10. [Medium] How many teachers does each department have? Show DeptName and TeacherCount
--       (only departments that have teachers).
--       Tables: Departments, Teachers
SELECT D.DeptName, COUNT(T.TeacherId) AS TeacherCount
FROM Departments D
INNER JOIN Teachers T
ON D.DeptCode = T.DeptCode
GROUP BY D.DeptName;

-- HW11. [Medium] Show the average CGPA of each department by name (DeptName and AvgCGPA), best first.
--       Tables: Departments, Students
SELECT D.DeptName, AVG(S.CGPA) AS AvgCGPA
FROM Departments D
INNER JOIN Students S
ON D.DeptCode = S.DeptCode
GROUP BY D.DeptName
ORDER BY AvgCGPA DESC;

-- HW12. [Medium] Show the female students whose department is in Block B: FirstName and DeptName.
--       Tables: Departments, Students
SELECT S.FirstName, D.DeptName
FROM Students S
INNER JOIN Departments D
ON S.DeptCode = D.DeptCode
WHERE S.Gender = 'Female'
AND D.Block = 'B';

-- HW13. [Medium] Show each teacher's FirstName, Designation and the Block of their department, sorted by Block.
--       Tables: Departments, Teachers
SELECT T.FirstName, T.Designation, D.Block
FROM Teachers T
INNER JOIN Departments D
ON T.DeptCode = D.DeptCode
ORDER BY D.Block ASC;

-- HW14. [Medium] How many students does each teacher mentor? Show the teacher's FirstName and MenteeCount,
--       including teachers who mentor nobody (they should show 0), most first.
--       Tables: Students, Teachers
SELECT T.FirstName, COUNT(S.StudentId) AS MenteeCount
FROM Teachers T
LEFT JOIN Students S
ON T.TeacherId = S.MentorId
GROUP BY T.TeacherId, T.FirstName
ORDER BY MenteeCount DESC;

-- HW15. [Medium] For AIML students (DeptCode 'AIML'), show the student's FirstName, the DeptName and the mentor's
--       FirstName (MentorName). Use three tables.
--       Tables: Departments, Students, Teachers
SELECT S.FirstName, D.DeptName, T.FirstName AS MentorName
FROM Students S
INNER JOIN Departments D
ON S.DeptCode = D.DeptCode
LEFT JOIN Teachers T
ON S.MentorId = T.TeacherId
WHERE D.DeptCode = 'AIML';

-- HW16. [Complex] Show the number of teachers in EVERY department (DeptCode and TeacherCount), including
--       departments with no teachers, which must show 0.
--       Tables: Departments, Teachers
SELECT D.DeptCode, COUNT(T.TeacherId) AS TeacherCount
FROM Departments D
LEFT JOIN Teachers T
ON D.DeptCode = T.DeptCode
GROUP BY D.DeptCode;

-- HW17. [Complex] Show each teacher's full name (TeacherName) and the full name of the person they report to
--       (ReportsToName). The Principal reports to nobody but must still appear.
--       (Hint: join the Teachers table to itself.)
--       Table: Teachers
SELECT T.FirstName + ' ' + T.LastName AS TeacherName, R.FirstName + ' ' + R.LastName AS ReportsToName
FROM Teachers T
LEFT JOIN Teachers R
ON T.ReportsTo = R.TeacherId;

-- HW18. [Complex] For each teacher who has people reporting to them, show their FirstName and how many people
--       report to them (ReporteeCount), most first.
--       Table: Teachers
SELECT R.FirstName, COUNT(T.TeacherId) AS ReporteeCount
FROM Teachers R
INNER JOIN Teachers T
ON R.TeacherId = T.ReportsTo
GROUP BY R.TeacherId, R.FirstName
ORDER BY ReporteeCount DESC;

-- HW19. [Complex] Which departments, by name, have more than 25 students? Show DeptName and StudentCount.
--       Tables: Departments, Students
SELECT D.DeptName, COUNT(S.StudentId) AS StudentCount
FROM Departments D
INNER JOIN Students S
ON D.DeptCode = S.DeptCode
GROUP BY D.DeptName
HAVING COUNT(S.StudentId) > 25;

-- HW20. [Complex] Which mentors look after 2 or more Inactive students? Show the mentor's FirstName and
--       InactiveCount, most first.
--       Tables: Students, Teachers
SELECT T.FirstName, COUNT(S.StudentId) AS InactiveCount
FROM Teachers T
INNER JOIN Students S
ON T.TeacherId = S.MentorId
WHERE S.Status = 'Inactive'
GROUP BY T.TeacherId, T.FirstName
HAVING COUNT(S.StudentId) >= 2
ORDER BY InactiveCount DESC;

-- HW21. [Complex] Show the top 5 students by CGPA with their DeptName and their mentor's FirstName (MentorName).
--       If two students have the same CGPA, show the lower StudentId first.
--       Tables: Departments, Students, Teachers
SELECT TOP 5 S.FirstName, S.CGPA, D.DeptName, T.FirstName AS MentorName
FROM Students S
INNER JOIN Departments D
ON S.DeptCode = D.DeptCode
LEFT JOIN Teachers T
ON S.MentorId = T.TeacherId
ORDER BY S.CGPA DESC, S.StudentId ASC;

-- HW22. [Complex] Show how many first-year students (AdmissionYear 2026) each department has (DeptCode and
--       FirstYears), including departments with 0. Where must the 2026 condition go, and why?
--       Tables: Departments, Students
SELECT D.DeptCode, COUNT(S.StudentId) AS FirstYears
FROM Departments D
LEFT JOIN Students S
ON D.DeptCode = S.DeptCode
AND S.AdmissionYear = 2026
GROUP BY D.DeptCode;

-- HW23. [Complex] For each department that has teachers, show the DeptName and the teachers' first names in one
--       line, A to Z (TeacherNames).
--       Tables: Departments, Teachers
SELECT D.DeptName, STRING_AGG(T.FirstName, ', ') WITHIN GROUP (ORDER BY T.FirstName ASC) AS TeacherNames
FROM Departments D
INNER JOIN Teachers T
ON D.DeptCode = T.DeptCode
GROUP BY D.DeptName;

-- HW24. [Complex] Which teachers work in a department that has no students? Show the teacher's FirstName and DeptCode.
--       Tables: Departments, Students, Teachers
SELECT T.FirstName, T.DeptCode
FROM Teachers T
INNER JOIN Departments D
ON T.DeptCode = D.DeptCode
LEFT JOIN Students S
ON D.DeptCode = S.DeptCode
WHERE S.StudentId IS NULL;

-- HW25. [Complex] Show the students whose mentor lives in the same city as the student: student FirstName,
--       mentor FirstName (MentorName) and the City. (Hint: the ON clause can have two conditions.)
--       Tables: Students, Teachers
SELECT S.FirstName, T.FirstName AS MentorName, S.City
FROM Students S
INNER JOIN Teachers T
ON S.MentorId = T.TeacherId
AND S.City = T.City;