# Alke Wallet - Sistema de Gestión de Billetera Digital

## Índice

- [Autor](#autor)
- [Descripción del Proyecto](#descripción-del-proyecto)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Uso del Sistema](#uso-del-sistema)
- [Modelo Entidad-Relación](#modelo-entidad-relación)
- [Estructura de la Base de Datos](#estructura-de-la-base-de-datos)
- [Vistas para consultas frecuentes y reportes ejecutivos](#vistas-para-consultas-frecuentes-y-reportes-ejecutivos)
  - [Top 5 Usuarios con Mayor Saldo](#top-5-usuarios-con-mayor-saldo)
  - [Top 10 Usuarios con Mayor Actividad](#top-10-usuarios-con-mayor-actividad)
- [Funcionalidades Implementadas](#funcionalidades-implementadas)
  - [Consultas Básicas con SELECT y WHERE](#1-consultas-básicas-con-select-y-where)
  - [Consultas con JOIN](#2-consultas-con-join)
  - [Consultas con GROUP BY y Funciones de Agregación](#3-consultas-con-group-by-y-funciones-de-agregación)
  - [Consultas con Filtros Dinámicos y Condicionales](#4-consultas-con-filtros-dinámicos-y-condicionales)
  - [Resúmenes Ejecutivos](#5-resúmenes-ejecutivos)

---

## Autor

**Desarrollado por**: Leandro Marchant A.  
**Tipo**: Proyecto Educativo  
**Módulo**: Bases de Datos con PostgreSQL  
**Programa**: Fullstack Python - Talento Digital
**Año**: 2026

---

## Descripción del Proyecto

**Alke Wallet** es un sistema de gestión de billetera digital desarrollado como proyecto educativo del programa **Fullstack Python - Talento Digital 2026**. Implementa una base de datos relacional completa en PostgreSQL para gestionar usuarios, cuentas en múltiples monedas y transacciones financieras.

### El Desafío

Desarrollar una base de datos que permita:

- Gestionar múltiples usuarios con autenticación segura
- Soportar cuentas en diferentes monedas (`CLP`, `USD`, `EUR`, `CNY`, `CAD`)
- Registrar transacciones entre cuentas de usuarios
- Implementar soft delete para mantener integridad histórica
- Generar reportes y consultas analíticas complejas
- Crear vistas optimizadas para consultas frecuentes

### Conceptos de SQL Aplicados

- Creación de base de datos y tablas con constraints
- Claves primarias y foráneas (relaciones entre tablas)
- Tipos de datos: `SERIAL`, `VARCHAR`, `NUMERIC`, `TIMESTAMP`
- Inserción masiva de registros (`INSERT INTO` con múltiples valores)
- Consultas con `SELECT`, `WHERE`, `ORDER BY`
- `INNER JOIN` y `LEFT JOIN` para relacionar tablas
- Funciones de agregación: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY` y `HAVING` para agrupaciones
- Operadores lógicos: `AND`, `OR`, `NOT`
- Filtros condicionales con `CASE WHEN`
- Funciones de ventana: `ROW_NUMBER() OVER`
- Creación de vistas (`CREATE VIEW`)
- Soft Delete con columna `deleted_at`

---

## Estructura del Proyecto

El proyecto está organizado de forma modular para facilitar el mantenimiento y documentación:

```
bd/
│
├── README.md                       # Documentación del proyecto (este archivo)
├── modelo-completo.sql             # Script SQL completo integrado
│
├── componentes/                    # Módulos SQL separados
│   ├── tablas.sql                      # Definición de estructura (CREATE TABLE)
│   ├── registros.sql                   # Datos iniciales (INSERT INTO)
│   ├── consultas.sql                   # Queries de análisis (SELECT)
│   └── vistas.sql                      # Vistas optimizadas (CREATE VIEW)
│
└── assets/                         # Recursos visuales y documentación gráfica
    ├── mer/                            # Modelos Entidad-Relación
    │   ├── mer_alke-wallet.png             # Diagrama MER resultante
    │   └── mer_plan_alke-wallet.png        # Diagrama MER planificado
    │
    ├── consultas/                      # Capturas de resultados de consultas
    │   ├── consulta-1.png                  # Usuarios activos
    │   ├── consulta-2.png                  # Monedas registradas
    │   ├── consulta-3.png                  # Usuarios con alto saldo
    │   ├── consulta-4.png                  # Cuentas con detalles
    │   ├── consulta-5.png                  # Detalles de transacciones
    │   ├── consulta-6.png                  # Cuentas por usuario
    │   ├── consulta-7.png                  # Saldo total por moneda
    │   ├── consulta-8.png                  # Transacciones enviadas
    │   ├── consulta-9.png                  # Promedio por moneda
    │   ├── consulta-10.png                 # Transacciones filtradas
    │   ├── consulta-11.png                 # Usuarios sin transacciones
    │   ├── consulta-12.png                 # Estado de auditoría
    │   ├── consulta-13.png                 # Dashboard general
    │   ├── consulta-14.png                 # Volúmenes por moneda
    │   └── consulta-15.png                 # Top 5 transacciones
    │
    └── vistas/                         # Capturas de resultados de vistas
        ├── vista-1.png                     # Top 5 usuarios mayor saldo
        └── vista-2.png                     # Top 10 usuarios actividad

```

---

## Uso del Sistema

### Requisitos

- **PostgreSQL**: 12 o superior
- **Cliente SQL**: pgAdmin, DBeaver, o línea de comandos psql
- **Sistema Operativo**: Windows, Linux o macOS

### Instalación

#### Ejecución Modular (recomendada)

```bash
# 1. Crear la base de datos y conectarse
psql -U postgres -f componentes/tablas.sql

# 2. Conectarse a la base de datos
\c alke_wallet

# 3. Insertar datos
\i componentes/registros.sql

# 4. Crear vistas
\i componentes/vistas.sql

# 5. Ejecutar consultas de prueba
\i componentes/consultas.sql
```

---

## Modelo Entidad-Relación

El sistema se basa en el siguiente modelo de datos:

### Diagrama MER planificado

![Modelo Entidad-Relación](./assets/mer/mer_plan_alke-wallet.png)

### Diagrama MER resultante luego de crear el modelo físico en PostgreSQL

![Modelo Entidad-Relación](./assets/mer/mer_alke-wallet.png)

### Relaciones Principales

- **Un usuario** puede tener **múltiples cuentas** (1:N)
- **Una cuenta** está asociada a **una moneda** (N:1)
- **Una transacción** involucra **dos cuentas**: emisor y receptor (N:1)
- Todas las tablas incluyen timestamps para auditoría

---

## Estructura de la Base de Datos

La base de datos de Alke Wallet se compone de las siguientes tablas:

### _Tabla: USERS_

| Campo        | Tipo         | Descripción                        |
| ------------ | ------------ | ---------------------------------- |
| `id_user`    | SERIAL       | Identificador único (PK)           |
| `user_name`  | VARCHAR(60)  | Nombre completo del usuario        |
| `email`      | VARCHAR(100) | Correo electrónico único           |
| `password`   | VARCHAR(255) | Hash de contraseña (bcrypt/argon2) |
| `created_at` | TIMESTAMP    | Fecha de creación                  |
| `updated_at` | TIMESTAMP    | Fecha de última actualización      |
| `deleted_at` | TIMESTAMP    | Fecha de eliminación (soft delete) |

**Constraints**:

- PRIMARY KEY en `id_user`
- UNIQUE en `email`

---

### _Tabla: CURRENCIES_

| Campo             | Tipo        | Descripción                    |
| ----------------- | ----------- | ------------------------------ |
| `id_currency`     | SERIAL      | Identificador único (PK)       |
| `currency_name`   | VARCHAR(50) | Nombre de la moneda            |
| `currency_symbol` | CHAR(3)     | Símbolo ISO (CLP, USD, EUR...) |
| `created_at`      | TIMESTAMP   | Fecha de creación              |
| `updated_at`      | TIMESTAMP   | Fecha de última actualización  |
| `deleted_at`      | TIMESTAMP   | Fecha de eliminación           |

**Constraints**:

- PRIMARY KEY en `id_currency`
- UNIQUE en `currency_name` y `currency_symbol`

---

### _Tabla: ACCOUNTS_

| Campo         | Tipo           | Descripción                   |
| ------------- | -------------- | ----------------------------- |
| `id_account`  | SERIAL         | Identificador único (PK)      |
| `user_id`     | INTEGER        | Referencia al usuario (FK)    |
| `currency_id` | INTEGER        | Referencia a la moneda (FK)   |
| `balance`     | NUMERIC(12, 2) | Saldo actual de la cuenta     |
| `created_at`  | TIMESTAMP      | Fecha de creación             |
| `updated_at`  | TIMESTAMP      | Fecha de última actualización |
| `deleted_at`  | TIMESTAMP      | Fecha de eliminación          |

**Constraints**:

- PRIMARY KEY en `id_account`
- FOREIGN KEY `user_id` → `users(id_user)`
- FOREIGN KEY `currency_id` → `currencies(id_currency)`

---

### _Tabla: TRANSACTIONS_

| Campo                 | Tipo           | Descripción                    |
| --------------------- | -------------- | ------------------------------ |
| `id_transaction`      | SERIAL         | Identificador único (PK)       |
| `sender_account_id`   | INTEGER        | Cuenta emisora (FK)            |
| `receiver_account_id` | INTEGER        | Cuenta receptora (FK)          |
| `amount`              | NUMERIC(12, 2) | Monto de la transacción        |
| `transaction_date`    | TIMESTAMP      | Fecha y hora de la transacción |
| `updated_at`          | TIMESTAMP      | Fecha de última actualización  |
| `deleted_at`          | TIMESTAMP      | Fecha de eliminación           |

**Constraints**:

- PRIMARY KEY en `id_transaction`
- FOREIGN KEY `sender_account_id` → `accounts(id_account)`
- FOREIGN KEY `receiver_account_id` → `accounts(id_account)`

---

## Vistas para consultas frecuentes y reportes ejecutivos.

### Top 5 Usuarios con Mayor Saldo

Vista precalculada de los usuarios con mayor patrimonio:

```sql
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
```

**Uso**:

```sql
SELECT * FROM vw_top5_usuarios_mayor_saldo;
```

**Resultado**:

![Modelo Entidad-Relación](./assets/vistas/vista-1.png)

---

### Top 10 Usuarios con Mayor Actividad

Vista de usuarios más activos transaccionalmente:

```sql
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
```

**Uso**:

```sql
SELECT * FROM vw_top_usuarios_actividad;
```

**Resultado**:

![Modelo Entidad-Relación](./assets/vistas/vista-2.png)

---

## Funcionalidades Implementadas

### 1. Consultas Básicas con SELECT y WHERE

`Usuarios Activos` --> Obtiene todos los usuarios que no han sido eliminados

```sql
SELECT
	id_user, user_name, email, created_at
from
	users
WHERE
	deleted_at IS NULL
ORDER BY
	user_name
;
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-1.png)

---

`Monedas Registradas` --> Lista todas las monedas disponibles en el sistema

```sql
SELECT
	id_currency, currency_name, currency_symbol
FROM
	currencies
WHERE
	deleted_at IS NULL
ORDER BY
	currency_name
;
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-2.png)

---

`Usuarios con Alto Saldo` --> Identifica usuarios con saldo superior a $5,000,000 CLP

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-3.png)

---

### 2. Consultas con JOIN

`Cuentas con Detalles de Usuario y Moneda` --> Relaciona cuentas con información completa

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-4.png)

---

`Detalles de Transacciones con Usuarios` --> Muestra emisor, receptor y detalles de cada transacción

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-5.png)

---

### 3. Consultas con GROUP BY y Funciones de Agregación

`Cuentas por Usuario` --> Cuenta el número de cuentas y saldo total por usuario

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-6.png)

---

`Saldo Total por Moneda` --> Calcula estadísticas de saldo por cada moneda

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-7.png)

---

`Total de Transacciones Enviadas por Usuario` --> Analiza actividad transaccional de cada usuario

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-8.png)

---

`Promedio de Transacciones por Moneda` --> Calcula estadísticas de transacciones agrupadas por moneda

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-9.png)

---

### 4. Consultas con Filtros Dinámicos y Condicionales

`Transacciones mayores a 500,000 CLP O menores a 10,000 USD` --> Filtra transacciones según condiciones de monto y moneda

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-10.png)

---

`Usuarios sin Transacciones` --> Identifica usuarios activos que no han realizado transacciones

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-11.png)

---

`Estado de Auditoría` --> Determina qué cuentas requieren auditoría por saldo alto

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-12.png)

---

### 5. Resúmenes Ejecutivos

`Dashboard General` --> Vista consolidada con métricas del sistema

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-13.png)

---

`Resumen de Volúmenes por Moneda` --> Analiza el volumen total de transacciones por cada moneda

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-14.png)

---

`Top 5 Transacciones Más Grandes` --> Ranking de las transacciones de mayor monto

```sql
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
```

**Resultado**:

![Modelo Entidad-Relación](./assets/consultas/consulta-15.png)

---

## Licencia

Este proyecto es de uso educativo y no tiene licencia comercial.
