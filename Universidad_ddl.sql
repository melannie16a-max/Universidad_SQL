CREATE DATABASE IF NOT EXISTS Universidad;
DROP TABLE IF EXISTS Inscripciones, Cursos, Profesor, Estudiante, Departamento;
USE Universidad;

CREATE TABLE IF NOT EXISTS Estudiante(
	EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Departamento(
	DepartamentoID INT PRIMARY KEY,
    NombreDepartamento VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Profesor(
	ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100),
    DepartamentoID INT,
    FOREIGN KEY(DepartamentoID) REFERENCES Departamento(DepartamentoID)
);

CREATE TABLE IF NOT EXISTS Cursos(
	CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100),
    ProfesorID INT,
    FOREIGN KEY(ProfesorID) REFERENCES Profesor(ProfesorID)
);

CREATE TABLE IF NOT EXISTS Inscripciones(
	CursoID INT,
    EstudianteID INT,
    PRIMARY KEY(CursoID, EstudianteID),
    FOREIGN KEY(CursoID) REFERENCES Cursos(CursoID),
    FOREIGN KEY(EstudianteID) REFERENCES Estudiante(EstudianteID)
);