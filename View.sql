select * from Students; 

CREATE VIEW vw_StudentDetails




select * from [vw_StudentDetails];

CREATE VIEW vm_GetTeacherDetails
AS
select FirstName+' '+LastName as FullName,
Email as EID, Phone as MobNo, Designation as Occupation 
From Teachers

select * from vm_GetTeacherDetails;

CREATE VIEW vw_StudentDetails1
AS
SELECT
    S.FirstName,
    S.LastName,
    T.FirstName AS MentorName,
    D.DeptName AS DepartmentName
FROM Students S
LEFT JOIN Departments D
    ON S.DeptId = D.DeptId
LEFT JOIN Teachers T
    ON S.MentorId = T.TeacherId;


select * from vw_StudentDetails1