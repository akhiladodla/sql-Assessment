CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Students (
    RollNo INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Gender VARCHAR(10) CHECK (Gender IN ('Male','Female')),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Subjects (
    SubjectID INT PRIMARY KEY AUTO_INCREMENT,
    SubjectName VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Results (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    RollNo INT,
    SubjectID INT,
    Semester INT,
    Marks INT CHECK (Marks BETWEEN 0 AND 100),
    FOREIGN KEY (RollNo) REFERENCES Students(RollNo),
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);
