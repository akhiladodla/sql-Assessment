DELIMITER $$

CREATE PROCEDURE GetStudentReport()
BEGIN

SELECT 
    s.RollNo,
    s.StudentName,
    d.DepartmentName AS Department,
    COUNT(r.SubjectID) AS TotalSubjects,
    SUM(r.Marks) AS TotalMarks,
    AVG(r.Marks) AS AverageMarks,
    MAX(r.Marks) AS HighestMarks,
    MIN(r.Marks) AS LowestMarks
FROM Students s
JOIN Departments d ON s.DepartmentID = d.DepartmentID
JOIN Results r ON s.RollNo = r.RollNo
GROUP BY s.RollNo, s.StudentName, d.DepartmentName;

END $$

DELIMITER ;