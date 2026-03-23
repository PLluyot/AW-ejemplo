-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS gestion_coches;
USE gestion_coches;

-- Tabla 1: Marcas (La tabla "padre")
CREATE TABLE marcas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    pais VARCHAR(50),
    fundacion YEAR
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla 2: Coches (La tabla "hija" con la relación)
CREATE TABLE coches (
    id INT AUTO_INCREMENT PRIMARY KEY,
    modelo VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2),
    anio INT,
    stock INT DEFAULT 0,
    marca_id INT,
    FOREIGN KEY (marca_id) REFERENCES marcas(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Inserción de registros de ejemplo
INSERT INTO marcas (nombre, pais, fundacion) VALUES 
('Toyota', 'Japón', 1937),
('BMW', 'Alemania', 1916),
('Tesla', 'EE.UU.', 2003),
('Audi', 'Alemania', 1909),
('Ford', 'EE.UU.', 1903),
('Mercedes-Benz', 'Alemania', 1926);

INSERT INTO coches (modelo, precio, anio, stock, marca_id) VALUES 
('Corolla', 22000.00, 2023, 10, 1),
('Yaris', 18500.00, 2022, 5, 1),
('Serie 3', 45000.00, 2021, 3, 2),
('X5', 68000.00, 2023, 2, 2),
('Model 3', 40000.00, 2024, 8, 3),
('Model Y', 48000.00, 2023, 4, 3),
('A3 Sportback', 34500.00, 2023, 12, 4),
('Q5', 52000.00, 2022, 2, 4),
('Mustang GT', 56000.00, 2023, 1, 5),
('F-150 Lightning', 65000.00, 2024, 3, 5),
('Clase A', 38000.00, 2023, 7, 6),
('EQC', 72000.00, 2023, 2, 6);
