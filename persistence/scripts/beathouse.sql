/********************************************************************************************
 *         BASE DE DATOS - BEATHOUSE
 *  Descripción: Modelo de datos para usuarios, productos, carrito y pagos.
 *  Autor: Gora (con Sirius)
 *  Fecha: 2025
 ********************************************************************************************/

-- ==========================================================================================
--  1. CREACIÓN DE BASE DE DATOS
-- ==========================================================================================
CREATE DATABASE IF NOT EXISTS beathouse;
USE beathouse;

-- ==========================================================================================
--  2. TABLA: USERS
--     Información de los usuarios registrados en el sistema.
-- ==========================================================================================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE,
    password    VARCHAR(150) NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Usuario inicial
INSERT INTO users (name, email, password)
VALUES ('Administrador', 'admin@beathouse.com', '123456');


-- ==========================================================================================
--  3. TABLA: PRODUCTOS
--     Catálogo de productos musicales.
-- ==========================================================================================
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(120) NOT NULL,
    descripcion   TEXT,
    precio        DECIMAL(10,2) NOT NULL,
    stock         INT DEFAULT 0,
    imagen_url    VARCHAR(255),
    categoria     VARCHAR(50),
    creado_en     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Productos de muestra
INSERT INTO productos (nombre, descripcion, precio, stock, imagen_url, categoria) VALUES
('Guitarra Fender Stratocaster', 'Guitarra eléctrica profesional', 1500.00, 5, 'img/guitarra1.jpg', 'Guitarras'),
('Teclado Yamaha PSR-E373', 'Teclado de 61 teclas para estudio', 850.00, 4, 'img/teclado1.jpg', 'Teclados'),
('Micrófono Shure SM7B', 'Micrófono profesional para estudio', 1400.00, 8, 'img/microfono1.jpg', 'Audio');


-- ==========================================================================================
--  4. TABLA: CARRITO
--     Items temporales agregados por los usuarios.
-- ==========================================================================================
CREATE TABLE IF NOT EXISTS carrito (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad    INT DEFAULT 1,
    agregado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);


-- ==========================================================================================
--  5. TABLA: PAGOS
--     Registro histórico de pagos y compras realizadas.
-- ==========================================================================================
CREATE TABLE IF NOT EXISTS pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id   INT NOT NULL,
    total     DECIMAL(10,2) NOT NULL,
    metodo    VARCHAR(50) NOT NULL,      -- efectivo, billetera, depósito
    detalle   TEXT,
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

