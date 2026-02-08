-- =====================================================
-- CREACIÓN DE BASE DE DATOS
-- =====================================================

CREATE DATABASE alke_wallet;


-- =====================================================
-- CREACIÓN DE TABLAS
-- =====================================================

-- TABLA 'USERS'
CREATE TABLE users (
    id_user SERIAL PRIMARY KEY,
    user_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL, -- Se debe almacenar hash bcrypt, argon2, etc.
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL
);

select * from users u;



-- TABLA 'CURRENCIES'
CREATE TABLE currencies (
    id_currency SERIAL PRIMARY KEY,
    currency_name VARCHAR(50) NOT NULL UNIQUE,
    currency_symbol CHAR(3) NOT NULL UNIQUE,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL
);

select * from currencies c;



-- TABLA 'ACCOUNTS'
CREATE TABLE accounts (
    id_account SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    currency_id INTEGER NOT NULL,
    balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL,
    
	FOREIGN KEY (user_id) REFERENCES users (id_user),
    FOREIGN KEY (currency_id) REFERENCES currencies (id_currency)
);

select * from accounts a;



-- TABLA 'TRANSACTIONS'
CREATE TABLE transactions (
    id_transaction SERIAL PRIMARY KEY,
    sender_account_id INTEGER,
    receiver_account_id INTEGER,
    amount NUMERIC(12, 2) NOT NULL,
    
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL,
    
    FOREIGN KEY (sender_account_id) REFERENCES accounts (id_account),
    FOREIGN KEY (receiver_account_id) REFERENCES accounts (id_account)
);

select * from transactions t;



-- =====================================================
-- CREACIÓN DE REGISTROS
-- =====================================================

-- REGISTROS 'USERS'
INSERT INTO
	users (user_name, email, password)
VALUES
	('Frodo Bolsón', 'frodo.bolson@shire.me', '$2b$12$KIXw8F7hGp5vN2QxJ9R8xOeB4tY6mH8sP3vL9wK2nM4rT5sU1zX6a'),
	('Bilbo Bolsón', 'bilbo.bolson@shire.me', '$2b$12$zA6pQ0rS2tU4vW5xY7zA3uP8qR9hI0hI1jK2lM3nO4pQ5rS6tU7i'),
	('Gandalf El Gris', 'gandalf.grey@istari.org', '$2b$12$mN3pQ7rS9tU1vW2xY4zA0uC5dE6fG7hI8jK9lM0nO1pQ2rS3tU4v'),
	('Aragorn Elessar', 'aragorn.elessar@gondor.gov', '$2b$12$nO4pQ8rS0tU2vW3xY5zA1uD6eF7gH8hI9jK0lM1nO2pQ3rS4tU5w'),
	('Legolas Hojaverde', 'legolas@bosqueverde.elf', '$2b$12$oP5pQ9rS1tU3vW4xY6zA2uE7fG8hH9hI0jK1lM2nO3pQ4rS5tU6x'),
	('Gimli Hijo de Glóin', 'gimli.gloin@montanalarga.dwarf', '$2b$12$pQ6pQ0rS2tU4vW5xY7zA3uF8gH9hI0hI1jK2lM3nO4pQ5rS6tU7y'),
	('Samwise Gamyi', 'sam.gamyi@shire.me', '$2b$12$qR7pQ1rS3tU5vW6xY8zA4uG9hI0hI1hI2jK3lM4nO5pQ6rS7tU8z'),
	('Boromir de Gondor', 'boromir@gondor.gov', '$2b$12$rS8pQ2rS4tU6vW7xY9zA5uH0iJ1hI2hI3jK4lM5nO6pQ7rS8tU9a'),
	('Meriadoc Brandigamo', 'merry.brandy@shire.me', '$2b$12$sT9pQ3rS5tU7vW8xY0zA6uI1jK2hI3hI4jK5lM6nO7pQ8rS9tU0b'),
	('Peregrin Tuk', 'pippin.tuk@shire.me', '$2b$12$tU0pQ4rS6tU8vW9xY1zA7uJ2kL3hI4hI5jK6lM7nO8pQ9rS0tU1c'),
	('Galadriel de Lothlórien', 'galadriel@lothlorien.elf', '$2b$12$uV1pQ5rS7tU9vW0xY2zA8uK3lM4hI5hI6jK7lM8nO9pQ0rS1tU2d'),
	('Elrond de Rivendel', 'elrond@rivendel.elf', '$2b$12$vW2pQ6rS8tU0vW1xY3zA9uL4mN5hI6hI7jK8lM9nO0pQ1rS2tU3e'),
	('Éowyn de Rohan', 'eowyn@rohan.horse', '$2b$12$wX3pQ7rS9tU1vW2xY4zA0uM5nO6hI7hI8jK9lM0nO1pQ2rS3tU4f'),
	('Faramir de Gondor', 'faramir@gondor.gov', '$2b$12$xY4pQ8rS0tU2vW3xY5zA1uN6oP7hI8hI9jK0lM1nO2pQ3rS4tU5g'),
	('Arwen Undómiel', 'arwen.evenstar@rivendel.elf', '$2b$12$yZ5pQ9rS1tU3vW4xY6zA2uO7pQ8hI9hI0jK1lM2nO3pQ4rS5tU6h')
;

select * from users u;



-- REGISTROS 'CURRENCIES'
INSERT INTO
	currencies (currency_name, currency_symbol)
VALUES
	('Peso Chileno', 'CLP'),
	('Dólar Estadounidense', 'USD'),
	('Euro', 'EUR'),
	('Yuan Chino', 'CNY'),
	('Dólar Canadiense', 'CAD')
;

select * from currencies c;



-- REGISTROS 'ACCOUNTS'
INSERT INTO 
	accounts (user_id, currency_id, balance)
VALUES
	-- Frodo (CLP y USD)
	(1, 1, 3500000.00), 
	(1, 2, 15000.00),  

	-- Bilbo (CLP)
	(2, 1, 2800000.00),

	-- Gandalf (CLP y USD)
	(3, 1, 4200000.00),
	(3, 2, 25000.00),

	-- Aragorn (CLP y USD)
	(4, 1, 5100000.00),
	(4, 2, 18500.00),

	-- Legolas (CLP y USD)
	(5, 1, 3800000.00),
	(5, 2, 12000.00),
	
	-- Gimli (CLP)
	(6, 1, 4500000.00),
	
	-- Samwise (CLP)
	(7, 1, 2200000.00),
	
	-- Boromir (CNY)
	(8, 4, 145000.00),
	
	-- Meriadoc (CLP)
	(9, 1, 1900000.00),
	
	-- Peregrin (EUR)
	(10, 3, 8500.00),
	
	-- Galadriel (CLP y USD)
	(11, 1, 8800000.00),
	(11, 2, 32000.00),
	
	-- Elrond (CLP y EUR)
	(12, 1, 6500000.00),
	(12, 3, 15000.00),
	
	-- Éowyn (CNY)
	(13, 4, 125000.00),
	
	-- Faramir (USD)
	(14, 2, 11500.00),
	
	-- Arwen (CLP y CAD)
	(15, 1, 7000000.00),
	(15, 5, 9500.00)
;

select * from accounts a;



-- REGISTROS 'TRANSACTIONS'
INSERT INTO 
	transactions (sender_account_id, receiver_account_id, amount)
VALUES
	-- Transacciones de la Comunidad del Anillo (CLP)
	(1, 7, 500000.00),
	(7, 1, 250000.00),
	(3, 5, 750000.00),
	(5, 3, 300000.00),
	(2, 4, 600000.00),
	(15, 9, 450000.00),
	(9, 15, 200000.00),
	(4, 11, 850000.00),
	(11, 4, 500000.00),
	(6, 2, 400000.00),

	-- Transacciones entre comerciantes (USD)
	(2, 6, 5000.00),
	(4, 8, 8500.00),
	(6, 10, 3200.00),
	(8, 22, 4500.00),
	(12, 2, 6000.00),
	(12, 22, 7500.00),
	(22, 2, 2000.00),
	(22, 6, 3500.00),
	(2, 12, 5500.00),
	(10, 22, 4200.00),
	
	-- Transaccionesde la Comarca (CLP)
	(1, 9, 350000.00),
	(9, 1, 180000.00),
	(2, 1, 280000.00),
	(1, 2, 150000.00),
	(7, 9, 220000.00),
	(9, 7, 95000.00),
	(1, 7, 410000.00),
	(7, 1, 175000.00),
	
	-- Transacciones entre elfos (Monedas variadas)
	(14, 16, 3500.00),
	(16, 14, 1200.00),
	(11, 12, 8000.00),
	(12, 11, 5500.00),
	(15, 16, 2800.00),
	(20, 16, 1500.00),
	(12, 16, 4200.00),
	(14, 20, 2900.00),
	
	-- Transacciones con Boromir y Éowyn (CNY)
	(8, 18, 35000.00),
	(18, 8, 18000.00),
	(18, 22, 25000.00),
	(8, 13, 42000.00),
	(18, 8, 22000.00),
	(8, 18, 31000.00),
	
	-- Transacciones internacionales variadas (Monedas diversas)
	(21, 15, 4500.00),
	(15, 14, 2800.00),
	(5, 10, 5000.00),
	(11, 8, 12000.00),
	(12, 18, 8500.00),
	(3, 8, 10000.00),
	(4, 18, 7500.00),
	(2, 20, 5200.00),
	
	-- Pagos entre líderes (CLP y USD)
	(11, 12, 2000000.00),
	(12, 11, 1500000.00),
	(4, 3, 1200000.00),
	(3, 4, 950000.00),
	(4, 6, 6500.00),
	(11, 6, 8000.00),
	(5, 1, 2500000.00),
	(15, 7, 1800000.00),
	(6, 4, 3200000.00),
	(2, 11, 15000.00)
;

select * from transactions t;



-- =====================================================
-- CONSULTAS CON SELECT Y WHERE
-- =====================================================

-- Obtener todos los usuarios activos
SELECT 
	id_user, user_name, email, created_at 
from
	users 
WHERE 
	deleted_at IS NULL 
ORDER BY 
	user_name
;


-- Obtener todas las monedas registradas
SELECT
	id_currency, currency_name, currency_symbol 
FROM 
	currencies 
WHERE 
	deleted_at IS NULL 
ORDER BY 
	currency_name
;


-- Obtener usuarios con saldo superior a 5 millones CLP
SELECT 
	u.id_user, u.user_name, a.balance, c.currency_symbol
FROM 
	users u
INNER JOIN 
	accounts a ON u.id_user = a.user_id
INNER JOIN 
	currencies c ON a.currency_id = c.id_currency
WHERE
	a.balance > 5000000 AND c.currency_symbol = 'CLP'
ORDER BY 
	a.balance DESC
;


-- Obtener transacciones recientes (últimos 7 días)
SELECT 
	id_transaction, sender_account_id, receiver_account_id, amount, transaction_date
FROM 
	transactions
WHERE 
	transaction_date >= NOW() - INTERVAL '7 days'
ORDER BY 
	transaction_date DESC
;



-- =====================================================
-- CONSULTAS CON JOIN
-- =====================================================

-- Listar cuentas con información del usuario y moneda
SELECT 
    a.id_account,
    u.user_name,
    c.currency_name,
    c.currency_symbol,
    a.balance,
    a.created_at
FROM 
	accounts a
INNER JOIN 
	users u ON a.user_id = u.id_user
INNER JOIN 
	currencies c ON a.currency_id = c.id_currency
WHERE 
	a.deleted_at IS NULL
ORDER BY 
	u.user_name, c.currency_symbol
;


-- Obtener detalles de transacciones con usuarios
SELECT 
    t.id_transaction,
    u1.user_name AS sender,
    u2.user_name AS receiver,
    t.amount,
    c.currency_symbol,
    t.transaction_date
FROM 
	transactions t
INNER JOIN 
	accounts a1 ON t.sender_account_id = a1.id_account
INNER JOIN 
	accounts a2 ON t.receiver_account_id = a2.id_account
INNER JOIN 
	users u1 ON a1.user_id = u1.id_user
INNER JOIN 
	users u2 ON a2.user_id = u2.id_user
INNER JOIN 
	currencies c ON a1.currency_id = c.id_currency
WHERE 
	t.deleted_at IS NULL
ORDER BY 
	t.transaction_date DESC
;



-- =====================================================
-- CONSULTAS CON GROUP BY Y FUNCIONES DE AGREGACIÓN
-- =====================================================

-- Cantidad de cuentas por usuario
SELECT 
    u.id_user,
    u.user_name,
    COUNT(a.id_account) AS total_cuentas,
    SUM(a.balance) AS saldo_total
FROM
	users u
INNER JOIN 
	accounts a ON u.id_user = a.user_id 
		AND a.deleted_at IS NULL
WHERE 
	u.deleted_at IS NULL
GROUP BY 
	u.id_user, u.user_name
ORDER BY 
	total_cuentas DESC, u.user_name
;


-- Saldo total por moneda
SELECT 
    c.currency_symbol,
    c.currency_name,
    COUNT(a.id_account) AS total_cuentas,
    SUM(a.balance) AS saldo_total,
    ROUND(AVG(a.balance), 2) AS saldo_promedio
FROM 
	currencies c
LEFT JOIN 
	accounts a ON c.id_currency = a.currency_id
		AND a.deleted_at IS NULL
WHERE
	c.deleted_at IS NULL
GROUP BY 
	c.id_currency, c.currency_name, c.currency_symbol
ORDER BY 
	saldo_total DESC
;


-- Total de transacciones enviadas por usuario
SELECT 
    u.id_user,
    u.user_name,
    COUNT(t.id_transaction) AS total_transacciones_enviadas,
    SUM(t.amount) AS monto_total_enviado
FROM 
	users u
INNER JOIN 
	accounts a ON u.id_user = a.user_id 
		AND a.deleted_at IS NULL
INNER JOIN 
	transactions t ON a.id_account = t.sender_account_id 
		AND t.deleted_at IS NULL
WHERE
	u.deleted_at IS NULL
GROUP BY 
	u.id_user, u.user_name
ORDER BY 
	total_transacciones_enviadas DESC
;


-- Promedio de transacciones por moneda
SELECT 
    c.currency_symbol,
    c.currency_name,
    COUNT(t.id_transaction) AS total_transacciones,
    ROUND(AVG(t.amount), 2) AS monto_promedio,
    MIN(t.amount) AS monto_minimo,
    MAX(t.amount) AS monto_maximo
FROM 
	currencies c
LEFT JOIN 
	accounts a ON c.id_currency = a.currency_id 
		AND a.deleted_at IS NULL
LEFT JOIN 
	transactions t ON a.id_account = t.sender_account_id 
		AND t.deleted_at IS NULL
WHERE 
	c.deleted_at IS NULL
GROUP BY 
	c.id_currency, c.currency_name, c.currency_symbol
HAVING 
	COUNT(t.id_transaction) > 0
ORDER BY 
	total_transacciones DESC
;



-- ===========================================================
-- CONSULTAS CON FILTROS DINÁMICOS, OP LÓGICOS Y CONDICIONALES
-- ===========================================================

-- Transacciones mayores a 500,000 CLP O menores a 10,000 USD
SELECT 
    u1.user_name AS sender,
    u2.user_name AS receiver,
    t.amount,
    c.currency_symbol,
    t.transaction_date
FROM 
	transactions t
INNER JOIN
	accounts a1 ON t.sender_account_id = a1.id_account
INNER JOIN
	accounts a2 ON t.receiver_account_id = a2.id_account
INNER JOIN
	users u1 ON a1.user_id = u1.id_user
INNER JOIN 
	users u2 ON a2.user_id = u2.id_user
INNER JOIN 
	currencies c ON a1.currency_id = c.id_currency
WHERE 
	t.deleted_at IS NULL 
		AND ((c.currency_symbol = 'CLP' AND t.amount > 500000) 
		OR (c.currency_symbol = 'USD' AND t.amount < 10000)
		)
ORDER BY t.transaction_date DESC
;


-- Usuarios activos que NO han realizado transacciones
SELECT 
    u.id_user,
    u.user_name,
    u.email,
    COUNT(a.id_account) AS total_cuentas,
    SUM(a.balance) AS saldo_total
FROM 
	users u
LEFT JOIN 
	accounts a ON u.id_user = a.user_id 
		AND a.deleted_at IS NULL
WHERE 
	u.deleted_at IS NULL 
		AND u.id_user NOT IN (
            SELECT DISTINCT a.user_id 
            FROM accounts a
            INNER JOIN transactions t ON a.id_account = t.sender_account_id AND t.deleted_at IS NULL
            )
GROUP BY 
	u.id_user, u.user_name, u.email
ORDER BY
	u.user_name
;


-- Cuentas con saldo entre 1M y 5M CLP (moneda con mayor volumen)
SELECT 
    u.user_name,
    c.currency_symbol,
    a.balance,
    CASE 
        WHEN a.balance >= 4000000 THEN 'Alto'
        WHEN a.balance >= 3000000 THEN 'Medio'
        ELSE 'Bajo'
    END AS categoria_saldo
FROM 
	accounts a
INNER JOIN 
	users u ON a.user_id = u.id_user
INNER JOIN 
	currencies c ON a.currency_id = c.id_currency
WHERE 
	a.deleted_at IS NULL 
		AND c.currency_symbol = 'CLP'
        AND a.balance BETWEEN 1000000 AND 5000000
ORDER BY a.balance desc
;


-- Cuentas con balance que requieren auditoría (muy altos)
SELECT 
    a.id_account,
    u.user_name,
    c.currency_symbol,
    a.balance,
    CASE 
        WHEN a.balance > (SELECT AVG(balance) * 2 
        FROM accounts WHERE deleted_at IS NULL) 
        THEN 'REQUIERE AUDITORÍA'
        ELSE 'Normal'
    END AS estado_auditoria
FROM 
	accounts a
INNER JOIN 
	users u ON a.user_id = u.id_user
INNER JOIN 
	currencies c ON a.currency_id = c.id_currency
WHERE 
	a.deleted_at IS NULL
  		AND a.balance > (SELECT AVG(balance) * 2 FROM accounts WHERE deleted_at IS NULL)
ORDER BY 
	a.balance desc
;



-- =====================================================
-- RESÚMENES EJECUTIVOS
-- =====================================================

-- Dashboard general
SELECT 
    'Total de Usuarios' AS descripcion,
    COUNT(DISTINCT u.id_user) AS valor
FROM 
	users u
WHERE 
	u.deleted_at IS NULL
UNION ALL
	SELECT 
		'Total de Cuentas', COUNT(DISTINCT a.id_account)
	FROM 
		accounts a
	WHERE 
		a.deleted_at IS NULL
UNION ALL
	SELECT 
		'Total de Transacciones', COUNT(DISTINCT t.id_transaction)
	FROM 
		transactions t
	WHERE 
		t.deleted_at IS NULL
UNION ALL
	SELECT 
		'Monedas Activas', COUNT(DISTINCT c.id_currency)
	FROM 
		currencies c
	WHERE 
		c.deleted_at IS null
;


-- Resumen de volúmenes por moneda
SELECT 
    c.currency_symbol,
    COUNT(a.id_account) AS cuentas,
    SUM(a.balance) AS saldo_total,
    COUNT(t.id_transaction) AS transacciones,
    ROUND(AVG(t.amount), 2) AS transaccion_promedio
FROM 
	currencies c
LEFT JOIN 
	accounts a ON c.id_currency = a.currency_id 
		AND a.deleted_at IS NULL
LEFT JOIN 
	transactions t ON a.id_account = t.sender_account_id 
		AND t.deleted_at IS NULL
WHERE 
	c.deleted_at IS NULL
GROUP BY 
	c.id_currency, c.currency_symbol
ORDER BY 
	saldo_total DESC NULLS last
;


-- Top 5 transacciones más grandes
SELECT 
    ROW_NUMBER() OVER (ORDER BY t.amount DESC) AS ranking,
    u1.user_name AS remitente,
    u2.user_name AS destinatario,
    t.amount,
    c.currency_symbol,
    t.transaction_date
FROM 
	transactions t
INNER JOIN 
	accounts a1 ON t.sender_account_id = a1.id_account
INNER JOIN 
	accounts a2 ON t.receiver_account_id = a2.id_account
INNER JOIN 
	users u1 ON a1.user_id = u1.id_user
INNER JOIN 
	users u2 ON a2.user_id = u2.id_user
INNER JOIN 
	currencies c ON a1.currency_id = c.id_currency
WHERE 
	t.deleted_at IS NULL
LIMIT 5
;



-- =====================================================
-- VISTAS DE USUARIOS
-- =====================================================

-- Top 5 usuarios con mayor saldo
CREATE OR REPLACE VIEW 
	vw_top5_usuarios_mayor_saldo AS
SELECT 
    ROW_NUMBER() OVER (ORDER BY SUM(a.balance) DESC) 
        AS ranking, u.id_user, u.user_name, u.email,
    COUNT(a.id_account) AS total_cuentas,
    SUM(a.balance) AS saldo_total,
    STRING_AGG(DISTINCT c.currency_symbol, ', ' ORDER BY c.currency_symbol) AS monedas_disponibles,
    MAX(a.updated_at) AS ultima_actualizacion
FROM 
	users u
INNER JOIN 
	accounts a ON u.id_user = a.user_id 
		AND a.deleted_at IS NULL
INNER JOIN 
	currencies c ON a.currency_id = c.id_currency
WHERE 
	u.deleted_at IS NULL
GROUP BY 
	u.id_user, u.user_name, u.email
ORDER BY 
	saldo_total DESC
LIMIT 5
;

-- Consultar la vista
SELECT * FROM vw_top5_usuarios_mayor_saldo;



-- Top 10 usuarios con actividad transaccional
CREATE OR REPLACE VIEW 
	vw_top_usuarios_actividad AS
SELECT 
    ROW_NUMBER() OVER (ORDER BY COUNT(t.id_transaction) DESC) 
        AS ranking, u.id_user, u.user_name,
    COUNT(a.id_account) AS total_cuentas,
    COUNT(DISTINCT t.id_transaction) AS total_transacciones,
    SUM(a.balance) AS saldo_total,
    ROUND(AVG(t.amount), 2) AS monto_promedio_transacciones
FROM 
	users u
INNER JOIN 
	accounts a ON u.id_user = a.user_id 
		AND a.deleted_at IS NULL
LEFT JOIN 
	transactions t ON a.id_account = t.sender_account_id 
		AND t.deleted_at IS NULL
WHERE 
	u.deleted_at IS NULL
GROUP BY 
	u.id_user, u.user_name
HAVING 
	COUNT(DISTINCT t.id_transaction) > 0
ORDER BY 
	total_transacciones DESC
LIMIT 10
;

-- Consultar la vista de actividad
SELECT * FROM vw_top_usuarios_actividad;
