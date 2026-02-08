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