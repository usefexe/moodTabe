use moodbase;
INSERT INTO playlist (nom, psedu, mood, status)
VALUES
('Focus Code', 'youssef_dev', 'study', TRUE),
('Beast Mode', 'karim_fit', 'gym', TRUE),
('Night Vibes', 'sara_beats', 'chill', FALSE),
('Autoroute Casa-Safi', 'amine_trip', 'road_trip', TRUE),
('Playlist Vide', 'youssef_dev', 'party', TRUE);

INSERT INTO morceaux (titre, artiste, genre, duree, annee_sortie, date_ajout, playlist_id)
VALUES
('Midnight Commit', 'Kaito Beats', 'Lo-fi', 145, '2024-03-15', '2026-07-10', 1),
('Syntax Error', 'Kaito Beats', 'Lo-fi', 162, '2024-03-15', '2026-07-12', 1),
('Coffee & Loops', 'Nora Wave', 'Lo-fi', 180, '2025-01-20', '2026-07-18', 1),
('Terminal Flow', 'Nora Wave', 'Lo-fi', 154, '2025-06-10', '2026-08-02', 1),
('Dark Mode', 'Zed K', 'Rap', 210, '2023-11-05', '2026-08-14', 2),
('No Mercy', 'Zed K', 'Rap', 195, '2024-05-12', '2026-08-19', 2),
('Iron Pulse', 'Vortex DJ', 'Electro', 240, '2025-02-28', '2026-08-25', 2),
('Heavy Reps', 'Vortex DJ', 'Electro', 225, '2025-07-01', '2026-09-03', 2),
('Cardio Rush', 'Rami X', 'Rap', 188, '2024-09-14', '2026-09-09', 2),
('Ocean Breeze', 'Lina Sol', 'Pop', 205, '2023-07-22', '2026-09-15', 3),
('Velvet Sky', 'Lina Sol', 'R&B', 218, '2024-04-18', '2026-09-21', 3),
('Slow Motion', 'Sami Soul', 'R&B', 232, '2025-03-30', '2026-10-01', 3),
('Moonlight Echo', 'Sami Soul', 'R&B', 198, '2025-08-11', '2026-10-07', 3),
('Sahara Wind', 'Tariq Gnawi', 'Gnaoua', 275, '2022-10-05', '2026-10-14', 4),
('Desert Caravan', 'Tariq Gnawi', 'Gnaoua', 290, '2023-12-19', '2026-10-20', 4),
('Oran Nights', 'Cheb Rayan', 'Rai', 245, '2024-06-08', '2026-10-28', 4),
('Route 66 Maghreb', 'Cheb Rayan', 'Rai', 230, '2025-04-25', '2026-11-02', 4),
('Horizon Bleu', 'Mina Star', 'Pop', 192, '2024-08-17', '2026-11-08', 4),
('Sunset Drive', 'Mina Star', 'Pop', 214, '2025-05-03', '2026-11-15', 4),
('Deep Focus', 'Kaito Beats', 'Lo-fi', 170, '2026-01-12', '2026-11-22', 1);






-- ==========================================
-- 1. INSERTION DANS UTILISATEURS
-- ==========================================
-- (Ila knti deja zedti admin_mood b id = 1, bda mn id = 2 wla dir TRUNCATE 9bel)
INSERT INTO utilisateurs (id, pseudo, email, pays, date_inscription) VALUES
(6, 'youssef_dev', 'youssef@moodbase.ma', 'Maroc', '2026-01-10'),
(2, 'salma_vibes', 'salma@moodbase.ma', 'Maroc', '2026-02-15'),
(3, 'karim_beats', 'karim@moodbase.fr', 'France', '2026-03-01'),
(4, 'nadia_chill', 'nadia@moodbase.ma', 'Maroc', '2026-04-20'),
(5, 'mehdi_silent', 'mehdi@moodbase.ca', 'Canada', '2026-05-05'); -- User bla playlist (pour tester LEFT JOIN)


-- ==========================================
-- 2. INSERTION DANS PLAYLIST
-- ==========================================
INSERT INTO playlist (id, nom, mood, status, date_creation, utilisateur_id) VALUES
(9, 'Late Night Coding', 'study', TRUE, '2026-06-01', 1),
(2, 'Casa Gym Beast', 'gym', TRUE, '2026-06-05', 1),
(3, 'Sunset Corniche', 'chill', TRUE, '2026-06-10', 2),
(4, 'Focus Mode Pro', 'study', TRUE, '2026-06-12', 2),
(5, 'Autoroute Casa-Marrakech', 'road_trip', TRUE, '2026-06-15', 3),
(6, 'Secret Rooftop', 'party', FALSE, '2026-06-18', 3), -- Playlist privée (status = FALSE)
(7, 'Sahara Gnaoua Vibes', 'chill', TRUE, '2026-06-20', 4),
(8, 'Empty Future Mix', 'party', TRUE, '2026-06-25', 1); -- Playlist khawya (0 morceaux)



-- ==========================================
-- 3. INSERTION DANS MORCEAUX
-- ==========================================
INSERT INTO morceaux (id, titre, artiste, genre, duree, annee_sortie, ecoutes) VALUES
(1, 'Diplomate', 'ElGrandeToto', 'Rap', 215, '2023-11-10', 45000),
(2, 'Koun Kan', 'Stormy', 'Rap', 198, '2024-02-14', 38000),
(3, 'Lila', 'Tagne', 'Rap', 205, '2023-07-20', 29000),
(4, 'Bledi', 'Maalem Hamid El Kasri', 'Gnaoua', 420, '2021-05-12', 18500), -- Morceau twil (7 min)
(5, 'Sidi Mansour', 'Cheb Khaled', 'Rai', 265, '2020-08-30', 52000),
(6, 'Nuit Blanche', 'Daft Punk', 'Electro', 310, '2022-03-18', 61000),
(7, 'Midnight Rain', 'Lofi Girl', 'Lo-fi', 145, '2024-01-05', 89000),
(8, 'Coffee & Code', 'Chillhop', 'Lo-fi', 132, '2023-09-12', 34000),
(9, 'Blinding Lights', 'The Weeknd', 'Pop', 200, '2020-03-20', 95000),
(10, 'Jina Lyoum', 'Zina Daoudia', 'Chaabi', 280, '2022-12-01', 27000),
(11, 'Starboy', 'The Weeknd', 'R&B', 230, '2021-04-11', 74000),
(12, 'Track Oublie', 'Artiste Inconnu', 'Electro', 190, '2024-06-01', 120); -- Morceau orphelin (f 7ta playlist)


-- ==========================================
-- 4. INSERTION DANS PLAYLIST_MORCEAUX (Relation N:N)
-- ==========================================
INSERT INTO playlist_morceaux (playlist_id, morceau_id, position, date_ajout) VALUES

(1, 7, 1, '2026-06-01'),
(1, 8, 2, '2026-06-01'),
(1, 6, 3, '2026-06-02'),
(1, 1, 4, '2026-06-03'),

(2, 1, 1, '2026-06-05'), 
(2, 2, 2, '2026-06-05'),
(2, 3, 3, '2026-06-06'),
(2, 9, 4, '2026-06-07'),

(3, 4, 1, '2026-06-10'),
(3, 11, 2, '2026-06-10'),
(3, 7, 3, '2026-06-11'), 

(4, 7, 1, '2026-06-12'),
(4, 8, 2, '2026-06-12'),
(4, 4, 3, '2026-06-13'),

(5, 1, 1, '2026-06-15'),
(5, 5, 2, '2026-06-15'),
(5, 9, 3, '2026-06-16'),
(5, 10, 4, '2026-06-16'),
(5, 11, 5, '2026-06-17'),

(6, 1, 1, '2026-06-18'),
(6, 6, 2, '2026-06-18'),
(6, 9, 3, '2026-06-19'), 

(7, 4, 1, '2026-06-20'),
(7, 5, 2, '2026-06-21');
SHOW TABLES;