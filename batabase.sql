use moodbase ;

-- create playlist table
CREATE TABLE playlist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    psedu VARCHAR(100) NOT NULL,
    mood ENUM('study', 'gym', 'chill', 'road_trip', 'party'),
    status BOOLEAN DEFAULT TRUE,
    date_creation DATE DEFAULT (CURRENT_DATE)
);

-- creation de morceaux table
CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    artiste VARCHAR(100) NOT NULL,
    genre ENUM('Rap', 'Pop', 'Rai', 'Gnaoua', 'Chaabi', 'Electro', 'Lo-fi', 'R&B') NOT NULL,
    duree INT NOT NULL CHECK (duree > 0),
    annee_sortie DATE,
    date_ajout DATE DEFAULT (CURRENT_DATE),
    playlist_id INT NOT NULL,
    CONSTRAINT fk_morceau_playlist
        FOREIGN KEY (playlist_id)
        REFERENCES playlist(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
ALTER TABLE morceaux
ADD COLUMN ecoutes INT NOT NULL DEFAULT 0,
ADD CONSTRAINT chk_ecoutes_positif CHECK (ecoutes >= 0);
