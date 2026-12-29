USE [Practice]
GO

/****** Object:  View [dbo].[vw_StudentDetails1]    Script Date: 29-12-2026 12:22:55 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER VIEW [dbo].[vw_StudentDetails1]
AS
/*
SELECT
    S.FirstName,
    S.LastName,
    T.FirstName AS MentorName,
    D.DeptName AS DepartmentName
FROM Students S
LEFT JOIN Departments D
    ON S.DeptId = D.DeptId
LEFT JOIN Teachers T
    ON S.MentorId = T.TeacherId;*/

--View inside view 
    select * from vm_GetTeacherDetails;
GO


