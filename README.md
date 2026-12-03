# Normalización de Base de Datos - Universidad

En este repositorio comparto el diseño relacional ya normalizado (hasta 4FN), el diagrama Entidad-Relación (ER) y el script SQL (DDL) para la base de datos **Universidad**. Todo parte de una tabla inicial donde estaba toda la información junta, lo que hacía que se repitieran muchos datos y complicaba el manejo de la base.

## Estructura del Repositorio

* `universidad_ddl.sql`: Script SQL con la creación de la base de datos y las 5 tablas normalizadas, junto con sus llaves primarias y foráneas.
* `diagrama_er.png`: Diagrama Entidad-Relación sacado a partir del modelo en MySQL Workbench.
* `README.md`: Breve resumen de cómo se fue aplicando cada forma normal.

---

## Proceso de Normalización

### 1. Primera Forma Normal (1FN)
* **Problema inicial:** La tabla `Universidad` mezclaba datos de estudiantes, cursos, profesores y departamentos en un solo lugar sin una llave primaria definida, así que se terminaban repitiendo filas cada vez que un estudiante se inscribía a un curso.
* **Acción tomada:** Revisé que cada columna guardara un único dato atómico (sin valores mezclados) y definí la clave primaria compuesta `(EstudianteID, CursoID)` para poder identificar cada inscripción sin ambigüedades.

### 2. Segunda Forma Normal (2FN)
* **Problema:** Había **dependencias parciales**, porque `NombreEstudiante` dependía solo de `EstudianteID`, mientras que `NombreCurso`, `ProfesorID`, `NombreProfesor` y `Departamento` dependían únicamente de `CursoID`, y no de la clave compuesta completa `(EstudianteID, CursoID)`.
* **Acción tomada:** Saqué los datos que dependían solo de una parte de la llave hacia sus propias tablas:
  * **`Estudiante`** (`EstudianteID`, `NombreEstudiante`)
  * **`Cursos`** (`CursoID`, `NombreCurso`, `ProfesorID`)
  * **`Inscripciones`** (`CursoID`, `EstudianteID`) como tabla puente para resolver la relación muchos a muchos (N:M).

### 3. Tercera Forma Normal (3FN)
* **Problema:** Aparecían **dependencias transitivas**:
  * En `Cursos`, los datos del docente dependían de `ProfesorID` y no directamente de `CursoID`.
  * En `Profesor`, el departamento dependía del profesor y se repetía escrito una y otra vez en distintos docentes.
* **Acción tomada:** Separé esas entidades en tablas independientes y las conecté usando llaves foráneas (`FOREIGN KEY`):
  * **`Departamento`** (`DepartamentoID`, `NombreDepartamento`)
  * **`Profesor`** (`ProfesorID`, `NombreProfesor`, `DepartamentoID`)
  * Enlacé `Cursos` con `Profesor` a través de `ProfesorID`.

### 4. Cuarta Forma Normal (4FN)
* **Problema:** Evitar que quedaran relaciones independientes mezcladas o datos multivaluados enredados en una misma tabla (por ejemplo, cruzar las inscripciones de un estudiante con otras relaciones propias del profesor o del departamento).
* **Acción tomada:** Comprobé que ninguna tabla mezclara hechos independientes entre sí: la relación N:M entre estudiantes y cursos quedó aislada solo en `Inscripciones`, y cada tabla guarda únicamente la información que le corresponde.
