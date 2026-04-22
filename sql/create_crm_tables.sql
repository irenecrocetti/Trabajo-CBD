CREATE DATABASE IF NOT EXISTS crm_libreria;
USE crm_libreria;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(9) UNIQUE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    email VARCHAR(100),
    ciudad VARCHAR(50),
    provincia VARCHAR(50),
    fecha_registro DATE
);

INSERT INTO clientes (dni, nombre, apellido1, apellido2, email, ciudad, provincia, fecha_registro) VALUES
('12345678A', 'Juan', 'Perez', 'Gomez', 'juan.perez@email.es', 'Sevilla', 'Sevilla', '2025-01-15'),
('87654321B', 'Maria', 'Garcia', 'Lopez', 'maria.garcia@email.es', 'Madrid', 'Madrid', '2024-11-20'),
('11223344C', 'Antonio', 'Ruiz', 'Martinez', 'antonio.ruiz@email.es', 'Barcelona', 'Barcelona', '2025-03-10'),
('55667788D', 'Laura', 'Fernandez', 'Sanchez', 'laura.fernandez@email.es', 'Sevilla', 'Sevilla', '2026-01-05');