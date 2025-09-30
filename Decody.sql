CREATE DATABASE Academy;

use Academy;


CREATE TABLE Faculties(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Financing MONEY NOT NULL DEFAULT(0),
	[name] NVARCHAR(100) NOT NULL UNIQUE,

	CONSTRAINT Financing_of_faculties CHECK (Faculties.financing > 0),
	CONSTRAINT Name_of_faculties CHECK(Faculties.[name] NOT LIKE '/\n\n/g'),
);


CREATE TABLE Departments(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Financing MONEY NOT NULL DEFAULT 0,
	[name] NVARCHAR(100) NOT NULL UNIQUE,
	FacultyId INT NOT NULL,

	CONSTRAINT Financing_of_deparments CHECK (Departments.financing > 0),
	CONSTRAINT Name_of_departments CHECK(Departments.[name] NOT LIKE '/\n\n/g'),
	FOREIGN KEY (FacultyId)  REFERENCES Faculties(Id)
);

CREATE TABLE Groups(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[name] NVARCHAR(10) NOT NULL UNIQUE,
	[year] INT NOT NULL,
	DepartmentId INT NOT NULL,

	CONSTRAINT Name_of_groups CHECK(Groups.[name] NOT LIKE '/\n\n/g'),
	CONSTRAINT Year_of_groups CHECK (Groups.[year] >= 1 AND Groups.[year] <= 5),
	FOREIGN KEY (DepartmentId) REFERENCES Departments(id)
);

CREATE TABLE Curators(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[name] NVARCHAR(max) NOT NULL,
	Surname NVARCHAR(max) NOT NULL,

	CONSTRAINT Name_curators CHECK(Curators.[name] NOT LIKE '/\n\n/g'),
	CONSTRAINT Surname_curators CHECK(Curators.[name] NOT LIKE '/\n\n/g')
);


CREATE TABLE GroupsCurators(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	CuratorId INT NOT NULL,
	GroupId INT NOT NULL,

	FOREIGN KEY (GroupId) REFERENCES Groups(Id),
	FOREIGN KEY (CuratorId) REFERENCES Curators(Id)
);


CREATE TABLE Subjects(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[name] NVARCHAR(100) NOT NULL UNIQUE,


	CONSTRAINT Name_of_subjects CHECK (Subjects.[name] NOT LIKE '/\n\n/g')
);
go

CREATE TABLE Teachers(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[name] NVARCHAR(max) NOT NULL,
	Salary MONEY NOT NULL,
	Surname NVARCHAR(max) NOT NULL,

	CONSTRAINT Name_of_teachers CHECK (Teachers.[name] NOT LIKE '/\n\n/g'),
	CONSTRAINT Salary_of_teachers CHECK (Teachers.Salary > 0),
	CONSTRAINT Surname_of_teachers CHECK (Teachers.Surname NOT LIKE '/\n\n/g')
);
go

CREATE TABLE Lectures (
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	LectureRoom NVARCHAR(max) NOT NULL,
	SubjectId INT NOT NULL,
	TeacherId INT NOT NULL,

	FOREIGN KEY (TeacherId) REFERENCES Teachers(Id),
	FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
	CONSTRAINT Room_of_lectures CHECK (Lectures.LectureRoom NOT LIKE '/\n\n/g'),
);
go

CREATE TABLE GroupsLectures(
	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	GroupId INT NOT NULL,
	LectureId INT NOT NULL,


	FOREIGN KEY (GroupId) REFERENCES Groups(id),
	FOREIGN KEY (LectureId) REFERENCES Lectures(id)
);
go
