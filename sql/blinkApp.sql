DROP DATABASE IF EXISTS blinkapp;
CREATE DATABASE blinkapp CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE blinkapp;

CREATE TABLE usuario (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    rol ENUM('cliente', 'admin') DEFAULT 'cliente',
    oauth_id VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE pista (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo ENUM('tenis', 'padel', 'futbol', 'baloncesto') NOT NULL,
    descripcion VARCHAR(300) NOT NULL,
    capacidad INT UNSIGNED NOT NULL DEFAULT 2,
    activo BOOLEAN NOT NULL DEFAULT FALSE,
    CHECK(capacidad >= 2)
);

CREATE TABLE disponibilidad (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    pista_id INT UNSIGNED NOT NULL,
    dia_semana TINYINT UNSIGNED NOT NULL,
    hora_apertura TIME NOT NULL,
    hora_cierre TIME NOT NULL,
    CONSTRAINT fk_disponibilidad_pista FOREIGN KEY(pista_id) REFERENCES pista(id)
);

CREATE TABLE reserva (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    pista_id INT UNSIGNED NOT NULL,
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_inicio TIME NOT NULL,
    estado ENUM('pendiente', 'confirmada', 'cancelada') DEFAULT 'pendiente'
    CONSTRAINT fk_reserva_usuario FOREIGN KEY(usuario_id) REFERENCES usuario(id),
    CONSTRAINT fk_reserva_pista FOREIGN KEY(pista_id) REFERENCES pista(id)
);