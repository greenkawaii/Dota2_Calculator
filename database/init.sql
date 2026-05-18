-- Script d'initialisation de la base de données
CREATE TABLE IF NOT EXISTS heroes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    base_hp INTEGER,
    armor INTEGER
);

-- Ajoutez d'autres tables selon vos besoins
