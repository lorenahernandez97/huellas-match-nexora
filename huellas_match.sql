-- ==========================================================
-- SCRIPT DE BASE DE DATOS: HUELLAS MATCH
-- Empresa: NEXORA L2 S.A.S - SENA ADSO
-- ==========================================================

DROP DATABASE IF EXISTS huellas_match;
CREATE DATABASE huellas_match CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE huellas_match;

-- 1. Tabla Fundación Protectora
CREATE TABLE fundacion_protectora (
    id_fundacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nit VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    direccion VARCHAR(150) NOT NULL
);

-- 2. Tabla Animal (CU-001)
CREATE TABLE animal (
    id_animal INT AUTO_INCREMENT PRIMARY KEY,
    id_fundacion INT NOT NULL,
    nombre VARCHAR(60) NOT NULL,
    especie VARCHAR(40) NOT NULL,
    edad INT NOT NULL,
    tamano VARCHAR(30) NOT NULL,
    caracteristicas TEXT NOT NULL,
    estado_adopcion VARCHAR(30) NOT NULL DEFAULT 'Disponible',
    estado_ficha VARCHAR(20) NOT NULL DEFAULT 'Activa',
    CONSTRAINT fk_animal_fundacion FOREIGN KEY (id_fundacion)
        REFERENCES fundacion_protectora(id_fundacion)
);

-- 3. Tabla Adoptante (CU-002)
CREATE TABLE adoptante (
    id_adoptante INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    tipo_documento VARCHAR(20) NOT NULL,
    numero_documento VARCHAR(25) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    direccion VARCHAR(150) NOT NULL,
    estado_registro VARCHAR(20) NOT NULL DEFAULT 'Activo'
);

-- 4. Tabla Condiciones del Adoptante (CU-002 / CU-003)
CREATE TABLE condiciones_adoptante (
    id_condicion INT AUTO_INCREMENT PRIMARY KEY,
    id_adoptante INT NOT NULL UNIQUE,
    tipo_vivienda VARCHAR(60) NOT NULL,
    espacio_disponible VARCHAR(60) NOT NULL,
    tiempo_disponible VARCHAR(50) NOT NULL,
    experiencia_animales VARCHAR(80) NOT NULL,
    otras_condiciones TEXT,
    CONSTRAINT fk_condiciones_adoptante FOREIGN KEY (id_adoptante)
        REFERENCES adoptante(id_adoptante) ON DELETE CASCADE
);

-- 5. Tabla Compatibilidad (CU-003)
CREATE TABLE compatibilidad (
    id_compatibilidad INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL,
    id_adoptante INT NOT NULL,
    fecha_evaluacion DATE NOT NULL,
    nivel_compatibilidad VARCHAR(30) NOT NULL,
    resultado VARCHAR(100) NOT NULL,
    observaciones TEXT,
    CONSTRAINT fk_comp_animal FOREIGN KEY (id_animal)
        REFERENCES animal(id_animal),
    CONSTRAINT fk_comp_adoptante FOREIGN KEY (id_adoptante)
        REFERENCES adoptante(id_adoptante)
);

-- 6. Tabla Solicitud de Adopción (CU-004)
CREATE TABLE solicitud_adopcion (
    id_solicitud INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL,
    id_adoptante INT NOT NULL,
    fecha_solicitud DATE NOT NULL,
    estado_solicitud VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    observaciones TEXT,
    CONSTRAINT fk_sol_animal FOREIGN KEY (id_animal)
        REFERENCES animal(id_animal),
    CONSTRAINT fk_sol_adoptante FOREIGN KEY (id_adoptante)
        REFERENCES adoptante(id_adoptante)
);

-- 7. Tabla Adopción (CU-005)
CREATE TABLE adopcion (
    id_adopcion INT AUTO_INCREMENT PRIMARY KEY,
    id_solicitud INT NOT NULL UNIQUE,
    fecha_adopcion DATE NOT NULL,
    estado_adopcion VARCHAR(30) NOT NULL DEFAULT 'En Seguimiento',
    observaciones TEXT,
    CONSTRAINT fk_adopcion_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud_adopcion(id_solicitud)
);

-- 8. Tabla Seguimiento (CU-005)
CREATE TABLE seguimiento (
    id_seguimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_adopcion INT NOT NULL,
    fecha_seguimiento DATE NOT NULL,
    observaciones TEXT NOT NULL,
    estado_adaptacion VARCHAR(40) NOT NULL,
    recomendaciones TEXT,
    CONSTRAINT fk_seguimiento_adopcion FOREIGN KEY (id_adopcion)
        REFERENCES adopcion(id_adopcion) ON DELETE CASCADE
);

-- ==========================================================
-- DATOS DE PRUEBA INICIALES
-- ==========================================================
INSERT INTO fundacion_protectora (nombre, nit, telefono, correo_electronico, direccion)
VALUES ('Fundación Adopta un Peludo', '900123456-1', '3105550000', 'contacto@adoptaunpeludo.org', 'Bogotá D.C.');

INSERT INTO animal (id_fundacion, nombre, especie, edad, tamano, caracteristicas, estado_adopcion, estado_ficha)
VALUES 
(1, 'Max', 'Perro', 2, 'Mediano', 'Vacunado, esterilizado, sociable con niños y gatos, energía media', 'Disponible', 'Activa'),
(1, 'Luna', 'Gato', 1, 'Pequeño', 'Esterilizada, tranquila, ideal para apartamento', 'En proceso', 'Activa');

INSERT INTO adoptante (nombres, apellidos, tipo_documento, numero_documento, telefono, correo_electronico, direccion)
VALUES ('Camila', 'Rodríguez', 'CC', '1020304050', '3105551234', 'camila@email.com', 'Calle 10 # 5-20, Bogotá');

INSERT INTO condiciones_adoptante (id_adoptante, tipo_vivienda, espacio_disponible, tiempo_disponible, experiencia_animales, otras_condiciones)
VALUES (1, 'Apartamento con balcón protegido', 'Mediano (75 m2)', '4 horas diarias', 'Sí, tuvo perros anteriormente', 'Sin niños, convive con 1 gato');
