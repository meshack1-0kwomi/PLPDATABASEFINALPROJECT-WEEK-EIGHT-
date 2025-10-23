CREATE DATABASE soma_university;
USE soma_university;
DROP TABLE students_details;
DROP TABLE classes;
DROP TABLE teachers;
CREATE TABLE students_details(
studentID VARCHAR(40),
studentName VARCHAR(255) NOT NULL,
studentGender VARCHAR(20),
dateofBirth DATE,
studentClass VARCHAR(15) NOT NULL,
PRIMARY KEY (studentID)
);
CREATE TABLE teachers(
staffID VARCHAR(20),
tscNumber VARCHAR(40) unique,
teacherName VARCHAR(75),
teacherGender VARCHAR(20),
teacheremail VARCHAR(100) UNIQUE,
teacherClass VARCHAR(15),
PRIMARY KEY(teacherName)
);
CREATE TABLE classes(
classID VARCHAR(20),
className VARCHAR(20),
classTeachers VARCHAR(75),
noOfstudents INTEGER,
studentsInClassID VARCHAR(40),
PRIMARY KEY (className),
FOREIGN KEY (studentsInClassID) REFERENCES students_details(studentID),
FOREIGN KEY (classTeachers) REFERENCES teachers(teacherName)
);