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


-- TABLA 'CURRENCIES'
CREATE TABLE currencies (
    id_currency SERIAL PRIMARY KEY,
    currency_name VARCHAR(50) NOT NULL UNIQUE,
    currency_symbol CHAR(3) NOT NULL UNIQUE,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL
);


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
