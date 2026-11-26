CREATE DATABASE biblioteca;
GO

USE biblioteca;
GO

CREATE TABLE cliente (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nombre     VARCHAR(100) NOT NULL,
    telefono   CHAR(10),
    direccion  VARCHAR(100)
);

CREATE TABLE libros (
    id_libro  INT IDENTITY(1,1) PRIMARY KEY,
    nombre    VARCHAR(100) NOT NULL,
    autor     VARCHAR(100),
    categoria VARCHAR(100)
);

CREATE TABLE bibliotecario (
    id_bibliotecario INT IDENTITY(1,1) PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    telefono         CHAR(10),
    direccion        VARCHAR(100)
);

CREATE TABLE prestamos (
    id_prestamos     INT IDENTITY(1,1) PRIMARY KEY,
    id_libro         INT NOT NULL,
    id_cliente       INT NOT NULL,
    fecha_devolucion DATE NOT NULL,
    fecha_devuelto   DATE NULL,
    CONSTRAINT fk_prestamos_libro
        FOREIGN KEY (id_libro)   REFERENCES libros (id_libro),
    CONSTRAINT fk_prestamos_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

CREATE TABLE devoluciones (
    id_devolucion    INT IDENTITY(1,1) PRIMARY KEY,
    id_prestamos     INT NOT NULL,
    fecha_devolucion DATE NOT NULL,
    fecha_devuelto   DATE NOT NULL,
    sancion          DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_devoluciones_prestamo
        FOREIGN KEY (id_prestamos) REFERENCES prestamos (id_prestamos)
);

CREATE TABLE sanciones (
    id_sancion    INT IDENTITY(1,1) PRIMARY KEY,
    id_cliente    INT NOT NULL,
    id_devolucion INT NOT NULL,
    CONSTRAINT fk_sanciones_cliente
        FOREIGN KEY (id_cliente)    REFERENCES cliente (id_cliente),
    CONSTRAINT fk_sanciones_devolucion
        FOREIGN KEY (id_devolucion) REFERENCES devoluciones (id_devolucion)
);

CREATE TABLE reportes (
    id_reporte       INT IDENTITY(1,1) PRIMARY KEY,
    id_bibliotecario INT NOT NULL,
    id_prestamos     INT NULL,
    id_devoluciones  INT NULL,
    id_sanciones     INT NULL,
    CONSTRAINT fk_reportes_bibliotecario
        FOREIGN KEY (id_bibliotecario) REFERENCES bibliotecario (id_bibliotecario),
    CONSTRAINT fk_reportes_prestamo
        FOREIGN KEY (id_prestamos)     REFERENCES prestamos (id_prestamos),
    CONSTRAINT fk_reportes_devolucion
        FOREIGN KEY (id_devoluciones)  REFERENCES devoluciones (id_devolucion),
    CONSTRAINT fk_reportes_sancion
        FOREIGN KEY (id_sanciones)     REFERENCES sanciones (id_sancion)
);
GO
