CREATE DATABASE IF NOT EXISTS cook_iut CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cook_iut;

DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS ingredients;
DROP TABLE IF EXISTS recettes;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE recettes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    utilisateur_id INT NOT NULL,
    titre VARCHAR(150) NOT NULL,
    categorie ENUM('Entrée', 'Plat', 'Dessert') NOT NULL,
    temps INT NOT NULL,
    budget DECIMAL(10, 2) NOT NULL,
    portions_base INT NOT NULL,
    etapes TEXT NOT NULL,
    CONSTRAINT fk_recette_user FOREIGN KEY (utilisateur_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    recette_id INT NOT NULL,
    nom VARCHAR(120) NOT NULL,
    quantite DECIMAL(10, 2) NOT NULL,
    unite VARCHAR(30) NOT NULL,
    CONSTRAINT fk_ing_recette FOREIGN KEY (recette_id) REFERENCES recettes(id) ON DELETE CASCADE
);

INSERT INTO users (nom, email, password) VALUES
('Clara Etudiante', 'clara@iut.fr', '$2y$10$DhFEAvqpfj6b88JbEfr3OegNbt4W1j1RXutmARp61GPNC1Cok33NS'),
('Theo BDE', 'theo@iut.fr', '$2y$10$DhFEAvqpfj6b88JbEfr3OegNbt4W1j1RXutmARp61GPNC1Cok33NS');

INSERT INTO recettes (utilisateur_id, titre, categorie, temps, budget, portions_base, etapes) VALUES
(1, 'Pates au pesto express', 'Plat', 15, 3.50, 2, '1. Faire cuire les pates dans l eau bouillante salee.\n2. Egoutter et melanger avec le pesto et le parmesan.\n3. Servir chaud avec du poivre.'),
(2, 'Salade de pois chiches feta', 'Entrée', 10, 4.00, 2, '1. Rincer les pois chiches.\n2. Couper les tomates cerises et la feta en des.\n3. Assaisonner avec huile d olive et citron.'),
(1, 'Mug cake chocolat micro-ondes', 'Dessert', 5, 1.80, 1, '1. Faire fondre le chocolat avec le beurre 30s.\n2. Ajouter farine, sucre et oeuf et bien melanger.\n3. Cuire 1 minute au micro-ondes.');

INSERT INTO ingredients (recette_id, nom, quantite, unite) VALUES
(1, 'Pates penne', 200.00, 'g'),
(1, 'Pesto vert', 60.00, 'g'),
(1, 'Parmesan', 30.00, 'g'),
(2, 'Pois chiches', 250.00, 'g'),
(2, 'Feta', 100.00, 'g'),
(2, 'Tomates cerises', 150.00, 'g'),
(3, 'Chocolat noir', 40.00, 'g'),
(3, 'Farine', 30.00, 'g'),
(3, 'Oeuf', 1.00, 'piece');

