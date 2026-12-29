/* =====================================================================
   11. WINDOW FUNCTIONS
   ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD,
   SUM / AVG / COUNT / MIN / MAX with OVER
   Class questions : 12 (5 Simple, 7 Medium)
   Homework        : 20 (10 Simple, 10 Medium)
   Write your query below each question.
   ===================================================================== */

USE Practice;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Number the teachers in the order they joined the college, earliest first.
--     Show FirstName, JoiningDate and the number in a column called JoiningOrder. Use ROW_NUMBER.
--     Table: Teachers
select FirstName, JoiningDate, 'ALGO'+
cast(Row_Number() over(order by JoiningDate asc)+100 as varchar)
from Teachers;




-- Q2. [Simple] Rank the teachers by experience, most experienced first. Use RANK.
--     Show FirstName, ExperienceYears and ExpRank.
--     What rank do Meena and Joseph get? What rank does the next teacher get?
--     Table: Teachers
select FirstName, ExperienceYears, 
Rank() over(order by ExperienceYears desc)ExpRank
From Teachers

select FirstName, ExperienceYears, 
DENSE_RANK() over(order by ExperienceYears desc)ExpRank
From Teachers


-- Q3. [Simple] Write the previous query again with DENSE_RANK, in a column called ExpDenseRank.
--     What rank does the teacher after Meena and Joseph get now? Why is it different?
--     Table: Teachers
select FirstName, ExperienceYears, 
DENSE_RANK() over(order by ExperienceYears desc)ExpRank
From Teachers



-- Q4. [Simple] For each teacher, show FirstName, JoiningDate and the name of the teacher who joined
--     just before them (JoinedBefore). Who has NULL, and why?
--     Table: Teachers
select FirstName, JoiningDate, 
LAG(FirstName) over(order by JoiningDate asc)JD
from Teachers


-- Q5. [Simple] Show every teacher's FirstName and Salary, with the average salary of all teachers
--     beside each one (OverallAvg). All 23 teachers must stay in the result.
--     Table: Teachers
select FirstName, Salary, 
AVG(Salary) over()
from Teachers


-- Q6. [Medium] Rank the teachers by salary inside their own department, highest first.
--     Show DeptId, FirstName, Salary and DeptRank. Leave out teachers with no department.
--     Table: Teachers
select FirstName, Salary, DeptId,
DENSE_RANK() over(partition by DeptId Order by Salary desc)
from Teachers
WHERE DeptId is Not Null

-- Q7. [Medium] Show DeptCode and EstablishedYear for all departments, oldest first, with ROW_NUMBER,
--     RANK and DENSE_RANK side by side (RowNum, Rnk, DenseRnk).
--     Three departments started in 1998. What does each function give EEE (1999)?
--     Table: Departments
select DeptCode, EstablishedYear,
RANK() over(order by EstablishedYear Asc)Rnk,
Row_Number() over(order by EstablishedYear Asc)RowNum,
DENSE_RANK() over(order by EstablishedYear Asc)DenseRnk
from Departments


-- Q8. [Medium] For the ECE teachers (DeptId 3), sorted by salary from highest to lowest, show FirstName,
--     Salary and the next lower salary (NextSalary). Use LEAD.
--     Table: Teachers
select FirstName, Salary, 
LEAD(Salary) over(order by Salary desc)
from Teachers
where DeptId = 3
order by Salary desc



-- Q9. [Medium] Take only the teachers whose Designation is 'Professor', highest salary first.
--     How much less does each one earn than the professor just above? Show FirstName, Salary and Gap.
--     Table: 
select * from Teachers;

select FirstName, Salary,
LAG(Salary) over(order by Salary asc),
Salary -  LAG(Salary) over(order by Salary asc)gap
from Teachers
where Designation = 'Professor'

select FirstName, Salary,
Lead(Salary) over(order by Salary Desc),
Salary -  Lead(Salary) over(order by Salary Desc)gap
from Teachers
where Designation = 'Professor'


-- Q10. [Medium] Show each teacher's FirstName, DeptId, Salary and the total salary of their department
--      (DeptTotal). Leave out teachers with no department.
--      Why can't GROUP BY DeptId give this result on its own?
--      Table: Teachers
select FirstName, Salary, 
LEAD(Salary) over(order by Salary desc)
from Teachers



-- Q11. [Medium] For the ME teachers (DeptId 5), show FirstName, JoiningDate, Salary and a running total
--      of salary in joining order (RunningTotal).
--      Table: Teachers
select FirstName, JoiningDate, Salary,
sum(Salary) over()overallsalary,
sum(Salary) over(order by JoiningDate asc)RunningTotal
from Teachers
where DeptId = 5
order by JoiningDate asc


-- Q12. [Medium] Which teachers have the 3rd-highest experience? Show FirstName and ExperienceYears.
--      Use DENSE_RANK inside a CTE. Two teachers should appear.
--      What goes wrong if you use ROW_NUMBER instead?
--      Table: Teachers

with Teacher_Exp as(
select FirstName, ExperienceYears,
DENSE_RANK() over(order by ExperienceYears desc)rank
from Teachers)
select * from Teacher_Exp
where rank = 10;



/* ---------------------------------------------------------------------
   COMPLEX QUESTIONS
   --------------------------------------------------------------------- */

-- C1. [Complex] Show the teachers with the top 2 salaries in each department, with the department's code.
--     If two teachers tie, both must appear. Show DeptCode, FirstName, Salary and SalaryRank.
--     Why does DS show only one teacher?
--     Tables: Departments, Teachers
WITH TeacherRank AS 
(SELECT D.DeptCode,  T.FirstName, T.Salary,
DENSE_RANK() OVER (PARTITION BY T.DeptId ORDER BY T.Salary DESC) AS SalaryRank
FROM Teachers T
INNER JOIN Departments D ON T.DeptId = D.DeptId)
SELECT DeptCode, FirstName, Salary, SalaryRank
FROM TeacherRank
WHERE SalaryRank <= 2
ORDER BY DeptCode, SalaryRank;


-- C2. [Complex] In joining order, when did the college go the longest without hiring a teacher?
--     Show the FirstName and JoiningDate of the teacher who joined after that gap, the previous
--     teacher's JoiningDate (PrevDate) and the gap in days (GapDays).
--     (Hint: LAG first, then DATEDIFF, then pick the largest gap.)
--     Table: Teachers



-- C3. [Complex] Add up the salaries of all teachers in joining order. Which teacher's joining took the total
--     to 10,00,000 or more for the first time? Show only that one teacher: FirstName, JoiningDate,
--     Salary and RunningTotal.
--     Table: Teachers



-- C4. [Complex] For each department, show DeptId, its total teacher salary (DeptTotal), its rank by that total
--     (TotalRank, highest first) and its share of all departments' salaries (SharePercent).
--     Use GROUP BY and window functions in the same query. Leave out teachers with no department.
--     Two departments have the same total. Which ones?
--     Table: Teachers



-- C5. [Complex] In joining order, compare each teacher's salary with the average salary of the 2 teachers who
--     joined just before them (not including their own salary). Show FirstName, JoiningDate, Salary and
--     Prev2Avg, only for teachers who earn more than that average.
--     (Hint: the frame must stop at the row before the current one.)
--     Table: Teachers
/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Give every student a serial number in alphabetical order of FirstName, then LastName,
--      then StudentId. Show SerialNo, FirstName and LastName.
--      Table: Students
SELECT ROW_NUMBER() OVER (ORDER BY FirstName, LastName, StudentId ) AS SerialNo, FirstName, LastName
FROM Students;


-- HW2. [Simple] Rank the students by CGPA, highest first, using RANK. Show FirstName, CGPA and CgpaRank.
--      Leave out students with no CGPA.
--      Table: Students
SELECT
    FirstName,
    CGPA,
    RANK() OVER
    (
        ORDER BY CGPA DESC
    ) AS CgpaRank
FROM Students
WHERE CGPA IS NOT NULL;


-- HW3. [Simple] Rank all teachers by salary, highest first, using DENSE_RANK.
--      Show FirstName, Salary and SalaryRank. Which two teachers share a rank?
--      Table: Teachers
SELECT
    FirstName,
    Salary,
    DENSE_RANK() OVER
    (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Teachers;


-- HW4. [Simple] Number the Assistant Professors from most to least experienced. If two have the same
--      experience, the lower TeacherId comes first. Show FirstName, ExperienceYears and RowNum.
--      Table: Teachers
SELECT
    FirstName,
    ExperienceYears,
    ROW_NUMBER() OVER
    (
        ORDER BY ExperienceYears DESC, TeacherId ASC
    ) AS RowNum
FROM Teachers
WHERE Designation = 'Assistant Professor';


-- HW5. [Simple] Sort the teachers by salary, lowest first. Show FirstName, Salary and the salary of the
--      teacher just before them in that order (PrevSalary).
--      Table: Teachers
SELECT
    FirstName,
    Salary,
    LAG(Salary) OVER
    (
        ORDER BY Salary ASC
    ) AS PrevSalary
FROM Teachers;


-- HW6. [Simple] For each teacher, show FirstName, JoiningDate and the name of the teacher who joined
--      just after them (JoinedAfter). Use LEAD.
--      Table: Teachers
SELECT
    FirstName,
    JoiningDate,
    LEAD(FirstName) OVER
    (
        ORDER BY JoiningDate ASC
    ) AS JoinedAfter
FROM Teachers;


-- HW7. [Simple] Sort the departments by EstablishedYear, then DeptId. Show DeptCode, EstablishedYear and
--      the DeptCode of the next department in that order (NextDept).
--      Table: Departments
SELECT
    DeptCode,
    EstablishedYear,
    LEAD(DeptCode) OVER
    (
        ORDER BY EstablishedYear ASC, DeptId ASC
    ) AS NextDept
FROM Departments;


-- HW8. [Simple] Show each teacher's FirstName and Salary, with the highest salary in the college
--      beside each one (HighestSalary).
--      Table: Teachers
SELECT
    FirstName,
    Salary,
    MAX(Salary) OVER() AS HighestSalary
FROM Teachers;


-- HW9. [Simple] Show each student's FirstName and City, and how many students come from the same city
--      (CityCount). Every student must stay in the result.
--      Table: Students
SELECT
    FirstName,
    City,
    COUNT(*) OVER
    (
        PARTITION BY City
    ) AS CityCount
FROM Students;


-- HW10. [Simple] Show each student's FirstName and FeesPaid, with the total fees paid by all students
--       beside each one (TotalFees).
--       Table: Students
SELECT
    FirstName,
    FeesPaid,
    SUM(FeesPaid) OVER() AS TotalFees
FROM Students;


-- HW11. [Medium] Number the students inside each department by CGPA, highest first. If two have the same
--       CGPA, the lower StudentId comes first. Show DeptId, FirstName, CGPA and RowNum.
--       Leave out students with no CGPA. What happens to RowNum when the department changes?
--       Table: Students



-- HW12. [Medium] Rank the teachers by salary inside each Designation, highest first.
--       Show Designation, FirstName, Salary and DesigRank.
--       Table: Teachers



-- HW13. [Medium] Show each teacher's FirstName, DeptId and Salary, with the lowest and highest salary of
--       their department (DeptMin, DeptMax). Leave out teachers with no department.
--       Table: Teachers



-- HW14. [Medium] Show each student's FirstName, DeptId, CGPA and how far their CGPA is from their
--       department's average (DiffFromDeptAvg). Leave out students with no CGPA.
--       What does a negative number mean?
--       Table: Students



-- HW15. [Medium] For the ISE teachers (DeptId 2) in joining order, show FirstName, JoiningDate, Salary and
--       the salary of the teacher who joined before them (PrevSalary).
--       Show 0 instead of NULL, using the third argument of LAG.
--       Table: Teachers



-- HW16. [Medium] For each teacher, show DeptId, FirstName, JoiningDate and the name of the teacher who
--       joined the SAME department just before them (PrevInDept). Leave out teachers with no
--       department. How many NULLs do you get, and why?
--       Table: Teachers



-- HW17. [Medium] Sort the Professors by experience, highest first. Show FirstName,
--       ExperienceYears and how many more years each one has than the next person (ExtraYears).
--       Use LEAD. Who shows 0, and why?
--       Table: Teachers



-- HW18. [Medium] For the Civil students (DeptId 6), show StudentId, FirstName, FeesPaid and a running total
--       of fees in StudentId order (RunningFees). What does the last row tell you?
--       Table: Students



-- HW19. [Medium] This query should show the 5 highest-paid teachers, but it gives an error. Why?
--           SELECT FirstName, Salary FROM Teachers
--           WHERE ROW_NUMBER() OVER (ORDER BY Salary DESC) <= 5;
--       Fix it with a CTE.
--       Table: Teachers



-- HW20. [Medium] Who joined each department most recently? Show DeptId, FirstName and JoiningDate, one
--       teacher per department. Use ROW_NUMBER inside a CTE. Leave out teachers with no department.
--       Table: Teachers
