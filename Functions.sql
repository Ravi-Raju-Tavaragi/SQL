create function fn_getStudentDetailsByID(
@StudentID Smallint 
)
returns table
AS
Return
select * From Students
where StudentId = @StudentID;


--select * from Students;
select * from fn_getStudentDetailsByID(1001);

--create scaller function
create function fn_getSalaryAfterTaxDeduction(
@TeacherID smallint
)
returns int
As
Begin

declare @output as int
select @output = (Salary - (0.30 * Salary)) From Teachers
where TeacherId = @TeacherID

Return @output
End

select * from Teachers;

select * from fn_getSalaryAfterTaxDeduction(105);

SELECT dbo.fn_getSalaryAfterTaxDeduction(105) AS SalaryAfterTax;