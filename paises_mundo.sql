CREATE DATABASE paises_mundo;

USE paises_mundo;

CREATE TABLE ciudades_paises (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pais VARCHAR(100),
    ciudad VARCHAR(100),
    poblacion INT,
    clientes INT
);

INSERT INTO ciudades_paises (pais, ciudad, poblacion, clientes) VALUES
('España', 'Madrid', 3300000, 15000),
('España', 'Barcelona', 1600000, 8000),
('España', 'Valencia', 800000, 4000),
('España', 'Sevilla', 690000, 3500),
('México', 'Ciudad de México', 9000000, 25000),
('México', 'Guadalajara', 1500000, 6000),
('México', 'Monterrey', 1400000, 5500),
('México', 'Puebla', 1500000, 5000),
('Brasil', 'São Paulo', 12300000, 30000),
('Brasil', 'Río de Janeiro', 6700000, 18000),
('Brasil', 'Brasilia', 3000000, 9000),
('Argentina', 'Buenos Aires', 3100000, 12000),
('Argentina', 'Córdoba', 1300000, 4500),
('Argentina', 'Rosario', 1200000, 4000),
('Chile', 'Santiago', 5500000, 15000),
('Chile', 'Valparaíso', 300000, 2000);