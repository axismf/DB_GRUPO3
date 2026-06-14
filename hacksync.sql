
CREATE TABLE Calificacion
(
  id_calificacion NUMERIC NOT NULL,
  puntaje         FLOAT   NOT NULL COMMENT 'CHECK: puntaje >= 0',
  observaciones   VARCHAR NOT NULL,
  id_criterio     NUMERIC NOT NULL,
  id_proyecto     NUMERIC NOT NULL,
  id_juez         NUMERIC NOT NULL,
  PRIMARY KEY (id_calificacion)
);

ALTER TABLE Calificacion
  ADD CONSTRAINT UQ_id_calificacion UNIQUE (id_calificacion);

ALTER TABLE Calificacion
  ADD CONSTRAINT UQ_id_criterio UNIQUE (id_criterio);

ALTER TABLE Calificacion
  ADD CONSTRAINT UQ_id_proyecto UNIQUE (id_proyecto);

ALTER TABLE Calificacion
  ADD CONSTRAINT UQ_id_juez UNIQUE (id_juez);

CREATE TABLE Criterio_Evaluacion
(
  id_criterio     NUMERIC NOT NULL,
  nombre_criterio VARCHAR NOT NULL,
  puntaje_maximo  NUMERIC NOT NULL,
  id_evento       NUMERIC NOT NULL,
  PRIMARY KEY (id_criterio)
);

ALTER TABLE Criterio_Evaluacion
  ADD CONSTRAINT UQ_id_criterio UNIQUE (id_criterio);

ALTER TABLE Criterio_Evaluacion
  ADD CONSTRAINT UQ_id_evento UNIQUE (id_evento);

CREATE TABLE Equipo
(
  id_equipo      NUMERIC  NOT NULL,
  nombre_equipo  VARCHAR  NOT NULL,
  fecha_registro DATETIME NOT NULL DEFAULT GETDATE(),
  id_evento      NUMERIC  NOT NULL,
  PRIMARY KEY (id_equipo)
);

ALTER TABLE Equipo
  ADD CONSTRAINT UQ_id_equipo UNIQUE (id_equipo);

ALTER TABLE Equipo
  ADD CONSTRAINT UQ_nombre_equipo UNIQUE (nombre_equipo);

ALTER TABLE Equipo
  ADD CONSTRAINT UQ_fecha_registro UNIQUE (fecha_registro);

ALTER TABLE Equipo
  ADD CONSTRAINT UQ_id_evento UNIQUE (id_evento);

CREATE TABLE Evento
(
  id_evento     NUMERIC NOT NULL,
  nombre_evento VARCHAR NOT NULL,
  descripcion   VARCHAR NOT NULL,
  fecha_inicio  DATE    NOT NULL,
  fecha_fin     DATE    NOT NULL,
  id_facultad   NUMERIC NOT NULL,
  PRIMARY KEY (id_evento)
);

ALTER TABLE Evento
  ADD CONSTRAINT UQ_id_evento UNIQUE (id_evento);

ALTER TABLE Evento
  ADD CONSTRAINT UQ_nombre_evento UNIQUE (nombre_evento);

ALTER TABLE Evento
  ADD CONSTRAINT UQ_fecha_inicio UNIQUE (fecha_inicio);

ALTER TABLE Evento
  ADD CONSTRAINT UQ_fecha_fin UNIQUE (fecha_fin);

ALTER TABLE Evento
  ADD CONSTRAINT UQ_id_facultad UNIQUE (id_facultad);

CREATE TABLE Facultad
(
  id_facultad     NUMERIC     NOT NULL,
  nombre_facultad varchar(50) NOT NULL,
  universidad     VARCHAR     NOT NULL,
  PRIMARY KEY (id_facultad)
);

ALTER TABLE Facultad
  ADD CONSTRAINT UQ_id_facultad UNIQUE (id_facultad);

CREATE TABLE Juez_Evento
(
  id_juez   NUMERIC NOT NULL,
  id_evento NUMERIC NOT NULL,
  PRIMARY KEY (id_juez, id_evento)
);

CREATE TABLE Miembro_equipo
(
  id_equipo   NUMERIC NOT NULL,
  id_usuario  NUMERIC NOT NULL,
  rol_interno VARCHAR NOT NULL,
  PRIMARY KEY (id_equipo, id_usuario)
);

ALTER TABLE Miembro_equipo
  ADD CONSTRAINT UQ_id_equipo UNIQUE (id_equipo);

ALTER TABLE Miembro_equipo
  ADD CONSTRAINT UQ_id_usuario UNIQUE (id_usuario);

CREATE TABLE Proyecto
(
  id_proyecto     NUMERIC NOT NULL,
  titulo          VARCHAR NOT NULL,
  descripcion     VARCHAR NOT NULL,
  url_repositorio VARCHAR NOT NULL,
  id_equipo       NUMERIC NOT NULL,
  PRIMARY KEY (id_proyecto)
);

ALTER TABLE Proyecto
  ADD CONSTRAINT UQ_id_proyecto UNIQUE (id_proyecto);

ALTER TABLE Proyecto
  ADD CONSTRAINT UQ_titulo UNIQUE (titulo);

ALTER TABLE Proyecto
  ADD CONSTRAINT UQ_url_repositorio UNIQUE (url_repositorio);

ALTER TABLE Proyecto
  ADD CONSTRAINT UQ_id_equipo UNIQUE (id_equipo);

CREATE TABLE Rol
(
  id_rol      NUMERIC     NOT NULL,
  nombre_rol  VARCHAR(70) NOT NULL,
  descripcion VARCHAR     NOT NULL,
  PRIMARY KEY (id_rol)
);

ALTER TABLE Rol
  ADD CONSTRAINT UQ_id_rol UNIQUE (id_rol);

CREATE TABLE Usuario
(
  id_usuario       NUMERIC NOT NULL,
  nombres          VARCHAR NOT NULL,
  apellidos        VARCHAR NOT NULL,
  contrasena       VARCHAR NOT NULL,
  id_rol           NUMERIC NOT NULL,
  id_juez_asignado NUMERIC NOT NULL,
  PRIMARY KEY (id_usuario)
);

ALTER TABLE Usuario
  ADD CONSTRAINT UQ_id_usuario UNIQUE (id_usuario);

ALTER TABLE Usuario
  ADD CONSTRAINT UQ_id_rol UNIQUE (id_rol);

ALTER TABLE Evento
  ADD CONSTRAINT FK_Facultad_TO_Evento
    FOREIGN KEY (id_facultad)
    REFERENCES Facultad (id_facultad);

ALTER TABLE Equipo
  ADD CONSTRAINT FK_Evento_TO_Equipo
    FOREIGN KEY (id_evento)
    REFERENCES Evento (id_evento);

ALTER TABLE Criterio_Evaluacion
  ADD CONSTRAINT FK_Evento_TO_Criterio_Evaluacion
    FOREIGN KEY (id_evento)
    REFERENCES Evento (id_evento);

ALTER TABLE Usuario
  ADD CONSTRAINT FK_Rol_TO_Usuario
    FOREIGN KEY (id_rol)
    REFERENCES Rol (id_rol);

ALTER TABLE Proyecto
  ADD CONSTRAINT FK_Equipo_TO_Proyecto
    FOREIGN KEY (id_equipo)
    REFERENCES Equipo (id_equipo);

ALTER TABLE Calificacion
  ADD CONSTRAINT FK_Criterio_Evaluacion_TO_Calificacion
    FOREIGN KEY (id_criterio)
    REFERENCES Criterio_Evaluacion (id_criterio);

ALTER TABLE Calificacion
  ADD CONSTRAINT FK_Proyecto_TO_Calificacion
    FOREIGN KEY (id_proyecto)
    REFERENCES Proyecto (id_proyecto);

ALTER TABLE Calificacion
  ADD CONSTRAINT FK_Usuario_TO_Calificacion
    FOREIGN KEY (id_juez)
    REFERENCES Usuario (id_usuario);

ALTER TABLE Miembro_equipo
  ADD CONSTRAINT FK_Usuario_TO_Miembro_equipo
    FOREIGN KEY (id_usuario)
    REFERENCES Usuario (id_usuario);

ALTER TABLE Miembro_equipo
  ADD CONSTRAINT FK_Equipo_TO_Miembro_equipo
    FOREIGN KEY (id_equipo)
    REFERENCES Equipo (id_equipo);

ALTER TABLE Juez_Evento
  ADD CONSTRAINT FK_Usuario_TO_Juez_Evento
    FOREIGN KEY (id_juez)
    REFERENCES Usuario (id_usuario);

ALTER TABLE Juez_Evento
  ADD CONSTRAINT FK_Evento_TO_Juez_Evento
    FOREIGN KEY (id_evento)
    REFERENCES Evento (id_evento);

ALTER TABLE Usuario
  ADD CONSTRAINT FK_Usuario_TO_Usuario
    FOREIGN KEY (id_juez_asignado)
    REFERENCES Usuario (id_usuario);
