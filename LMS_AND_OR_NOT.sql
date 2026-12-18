/* =====================================================================
   03. AND, OR, NOT
   Combine conditions. AND = all true, OR = any true, NOT = opposite. Use brackets when you mix AND with OR
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Hostel allocation: show the female students from Bengaluru.
--     Show FirstName, LastName and City.
--     Table: Students
select * from Students;

select FirstName, LastName, City from Students

-- Q2. [Simple] Show the students from Kolkata or Delhi. Show FirstName, LastName and City.
--     Table: Students


-- Q3. [Simple] Show the teachers who are not Assistant Professors. Use NOT.
--     Show FirstName, LastName and Designation.
--     Table: Teachers


-- Q4. [Simple] Show the first-year students (2026 batch) who are Active. Show FirstName, LastName and Status.
--     Table: Students


-- Q5. [Medium] The placement cell wants final-year students (2023 batch) who are Active, have 0 backlogs
--     and a CGPA of 7.5 or more. Show FirstName, LastName and CGPA.
--     Table: Students
select FirstName, LastName, CGPA from Students
where (CGPA >= 7.5) and (Backlogs = 0) and (Status = 'Active') and (AdmissionYear = 2023); 

-- Q6. [Medium] Show the teachers who are Professors OR have more than 15 years of experience.
--     Show FirstName, Designation and ExperienceYears.
--     Table: Teachers
select * from Teachers;

select FirstName, Designation, ExperienceYears from Teachers
where (Designation = 'Professor') or (ExperienceYears > 15);


-- Q7. [Medium] Show the students who are from neither Bengaluru nor Mysuru. Show FirstName, LastName and City.
--     Table: Students
select FirstName, LastName, City from Students
where (City != 'Bengaluru') and (City != 'Mysuru');

select FirstName, LastName, City from Students
where City NOT IN ('Bengaluru', 'Mysuru');

-- Q8. [Complex] ECE (DeptId 3) and EEE (DeptId 4) want their students who have a CGPA below 6.5.
--     Show FirstName, DeptId and CGPA. Run it with and without brackets. Why are the results different?
--     Table: Students


-- Q9. [Complex] Mentors must call two groups of students: everyone who is Inactive, and Active students
--     with 2 or more backlogs. Show FirstName, Status and Backlogs in one query.
--     Table: Students
select FirstName, Status, Backlogs from Students
where (Status = 'Inactive') or (Status = 'Active' and Backlogs >= 2);

-- Q10. [Complex] Show the students who are NOT (from Karnataka AND admitted through CET).
--      Write it once with NOT ( ... AND ... ), and once with OR and <>.
--      Check that both queries return the same number of rows.
--      Table: Students



/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the male students in CSE (DeptId 1). Show FirstName and LastName.
--      Table: Students


-- HW2. [Simple] Show the teachers in Mechanical (DeptId 5) or Civil (DeptId 6). Show FirstName and DeptId.
--      Table: Teachers


-- HW3. [Simple] Show the students who are not Inactive. Use NOT. Show FirstName, LastName and Status.
--      Table: Students


-- HW4. [Simple] Show the 2024 batch students from Chennai. Show FirstName, LastName and City.
--      Table: Students


-- HW5. [Simple] Show the departments in Block A or Block B. Show DeptCode and Block.
--      Table: Departments


-- HW6. [Medium] Show the Active AIML students (DeptId 7) whose CGPA is above 8. Show FirstName and CGPA.
--      Table: Students


-- HW7. [Medium] Students who need extra classes: CGPA below 6 OR 3 or more backlogs.
--      Show FirstName, CGPA and Backlogs.
--      Table: Students


-- HW8. [Medium] Show the teachers who joined after 2015 and earn less than 1,00,000.
--      Show FirstName, JoiningDate and Salary.
--      Table: Teachers


-- HW9. [Medium] Show the students from Pune or Mumbai who came through COMEDK.
--      Show FirstName, City and AdmissionType. Think about brackets.
--      Table: Students


-- HW10. [Medium] Show the students who are not in CSE, ISE or AIML (DeptId 1, 2, 7). Use NOT IN.
--       Show FirstName and DeptId.
--       Table: Students


-- HW11. [Medium] Show the students from Hyderabad whose first name does not start with A. Use NOT LIKE.
--       Table: Students


-- HW12. [Medium] The office is updating records: show the teachers who have no phone number OR no department.
--       Show FirstName, Phone and DeptId.
--       Table: Teachers


-- HW13. [Medium] Show the students whose CGPA is NOT between 6 and 9. Use NOT BETWEEN. Show FirstName and CGPA.
--       Table: Students


-- HW14. [Medium] Show the female teachers who are Professors or Associate Professors.
--       Show FirstName and Designation. Think about brackets.
--       Table: Teachers


-- HW15. [Medium] Show the students from outside Karnataka who paid more than 2,00,000 this year.
--       Show FirstName, State and FeesPaid.
--       Table: Students


-- HW16. [Complex] Scholarship shortlist: Active students of the 2024 or 2025 batch with a CGPA of 9 or more
--       and 0 backlogs. Show FirstName, AdmissionYear and CGPA.
--       Table: Students


-- HW17. [Complex] Show the students from Karnataka, but not from Bengaluru, who were admitted through Management.
--       Show FirstName, City and AdmissionType.
--       Table: Students


-- HW18. [Complex] Show the teachers who are not Professors, live in Bengaluru or Mangaluru,
--       and earn more than 75,000. Show FirstName, City, Designation and Salary.
--       Table: Teachers


-- HW19. [Complex] Show the students who are either from Tamil Nadu with a CGPA above 8, or from Telangana
--       with a CGPA above 7. Show FirstName, State and CGPA.
--       Table: Students


-- HW20. [Complex] Show the students who do NOT have a CGPA above 8. Why are the 30 first-year students
--       missing from your result? Change the query so that they appear too.
--       Table: Students
