CREATE DATABASE IF NOT EXISTS academico_3fn;
USE academico_3fn;

CREATE TABLE Carrera (
    codigo_carrera VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    titulo VARCHAR(140) NOT NULL,
    duracion VARCHAR(40),
    estado VARCHAR(30) NOT NULL
);

CREATE TABLE Planes_de_Estudio (
    id_Plan_de_Estudio VARCHAR(30) PRIMARY KEY,
    codigo_carrera VARCHAR(30) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_final DATE,
    estado VARCHAR(30) NOT NULL,
    CONSTRAINT fk_plan_carrera
        FOREIGN KEY (codigo_carrera) REFERENCES Carrera(codigo_carrera)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Asignaturas (
    id_Cod_Asignatura VARCHAR(30) PRIMARY KEY,
    id_Plan_de_Estudio VARCHAR(30) NOT NULL,
    Nombre VARCHAR(120) NOT NULL,
    carga_de_horaria VARCHAR(30),
    año_cursada INT NOT NULL,
    CONSTRAINT fk_asignatura_plan
        FOREIGN KEY (id_Plan_de_Estudio) REFERENCES Planes_de_Estudio(id_Plan_de_Estudio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Correlatividades (
    id_Cod_Asignatura VARCHAR(30) NOT NULL,
    id_Cod_Correlativa VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_Cod_Asignatura, id_Cod_Correlativa),
    CONSTRAINT fk_correlativa_asignatura
        FOREIGN KEY (id_Cod_Asignatura) REFERENCES Asignaturas(id_Cod_Asignatura)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_correlativa_requerida
        FOREIGN KEY (id_Cod_Correlativa) REFERENCES Asignaturas(id_Cod_Asignatura)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Profesores (
    legajo VARCHAR(30) PRIMARY KEY,
    Nombre VARCHAR(80) NOT NULL,
    Apellido VARCHAR(80) NOT NULL,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    Telefono VARCHAR(40)
);

CREATE TABLE Ciclo_Lectivo (
    id_ciclo VARCHAR(30) PRIMARY KEY,
    id_comision VARCHAR(30) NOT NULL,
    Año INT NOT NULL,
    Periodo VARCHAR(50) NOT NULL,
    estado VARCHAR(30) NOT NULL
);

CREATE TABLE Comisiones (
    id_comision VARCHAR(30) PRIMARY KEY,
    id_Cod_Asignatura VARCHAR(30) NOT NULL,
    legajo VARCHAR(30) NOT NULL,
    id_ciclo VARCHAR(30) NOT NULL,
    nombre_comision VARCHAR(80) NOT NULL,
    cupo_maximo INT NOT NULL,
    CONSTRAINT fk_comision_asignatura
        FOREIGN KEY (id_Cod_Asignatura) REFERENCES Asignaturas(id_Cod_Asignatura)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_comision_profesor
        FOREIGN KEY (legajo) REFERENCES Profesores(legajo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_comision_ciclo
        FOREIGN KEY (id_ciclo) REFERENCES Ciclo_Lectivo(id_ciclo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Alumno (
    id_legajo VARCHAR(30) PRIMARY KEY,
    Nombre VARCHAR(80) NOT NULL,
    Apellido VARCHAR(80) NOT NULL,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    Correo VARCHAR(120) UNIQUE
);

CREATE TABLE Inscripciones (
    id_inscripcion VARCHAR(30) PRIMARY KEY,
    id_legajo VARCHAR(30) NOT NULL,
    id_comision VARCHAR(30) NOT NULL,
    Fecha_de_inscripcion DATE NOT NULL,
    Condicion VARCHAR(40) NOT NULL,
    CONSTRAINT fk_inscripcion_alumno
        FOREIGN KEY (id_legajo) REFERENCES Alumno(id_legajo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_inscripcion_comision
        FOREIGN KEY (id_comision) REFERENCES Comisiones(id_comision)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Evaluaciones_Parciales (
    id_Evaluacion VARCHAR(30) PRIMARY KEY,
    id_comision VARCHAR(30) NOT NULL,
    numero_de_parcial INT NOT NULL,
    Fecha DATE NOT NULL,
    CONSTRAINT fk_evaluacion_comision
        FOREIGN KEY (id_comision) REFERENCES Comisiones(id_comision)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Nota_Parciales (
    id_inscripcion VARCHAR(30) NOT NULL,
    id_Evaluacion VARCHAR(30) NOT NULL,
    Nota DECIMAL(4, 2) NOT NULL,
    PRIMARY KEY (id_inscripcion, id_Evaluacion),
    CONSTRAINT fk_nota_inscripcion
        FOREIGN KEY (id_inscripcion) REFERENCES Inscripciones(id_inscripcion)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_nota_evaluacion
        FOREIGN KEY (id_Evaluacion) REFERENCES Evaluaciones_Parciales(id_Evaluacion)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Carrera (codigo_carrera, nombre, titulo, duracion, estado) VALUES
    ('ING-SIS', 'Ing. en Sistemas', 'Ingeniero en Sistemas', '5 años', 'Activa'),
    ('TEC-DES', 'Tec. Desarrollo Software', 'Tecnico Sup. en Desarrollo de Software', '3 años', 'Activa');

INSERT INTO Planes_de_Estudio (id_Plan_de_Estudio, codigo_carrera, fecha_inicio, fecha_final, estado) VALUES
    ('P-2023', 'ING-SIS', '2023-03-01', NULL, 'Vigente'),
    ('P-2024', 'TEC-DES', '2024-03-01', NULL, 'Vigente');

INSERT INTO Asignaturas (id_Cod_Asignatura, id_Plan_de_Estudio, Nombre, carga_de_horaria, año_cursada) VALUES
    ('MAT-1', 'P-2023', 'Analisis Matematico I', '96h', 1),
    ('PRG-1', 'P-2024', 'Bases de Datos I', '96h', 2);

INSERT INTO Correlatividades (id_Cod_Asignatura, id_Cod_Correlativa) VALUES
    ('PRG-1', 'MAT-1');

INSERT INTO Profesores (legajo, Nombre, Apellido, DNI, Telefono) VALUES
    ('L-101', 'Juan', 'Perez', '24111222', '261-411000'),
    ('L-210', 'Carlos', 'Ruiz', '18777888', '261-412000');

INSERT INTO Ciclo_Lectivo (id_ciclo, id_comision, Año, Periodo, estado) VALUES
    ('2026-1', 'COM-A', 2026, '1° Cuatrimestre', 'En curso'),
    ('2026-2', 'COM-C', 2026, '2° Cuatrimestre', 'Planificado');

INSERT INTO Comisiones (id_comision, id_Cod_Asignatura, legajo, id_ciclo, nombre_comision, cupo_maximo) VALUES
    ('COM-A', 'MAT-1', 'L-101', '2026-1', 'Comision A', 40),
    ('COM-C', 'PRG-1', 'L-210', '2026-2', 'Comision C', 35);

INSERT INTO Alumno (id_legajo, Nombre, Apellido, DNI, Correo) VALUES
    ('AL-500', 'Lucas', 'Gomez', '45555666', 'lucas@mail.com'),
    ('AL-601', 'Sofia', 'Mendez', '46888999', 'sofia@mail.com');

INSERT INTO Inscripciones (id_inscripcion, id_legajo, id_comision, Fecha_de_inscripcion, Condicion) VALUES
    ('INS-01', 'AL-500', 'COM-A', '2026-03-05', 'Regular'),
    ('INS-02', 'AL-601', 'COM-C', '2026-03-10', 'Promocional');

INSERT INTO Evaluaciones_Parciales (id_Evaluacion, id_comision, numero_de_parcial, Fecha) VALUES
    ('EV-10', 'COM-A', 1, '2026-05-10'),
    ('EV-20', 'COM-C', 1, '2026-05-15');

INSERT INTO Nota_Parciales (id_inscripcion, id_Evaluacion, Nota) VALUES
    ('INS-01', 'EV-10', 8.00),
    ('INS-02', 'EV-20', 10.00);

SELECT * FROM Carrera;

SELECT
    id_legajo AS legajo_alumno,
    Nombre AS nombre_alumno,
    Apellido AS apellido_alumno,
    Correo
FROM Alumno;

SELECT DISTINCT Condicion
FROM Inscripciones;

SELECT id_comision, id_Cod_Asignatura, nombre_comision, cupo_maximo
FROM Comisiones
WHERE cupo_maximo >= 35 AND id_ciclo = '2026-1';

SELECT id_legajo, Nombre, Apellido, Correo
FROM Alumno
WHERE Correo LIKE '%@mail.com';

SELECT id_Plan_de_Estudio, codigo_carrera, fecha_inicio, fecha_final
FROM Planes_de_Estudio
WHERE fecha_final IS NULL;

SELECT id_inscripcion, id_Evaluacion, Nota
FROM Nota_Parciales
ORDER BY Nota DESC, id_inscripcion ASC;

SELECT id_Cod_Asignatura, Nombre, año_cursada
FROM Asignaturas
ORDER BY año_cursada ASC, Nombre ASC;

UPDATE Inscripciones
SET Condicion = 'Promocional'
WHERE id_inscripcion = 'INS-01';

UPDATE Nota_Parciales
SET Nota = 9.00
WHERE id_inscripcion = 'INS-01' AND id_Evaluacion = 'EV-10';

DELETE FROM Nota_Parciales
WHERE id_inscripcion = 'INS-02' AND id_Evaluacion = 'EV-20';