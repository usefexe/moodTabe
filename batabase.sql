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



-- Pour faire evoluer la base de donnees moodbase et la rendre plus proche d'une vraie application de streaming, nous avons modifie l'architecture de depart pour passer d'une relation simple (1:N) a une relation plusieurs-a-plusieurs (N:N).

-- Concretement, voici les changements effectues sur la base de donnees :

-- 1. Ajout de la table utilisateurs :
-- Au lieu de repeter le pseudo du createur directement dans chaque playlist, nous avons cree une table dediee aux utilisateurs (avec pseudo, email, pays et date d'inscription). La table playlist est maintenant reliee a cette table via une cle etrangere utilisateur_id.

-- 2. Suppression de playlist_id dans la table morceaux :
-- Avant, un morceau ne pouvait appartenir qu'a une seule playlist. Nous avons retire la colonne playlist_id de la table morceaux pour rendre le catalogue musical totalement independant.

-- 3. Creation de la table pivot playlist_morceaux :
-- Pour relier les playlists et les morceaux en mode N:N, nous avons ajoute cette table d'association. Elle contient les cles etrangeres playlist_id et morceau_id (qui forment ensemble la cle primaire), ainsi que la position du titre et sa date d'ajout dans la playlist.

-- Grace a cette nouvelle structure, un meme morceau peut desormais apparaitre dans plusieurs playlists differentes, et chaque utilisateur peut gerer plusieurs playlists sans duplication de donnees.


ALTER TABLE playlist DROP COLUMN psedu;


ALTER TABLE playlist
ADD COLUMN utilisateur_id INT NOT NULL,
ADD CONSTRAINT fk_playlist_user
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id)
    ON DELETE CASCADE ON UPDATE CASCADE;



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

-- add table playlist_morceaux and switch relation to n:n
ALTER TABLE morceaux DROP FOREIGN KEY fk_morceau_playlist;

ALTER TABLE morceaux DROP COLUMN playlist_id;

CREATE TABLE utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pseudo VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    pays VARCHAR(50) DEFAULT 'Maroc',
    date_inscription DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE playlist_morceaux (
    playlist_id INT NOT NULL,
    morceau_id INT NOT NULL,
    position INT DEFAULT 1,
    date_ajout DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (playlist_id, morceau_id),
    CONSTRAINT fk_pm_playlist 
        FOREIGN KEY (playlist_id) REFERENCES playlist(id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pm_morceau 
        FOREIGN KEY (morceau_id) REFERENCES morceaux(id) 
        ON DELETE CASCADE ON UPDATE CASCADE
);

