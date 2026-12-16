-- DATA ENGINEERING ROADMAP
-- Module 01: SQL
-- Dataset: Banking System

-- ==================================
-- 1. CREACION DE TABLAS
-- ==================================

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    ciudad VARCHAR(50),
    edad INT
);

CREATE TABLE cuentas (
    id_cuenta SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES clientes(id_cliente),
    tipo_cuenta VARCHAR(30),
    saldo NUMERIC(12,2)
);

CREATE TABLE transacciones (
    id_transaccion SERIAL PRIMARY KEY,
    id_cuenta INT REFERENCES cuentas(id_cuenta),
    tipo VARCHAR(30),
    monto NUMERIC(12,2),
    fecha DATE
);

-- ==================================
-- 2. INSERCION DE DATOS
-- ==================================

INSERT INTO clientes (nombre, ciudad, edad)
VALUES
('Ana', 'Lima', 25),
('Carlos', 'Arequipa', 32),
('Maria', 'Lima', 28),
('Luis', 'Cusco', 40),
('Pedro', 'Lima', 22),
('Lucia', 'Trujillo', 30);

INSERT INTO cuentas (id_cliente, tipo_cuenta, saldo)
VALUES
(1, 'Ahorros', 3500),
(2, 'Corriente', 8200),
(3, 'Ahorros', 1500),
(4, 'Corriente', 12000),
(5, 'Ahorros', 800),
(1, 'Corriente', 4200);

INSERT INTO transacciones (id_cuenta, tipo, monto, fecha)
VALUES
(1, 'Deposito', 500, '2026-12-01'),
(1, 'Retiro', 200, '2026-12-02'),
(2, 'Deposito', 1200, '2026-12-03'),
(3, 'Retiro', 300, '2026-12-04'),
(4, 'Deposito', 5000, '2026-12-05'),
(5, 'Retiro', 100, '2026-12-06'),
(2, 'Retiro', 800, '2026-12-07'),
(6, 'Deposito', 2000, '2026-12-08'),
(4, 'Retiro', 1500, '2026-12-09'),
(1, 'Deposito', 900, '2026-12-10');