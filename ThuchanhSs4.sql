CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    InstructorID VARCHAR(10) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName NVARCHAR(150) NOT NULL,
    ShortDescription NVARCHAR(255),
    TotalSessions INT CHECK (TotalSessions > 0),
    InstructorID VARCHAR(10),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    StudentID VARCHAR(10),
    CourseID VARCHAR(10),
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    StudentID VARCHAR(10),
    CourseID VARCHAR(10),
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore >= 0 AND MidtermScore <= 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore >= 0 AND FinalScore <= 10),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID, CourseID) REFERENCES Enrollment(StudentID, CourseID) 
);

INSERT INTO Student (StudentID, FullName, DateOfBirth, Email) VALUES
('SV001', N'Nguyễn Văn An', '2002-05-15', 'an.nguyen@email.com'),
('SV002', N'Trần Thị Bích', '2003-08-20', 'bich.tran@email.com'),
('SV003', N'Lê Hoàng Cường', '2001-12-10', 'cuong.le@email.com'),
('SV004', N'Phạm Mỹ Dung', '2002-03-25', 'dung.pham@email.com'),
('SV005', N'Hoàng Tấn Đạt', '2003-07-30', 'dat.hoang@email.com');

INSERT INTO Instructor (InstructorID, FullName, Email) VALUES
('GV001', N'Tiến sĩ Phạm Minh Tuấn', 'tuan.pham@university.edu'),
('GV002', N'Thạc sĩ Lê Thu Hà', 'ha.le@university.edu'),
('GV003', N'Giáo sư Nguyễn Tài', 'tai.nguyen@university.edu'),
('GV004', N'Thạc sĩ Vũ Trọng Phụng', 'phung.vu@university.edu'),
('GV005', N'Tiến sĩ Đinh Quang Anh', 'anh.dinh@university.edu');

INSERT INTO Course (CourseID, CourseName, ShortDescription, TotalSessions, InstructorID) VALUES
('CS101', N'Nhập môn Lập trình', N'Học lập trình cơ bản với C/C++', 30, 'GV001'),
('CS102', N'Cơ sở dữ liệu', N'Thiết kế và truy vấn CSDL quan hệ', 45, 'GV002'),
('MATH01', N'Toán rời rạc', N'Logic học, đồ thị và thuật toán', 40, 'GV003'),
('ENG101', N'Tiếng Anh chuyên ngành', N'Tiếng Anh cho dân CNTT', 30, 'GV004'),
('AI201', N'Trí tuệ nhân tạo', N'Giới thiệu về Machine Learning', 60, 'GV005');

INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate) VALUES
('SV001', 'CS101', '2023-09-01'),
('SV001', 'CS102', '2023-09-02'),
('SV002', 'MATH01', '2023-09-01'),
('SV003', 'AI201', '2023-09-03'),
('SV004', 'ENG101', '2023-09-04'),
('SV005', 'CS102', '2023-09-05');

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES
('SV001', 'CS101', 7.5, 8.0),
('SV001', 'CS102', 6.0, 7.5),
('SV002', 'MATH01', 8.5, 9.0),
('SV003', 'AI201', 5.5, 6.5),
('SV005', 'CS102', 9.0, 9.5);

UPDATE Student
SET Email = 'an.nguyen.new@email.com'
WHERE StudentID = 'SV001';

UPDATE Course
SET ShortDescription = N'Thiết kế, truy vấn và tối ưu hóa CSDL quan hệ'
WHERE CourseID = 'CS102';

UPDATE Result
SET FinalScore = 8.0
WHERE StudentID = 'SV003' AND CourseID = 'AI201';

DELETE FROM Result
WHERE StudentID = 'SV001' AND CourseID = 'CS102';

DELETE FROM Enrollment
WHERE StudentID = 'SV001' AND CourseID = 'CS102';

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT 
    e.EnrollmentDate,
    s.StudentID, 
    s.FullName AS StudentName, 
    c.CourseID, 
    c.CourseName
FROM Enrollment e
JOIN Student s ON e.StudentID = s.StudentID
JOIN Course c ON e.CourseID = c.CourseID;

SELECT 
    r.StudentID, 
    s.FullName AS StudentName,
    r.CourseID, 
    c.CourseName,
    r.MidtermScore, 
    r.FinalScore,
    (r.MidtermScore + r.FinalScore)/2 AS AverageScore
FROM Result r
JOIN Student s ON r.StudentID = s.StudentID
JOIN Course c ON r.CourseID = c.CourseID;