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
