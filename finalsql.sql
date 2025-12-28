create database learn_ease

    

-- Insert another admin with a different password
INSERT INTO Users (FullName, Email, PasswordHash, UserType, CreatedDate, IsActive)
VALUES (
    'John Doe (Admin)', 
    'john.admin1@learnease.com', 
    -- Hash for 'SecurePass123!' 
    '0uGJiWW1I3OYUXQ01lY6nAeZW8aBPf4YryG6RcYF8jM=', 
    'Admin', 
    GETDATE(), 
    1
);

select * from Users

INSERT INTO Users (FullName, Email, PasswordHash, UserType) 
VALUES ('Test3', 'test3@test.com', 'hash', 'Admin');

CREATE TABLE Courses (
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseCode NVARCHAR(20) NOT NULL UNIQUE,
    CourseName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(MAX),
    EducatorID INT NOT NULL,
    Category NVARCHAR(50),
    Credits INT DEFAULT 3,
    MaxStudents INT DEFAULT 30,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    StartDate DATE,
    EndDate DATE,
    CONSTRAINT FK_Courses_Users FOREIGN KEY (EducatorID) REFERENCES Users(UserID)
);

INSERT INTO Courses (CourseCode, CourseName, Description, EducatorID, Category, Credits, MaxStudents)
VALUES 
('CS101', 'Introduction to Programming', 'Basic programming concepts using Python', 1, 'Computer Science', 3, 30),
('MATH201', 'Calculus I', 'Limits, derivatives, and integrals', 1, 'Mathematics', 4, 40),
('ENG102', 'English Composition', 'Academic writing and research skills', 1, 'Humanities', 3, 25);

select * from courses

-- Create Enrollments table if it doesn't exist
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Enrollments')
BEGIN
    CREATE TABLE Enrollments (
        EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
        StudentID INT NOT NULL,
        CourseID INT NOT NULL,
        EnrollmentDate DATETIME DEFAULT GETDATE(),
        Status NVARCHAR(20) DEFAULT 'Active',
        CONSTRAINT FK_Enrollments_Users FOREIGN KEY (StudentID) REFERENCES Users(UserID),
        CONSTRAINT FK_Enrollments_Courses FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
    );
END

-- Also ensure Courses table exists with all required columns
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Courses')
BEGIN
    CREATE TABLE Courses (
        CourseID INT IDENTITY(1,1) PRIMARY KEY,
        CourseCode NVARCHAR(20) NOT NULL UNIQUE,
        CourseName NVARCHAR(100) NOT NULL,
        Description NVARCHAR(MAX),
        EducatorID INT NOT NULL,
        Category NVARCHAR(50),
        Credits INT DEFAULT 3,
        MaxStudents INT DEFAULT 30,
        IsActive BIT DEFAULT 1,
        CreatedDate DATETIME DEFAULT GETDATE(),
        StartDate DATE,
        EndDate DATE,
        CONSTRAINT FK_Courses_Users FOREIGN KEY (EducatorID) REFERENCES Users(UserID)
    );
    
    -- Insert sample courses
    INSERT INTO Courses (CourseCode, CourseName, Description, EducatorID, Category, Credits, MaxStudents)
    VALUES 
    ('CS101', 'Introduction to Programming', 'Basic programming concepts using Python', 1, 'Computer Science', 3, 30),
    ('MATH201', 'Calculus I', 'Limits, derivatives, and integrals', 1, 'Mathematics', 4, 40),
    ('ENG102', 'English Composition', 'Academic writing and research skills', 1, 'Humanities', 3, 25);
END

-- Create CourseDetails table for extended course information
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'CourseDetails')
BEGIN
    CREATE TABLE CourseDetails (
        CourseDetailID INT IDENTITY(1,1) PRIMARY KEY,
        CourseID INT NOT NULL,
        LearningObjectives NVARCHAR(MAX),
        Prerequisites NVARCHAR(MAX),
        Syllabus NVARCHAR(MAX),
        MaterialsRequired NVARCHAR(MAX),
        AssessmentMethods NVARCHAR(MAX),
        GradingPolicy NVARCHAR(MAX),
        OfficeHours NVARCHAR(500),
        ContactEmail NVARCHAR(100),
        WebsiteURL NVARCHAR(200),
        CreatedDate DATETIME DEFAULT GETDATE(),
        UpdatedDate DATETIME DEFAULT GETDATE(),
        CONSTRAINT FK_CourseDetails_Courses FOREIGN KEY (CourseID) REFERENCES Courses(CourseID) ON DELETE CASCADE
    );
    
    -- Insert dummy data for existing courses
    INSERT INTO CourseDetails (CourseID, LearningObjectives, Prerequisites, Syllabus, MaterialsRequired, AssessmentMethods, GradingPolicy, OfficeHours, ContactEmail, WebsiteURL)
    VALUES 
    (1, 
     '1. Understand basic programming concepts\n2. Write simple Python programs\n3. Use variables, loops, and functions\n4. Debug basic programs',
     'No prior programming experience required',
     'Week 1: Introduction to Programming\nWeek 2: Variables and Data Types\nWeek 3: Control Structures\nWeek 4: Functions\nWeek 5: Lists and Dictionaries\nWeek 6: File Handling\nWeek 7: Final Project',
     '1. Laptop with Python installed\n2. Text editor or IDE\n3. Internet connection',
     'Weekly assignments (40%)\nMid-term exam (20%)\nFinal project (30%)\nClass participation (10%)',
     'A: 90-100%\nB: 80-89%\nC: 70-79%\nD: 60-69%\nF: Below 60%',
     'Monday & Wednesday: 2-4 PM\nFriday: 10 AM-12 PM',
     'prof.smith@learnease.com',
     'https://courses.learnease.com/cs101'
    ),
    (2,
     '1. Understand limits and continuity\n2. Calculate derivatives\n3. Apply integration techniques\n4. Solve real-world problems using calculus',
     'High school algebra and trigonometry',
     'Week 1: Limits and Continuity\nWeek 2: Derivatives - Basics\nWeek 3: Applications of Derivatives\nWeek 4: Integration - Basics\nWeek 5: Techniques of Integration\nWeek 6: Applications of Integration\nWeek 7: Review and Final Exam',
     '1. Textbook: Calculus Early Transcendentals\n2. Graphing calculator\n3. Notebook for problem solving',
     'Homework (30%)\nQuizzes (20%)\nMid-term exam (20%)\nFinal exam (30%)',
     'A: 93-100%\nB: 85-92%\nC: 77-84%\nD: 70-76%\nF: Below 70%',
     'Tuesday & Thursday: 1-3 PM\nBy appointment',
     'prof.jones@learnease.com',
     'https://courses.learnease.com/math201'
    ),
    (3,
     '1. Develop academic writing skills\n2. Conduct effective research\n3. Construct logical arguments\n4. Cite sources properly',
     'None',
     'Week 1: Introduction to Academic Writing\nWeek 2: Thesis Statements\nWeek 3: Research Methods\nWeek 4: Argument Development\nWeek 5: Citation Styles\nWeek 6: Revision Techniques\nWeek 7: Final Paper',
     '1. MLA Handbook\n2. Access to library databases\n3. Word processing software',
     'Writing assignments (50%)\nResearch paper (30%)\nPeer reviews (10%)\nClass participation (10%)',
     'A: 90-100%\nB: 80-89%\nC: 70-79%\nD: 60-69%\nF: Below 60%',
     'Monday: 10 AM-12 PM\nWednesday: 2-4 PM\nFriday: 1-2 PM',
     'prof.davis@learnease.com',
     'https://courses.learnease.com/eng102'
    );
END

select * from courses

drop table courses

INSERT INTO Courses 
(
    CourseCode,
    CourseName,
    Description,
    EducatorID,
    Category,
    Credits,
    MaxStudents,
    IsActive,
    StartDate,
    EndDate
)
VALUES
('CS107', 'Introduction to Computer Science',
 'Basics of computer science, programming concepts, and problem solving.',
 2, 'Computer Science', 3, 40, 1, '2025-01-10', '2025-04-10'),

('WD201', 'Web Development',
 'HTML, CSS, Bootstrap, JavaScript, and ASP.NET basics.',
 2, 'Web Development', 4, 35, 1, '2025-02-01', '2025-05-01'),

('DB301', 'Database Management Systems',
 'Relational databases, SQL, normalization, and transactions.',
 3, 'Database', 3, 30, 1, '2025-01-15', '2025-04-15'),

('SE202', 'Software Engineering',
 'Software development life cycle, UML, and project management.',
 3, 'Software Engineering', 3, 30, 1, '2025-02-10', '2025-05-10'),

('AI401', 'Introduction to Artificial Intelligence',
 'AI concepts including search, machine learning, and expert systems.',
 2, 'Artificial Intelligence', 4, 25, 1, '2025-03-01', '2025-06-01')