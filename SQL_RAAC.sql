-- Script de Creación de Base de Datos RAAC
-- Proyecto: Red de Avistamientos de Aves de Chile (RAAC)
-- Autor: Diego Videla Silva

CREATE DATABASE RAAC;
GO

USE RAAC;
GO

-- 1. Tabla HABITAT
CREATE TABLE Habitat (
    ID_Habitat INT PRIMARY KEY,
    Nombre_Habitat VARCHAR(100) NOT NULL,
    Descripcion VARCHAR(255)
);

-- 2. Tabla ESPECIE
CREATE TABLE Especie (
    ID_Especie INT PRIMARY KEY,
    Nombre_Cientifico VARCHAR(100) NOT NULL UNIQUE,
    Nombre_Comun VARCHAR(100) NOT NULL,
    Categoria_Rareza VARCHAR(50)
);

-- 3. Tabla OBSERVADOR
CREATE TABLE Observador (
    ID_Observador INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellido_Paterno VARCHAR(100) NOT NULL,
    Apellido_Materno VARCHAR(100),
    Region_Residencia VARCHAR(100),
    Comuna_Residencia VARCHAR(100)
);

-- 4. Tabla LOCALIDAD
CREATE TABLE Localidad (
    ID_Localidad INT PRIMARY KEY,
    ID_Habitat INT NOT NULL,
    Nombre_Localidad VARCHAR(150) NOT NULL,
    Comuna VARCHAR(100) NOT NULL,
    Region VARCHAR(100) NOT NULL,
    Latitud DECIMAL(9,6),
    Longitud DECIMAL(9,6),
    FOREIGN KEY (ID_Habitat) REFERENCES Habitat (ID_Habitat)
);

-- 5. Tabla OBSERVACION
CREATE TABLE Observacion (
    ID_Observacion INT PRIMARY KEY,
    ID_Especie INT NOT NULL,
    ID_Observador INT NOT NULL,
    ID_Localidad INT NOT NULL,
    Fecha_Observacion DATETIME NOT NULL,
    Cantidad INT NOT NULL,
    Temperatura_C DECIMAL(4,1),
    Condicion_Climatica VARCHAR(50),
    Velocidad_Viento_KMH INT,
    Avistamiento_Nocturno BIT,
    FOREIGN KEY (ID_Especie) REFERENCES Especie (ID_Especie),
    FOREIGN KEY (ID_Observador) REFERENCES Observador (ID_Observador),
    FOREIGN KEY (ID_Localidad) REFERENCES Localidad (ID_Localidad)
);

-- 6. Tabla MEDIO
CREATE TABLE Medio (
    ID_Medio INT PRIMARY KEY,
    ID_Observacion INT NOT NULL,
    Tipo_Medio VARCHAR(20) NOT NULL,
    URL_Archivo VARCHAR(255) NOT NULL,
    Fecha_Subida DATETIME,
    FOREIGN KEY (ID_Observacion) REFERENCES Observacion (ID_Observacion)
);
GO