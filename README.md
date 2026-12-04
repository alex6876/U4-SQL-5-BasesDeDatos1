# Gestion Academica Universitaria en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema academico universitario que administra carreras, planes de estudio, asignaturas, correlatividades, profesores, ciclos lectivos, comisiones, alumnos, inscripciones, evaluaciones parciales y notas.

## En Que Consiste el Trabajo

El trabajo consiste en llevar el modelo de datos academico desde un formato desnormalizado hasta **Tercera Forma Normal (3FN)** e implementarlo en SQL para estructurar y manipular la informacion del circuito academico:

- **Definicion de estructura (DDL):** Creacion de la base de datos `academico_3fn` y de sus 11 tablas (`Carrera`, `Planes_de_Estudio`, `Asignaturas`, `Correlatividades`, `Profesores`, `Ciclo_Lectivo`, `Comisiones`, `Alumno`, `Inscripciones`, `Evaluaciones_Parciales` y `Nota_Parciales`), configurando claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre ofertas academicas, cursadas, docentes, estudiantes, inscripciones y calificaciones.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de datos con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones compuestas (`AND`), busqueda por patrones (`LIKE`), verificacion de valores nulos (`IS NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion de condiciones de cursada y calificaciones parciales, y eliminacion puntual de registros en `Nota_Parciales` manteniendo la consistencia de la base de datos.

## Objetivo del Repositorio

Servir como respaldo y material practico de implementacion SQL y manipulacion de datos sobre un modelo relacional normalizado en 3FN listo para ejecutarse y probarse en un motor SQL.
```[cite: 6]
