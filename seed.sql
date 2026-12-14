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

