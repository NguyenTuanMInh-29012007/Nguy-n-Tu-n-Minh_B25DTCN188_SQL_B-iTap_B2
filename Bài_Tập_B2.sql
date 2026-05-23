CREATE DATABASE studentsManagement;
use studentsManagement;

-- Bài tập 1
CREATE TABLE Classes(
	Class_ID INT PRIMARY KEY auto_increment,
    Class_name VARCHAR(100) NOT NULL,
    School_year VARCHAR(20) NOT NULL
);


CREATE TABLE Students(
	Student_ID INT PRIMARY KEY auto_increment,
    Student_name VARCHAR(50) NOT NULL,
    Date_of_birth DATE NOT NULL,
    Class_ID INT,
    FOREIGN KEY (Class_ID) REFERENCES Classes(Class_ID)
);



-- Bài 2
CREATE TABLE Students(
	Student_ID INT PRIMARY KEY auto_increment,
    Student_name VARCHAR(50) NOT NULL
);

CREATE TABLE `Subject`(
	Subject_ID INT PRIMARY KEY auto_increment,
    Subject_naem VARCHAR(50) NOT NULL UNIQUE,
    credits INT NOT NULL CHECK(credits > 0)
);


-- Bài 3:
CREATE TABLE Students(
    Student_ID INT PRIMARY KEY,
    Student_name VARCHAR(50) NOT NULL
);

CREATE TABLE `Subject`(
    Subject_ID INT PRIMARY KEY,
    Subject_name VARCHAR(50) NOT NULL UNIQUE,
    credits INT NOT NULL CHECK(credits > 0)
);


CREATE TABLE Enrollment(
    Student_ID INT,
    Subject_ID INT,
    Enrollment_Date DATE NOT NULL,
    PRIMARY KEY(Student_ID, Subject_ID),
    FOREIGN KEY(Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY(Subject_ID) REFERENCES Subject(Subject_ID)
);