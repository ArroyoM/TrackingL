CREATE TABLE IF NOT EXISTS BODEGAS (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    NOMBRE VARCHAR(255) NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ESTADOS (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    NOMBRE VARCHAR(50) UNIQUE NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ENVIOS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    NUMERO_GUIA VARCHAR(50) UNIQUE NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_guia (NUMERO_GUIA) 
);

CREATE TABLE IF NOT EXISTS HISTORIAL_MOVIMIENTOS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ENVIO_ID INT NOT NULL,
    BODEGA_ID INT NOT NULL,
    ESTADO_ID INT NOT NULL,
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_envio FOREIGN KEY (ENVIO_ID) REFERENCES ENVIOS(id) ON DELETE CASCADE,
    CONSTRAINT fk_bodega FOREIGN KEY (BODEGA_ID) REFERENCES BODEGAS(id),
    CONSTRAINT fk_estado FOREIGN KEY (ESTADO_ID) REFERENCES ESTADOS(id)
);

INSERT INTO ESTADOS (nombre) VALUES 
('Recibido'), ('En Tránsito'), ('Retenido en Aduana'), ('Entregado');

INSERT INTO BODEGAS (nombre) VALUES 
('Bodega Central Mixco'),
('Hub Quetzaltenango'),
('Aduana Central'),
('Centro de Distribución Escuintla'),
('Terminal Aérea La Aurora'),
('Puerto Barrios Hub'),
('Bodega San José Pinula');

-- Crear un envío de prueba
INSERT INTO ENVIOS (numero_guia) VALUES 
('ALMO4745'),
('ALMO4748'),
('ALMO3455'),
('ALMO9024'),
('ALMO7478'),
('ALMO1123'),
('ALMO4446');

-- Insertar historial (Simulación de recorrido)
INSERT INTO HISTORIAL_MOVIMIENTOS (ENVIO_ID, BODEGA_ID, ESTADO_ID, createdAt) VALUES 
(1, 1, 1, '2026-05-01 08:00:00'), -- Llegó a Mixco
(1, 1, 2, '2026-05-01 10:30:00'), -- Salió de Mixco (En tránsito)
(1, 2, 1, '2026-05-01 14:00:00'), -- Llegó a Xela
-- Guía 2: Ruta Importación (Aduana -> Central)
(2, 3, 3, '2026-05-01 09:00:00'),
(2, 3, 2, '2026-05-01 13:00:00'),
(2, 1, 1, '2026-05-01 16:30:00'),

-- Guía 3: Ruta Sur (Mixco -> Escuintla)
(3, 1, 1, '2026-04-30 10:00:00'),
(3, 1, 2, '2026-04-30 11:30:00'),
(3, 4, 1, '2026-04-30 14:45:00'),

-- Guía 4: Ruta Aérea (La Aurora -> Xela)
(4, 5, 1, '2026-05-01 06:00:00'),
(4, 5, 2, '2026-05-01 08:00:00'),
(4, 2, 1, '2026-05-01 12:00:00'),

-- Guía 5: Ruta Oriente (Mixco -> Puerto Barrios)
(5, 1, 1, '2026-04-29 08:00:00'),
(5, 6, 1, '2026-04-30 15:20:00'),

-- Guía 6: Local (Mixco -> Pinula)
(6, 1, 1, '2026-05-01 07:30:00'),
(6, 7, 1, '2026-05-01 10:15:00'),
(6, 7, 4, '2026-05-01 11:00:00'),

-- Guía 7: Solo Salida (Mixco)
(7, 1, 1, '2026-05-01 14:00:00'),
(7, 1, 2, '2026-05-01 15:45:00');

