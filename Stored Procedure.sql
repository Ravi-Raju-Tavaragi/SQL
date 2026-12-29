--Stored Procedures

create Procedure sp_InsertDepartment
(
@DeptId int,
@DeptCode varchar(10),
@DeptName varchar(50),
@Block char(1),
@EstablishYear smallint
)
as
begin
insert into Departments
values(@DeptId, @DeptCode, @DeptName, @Block, @EstablishYear)
End



select * from Departments;


EXEC sp_InsertDepartment 10, 'PEC', 'Power Electronics', 'B', 2026;

select * from Departments;