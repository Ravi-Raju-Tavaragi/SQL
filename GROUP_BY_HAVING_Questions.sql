/* =====================================================================
   08. GROUP BY and HAVING
   GROUP BY = one result row per group. HAVING = filter groups (WHERE filters rows).
   Every column in SELECT must be in GROUP BY or inside an aggregate.
   Class questions : 10 (Medium, Complex)
   Homework        : 25 (5 Simple, 10 Medium, 10 Complex)
   Write your query below each question.
   ===================================================================== */

USE lms_batch2;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Medium] How many students come from each city? Show City and the number of students in a column
--     called StudentCount, with the biggest city first.
--     Table: Students


-- Q2. [Medium] How many students are there in each department? Show DeptId and StudentCount, sorted by DeptId.
--     Table: Students


-- Q3. [Medium] The accounts office wants the total fees collected for each admission type (CET, COMEDK,
--     Management). Show AdmissionType and TotalFees, highest first.
--     Table: Students


-- Q4. [Medium] For each teacher designation, show how many teachers have it and the highest salary in it.
--     Show Designation, TeacherCount and HighestSalary.
--     Table: Teachers


-- Q5. [Medium] Show the average CGPA of each batch (AdmissionYear), sorted by year.
--     Why is the average for the 2026 batch empty (NULL)?
--     Table: Students


-- Q6. [Complex] Which cities have more than 15 students? Show City and StudentCount, biggest first.
--     Table: Students


-- Q7. [Complex] Looking only at Active students, which departments have an average CGPA above 7.6?
--     Show DeptId, the number of Active students (ActiveStudents) and AvgCGPA, best first.
--     Which condition goes in WHERE and which in HAVING, and why?
--     Table: Students


-- Q8. [Complex] How many male and how many female students does each department have?
--     Show DeptId, Gender and StudentCount, sorted by DeptId and then Gender.
--     Table: Students


-- Q9. [Complex] For each department (DeptId), show the number of teachers (TeacherCount) and their first names
--     in one line, A to Z (TeacherNames). Why is there a group where DeptId is NULL?
--     Table: Teachers


-- Q10. [Complex] Run  SELECT City, FirstName, COUNT(*) FROM Students GROUP BY City  and read the error.
--      Why does it fail? Fix it so that each city shows the number of students and all their
--      first names in one line (column FirstNames).
--      Table: Students



/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] How many students come from each state? Show State and StudentCount.
--      Table: Students


-- HW2. [Simple] How many teachers hold each designation? Show Designation and TeacherCount.
--      Table: Teachers


-- HW3. [Simple] How many students are there in each batch (AdmissionYear)? Show AdmissionYear and StudentCount.
--      Table: Students


-- HW4. [Simple] How many departments are there in each Block? Show Block and DeptCount.
--      Table: Departments


-- HW5. [Simple] How many students are Active and how many are Inactive? Show Status and StudentCount.
--      Table: Students


-- HW6. [Medium] Show the average salary for each designation, highest average first.
--      Table: Teachers


-- HW7. [Medium] Show the total fees collected from each city, highest first.
--      Table: Students


-- HW8. [Medium] Show the highest CGPA in each department (DeptId), sorted by DeptId.
--      Table: Students


-- HW9. [Medium] How many students have 0, 1, 2, 3 and 4 backlogs? Show Backlogs and StudentCount, sorted by Backlogs.
--      Table: Students


-- HW10. [Medium] Looking only at Inactive students, how many came through each admission type?
--       Table: Students


-- HW11. [Medium] How many teachers live in each city? Show City and TeacherCount, most first.
--       Table: Teachers


-- HW12. [Medium] Show the average CGPA of male students and of female students (group by Gender).
--       Table: Students


-- HW13. [Medium] For each department (DeptId), show the earliest and the latest teacher JoiningDate,
--       in columns called FirstJoined and LastJoined.
--       Table: Teachers


-- HW14. [Medium] How many students does each mentor (MentorId) look after? Show MentorId and StudentCount,
--       most first. What does the row with MentorId NULL mean?
--       Table: Students


-- HW15. [Medium] How many students joined in each year through each admission type?
--       Show AdmissionYear, AdmissionType and StudentCount, sorted by year and then type.
--       Table: Students


-- HW16. [Complex] Which states have fewer than 10 students? Show State and StudentCount.
--       Table: Students


-- HW17. [Complex] Which designations have an average salary of more than 1,00,000? Show Designation and AvgSalary.
--       Table: Teachers


-- HW18. [Complex] Which departments (DeptId) have more than 25 students? Show DeptId and StudentCount, most first.
--       Table: Students


-- HW19. [Complex] Which mentors look after 10 or more students? Leave out students who have no mentor.
--       Show MentorId and StudentCount, most first.
--       Table: Students


-- HW20. [Complex] Looking only at Active students, which cities have at least 10 Active students AND an average
--       CGPA above 7.5? Show City, ActiveStudents and AvgCGPA.
--       Table: Students


-- HW21. [Complex] Show the 3 cities that paid the most fees in total. Show City and TotalFees.
--       Table: Students


-- HW22. [Complex] For each batch (AdmissionYear), show the number of students (StudentCount) and how many of them
--       have a CGPA (WithCGPA). Explain the numbers for the 2026 batch.
--       Table: Students


-- HW23. [Complex] For each designation, show the number of teachers and their first names in one line, highest-paid
--       first. If two earn the same, put them in alphabetical order. Name the columns TeacherCount and Teachers.
--       Table: Teachers


-- HW24. [Complex] For each department (DeptId), show the gap between the highest and the lowest CGPA (CGPAGap).
--       Show only departments where the gap is more than 3.5.
--       Table: Students


-- HW25. [Complex] Which cities have students from all three admission types (CET, COMEDK and Management)?
--       Show City and the number of different admission types. (Hint: COUNT(DISTINCT ...).)
--       Table: Students
