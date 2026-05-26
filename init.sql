-- init.sql
-- Borrar tablas si existen
DROP TABLE IF EXISTS plan_rutina;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS maquinas;
DROP TABLE IF EXISTS entrenadores;
DROP TABLE IF EXISTS planes;
DROP TABLE IF EXISTS rutinas;

-- Crear tabla de usuarios
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    telefono TEXT,
    fecha_nac TEXT,
    sexo TEXT,
    peso REAL,
    altura INTEGER,
    rol TEXT DEFAULT 'cliente',
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla de máquinas
CREATE TABLE IF NOT EXISTS maquinas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    descripcion TEXT,
    grupo_muscular TEXT,
    imagen_url TEXT,
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla de entrenadores
CREATE TABLE IF NOT EXISTS entrenadores (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    especialidad TEXT,
    foto_url TEXT,
    biografia TEXT,
    horario TEXT,
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla de planes
CREATE TABLE IF NOT EXISTS planes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    descripcion TEXT,
    duracion_meses INTEGER,
    precio REAL,
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla de rutinas
CREATE TABLE IF NOT EXISTS rutinas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    descripcion TEXT,
    nivel TEXT,
    duracion_min INTEGER,
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabla intermedia plan_rutina
CREATE TABLE IF NOT EXISTS plan_rutina (
    plan_id INTEGER,
    rutina_id INTEGER,
    PRIMARY KEY (plan_id, rutina_id),
    FOREIGN KEY (plan_id) REFERENCES planes(id) ON DELETE CASCADE,
    FOREIGN KEY (rutina_id) REFERENCES rutinas(id) ON DELETE CASCADE
);

-- Tabla de solicitudes de pago
CREATE TABLE IF NOT EXISTS solicitudes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    plan_id INTEGER NOT NULL,
    telefono_pagador TEXT NOT NULL,
    referencia TEXT NOT NULL,
    estado TEXT DEFAULT 'pendiente',
    fecha_solicitud DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES planes(id) ON DELETE CASCADE
);

-- Insertar datos iniciales
INSERT INTO users (nombre, email, password_hash, telefono, fecha_nac, rol) VALUES
('Administrador', 'admin@marivigym.com', '$2y$10$8Wv6p.KovA0X7.Yl4Z.uO.uM8n1R7vB9u7o7H7vB9u7o7H7vB9u7o', '000000000', '1990-01-01', 'admin'),
('Socio de Prueba', 'socio@marivigym.com', '$2y$10$8Wv6p.KovA0X7.Yl4Z.uO.uM8n1R7vB9u7o7H7vB9u7o7H7vB9u7o', NULL, NULL, 'socio');

-- Máquinas (rutas sin barra inicial para que funcionen correctamente)
INSERT INTO maquinas (nombre, descripcion, grupo_muscular, imagen_url) VALUES
('Prensa de Piernas', 'Enfoque en cuádriceps y glúteos', 'Piernas', 'assets/images/prensa.jpg'),
('Polea Alta', 'Trabajo de espalda y dorsales', 'Espalda', 'assets/images/polea.jpg'),
('Press de Banca', 'Pecho y tríceps', 'Pecho', 'assets/images/press.jpg');

-- Planes (corregido: comas y punto y coma)
INSERT INTO planes (nombre, descripcion, duracion_meses, precio) VALUES
('Mensual Básico', 'Acceso libre a máquinas', 1, 25.00),
('Trimestral', 'Máquinas + Entrenador personal', 3, 60.00),
('Anual VIP', 'Acceso completo por 12 meses + entrenador personal', 12, 200.00);