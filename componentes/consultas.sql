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