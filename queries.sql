
-- ===============================niveau 1===========================
-- veux voir tout le catalogue.
SELECT * FROM morceaux;

-- je veux voir le titre et l'artiste de chaque morceau.
SELECT titre,artiste FROM morceaux;

-- je veux voir les playlists avec leur mood
SELECT mood,nom FROM playlist;

-- je veux voir les genres, sans doublon
SELECT DISTINCT genre FROM morceaux 


-- ===============================niveau 2===========================
-- je veux voir les morceaux de Rap
SELECT * FROM morceaux WHERE genre='Rap'

-- je veux voir les morceaux d'un artiste précis
delimiter $$
CREATE Procedure chercher_mortceaux_pararticte(in p_articte VARCHAR(100) )
begin 
SELECT *  FROM morceaux  WHERE artiste=p_articte;
end $$
delimiter ;
CALL  chercher_mortceaux_pararticte('Lina Sol' );

-- je veux voir les morceaux de pl<us de 4 minutes.
SELECT * FROM morceaux WHERE duree>4*60;
 -- je veux voir les morceaux sortis entre 2020 et 2024.

SELECT * from morceaux WHERE annee_sortie BETWEEN '2020/1/1' and '2024/12/30';

 -- je cherche les titres qui contiennent « nuit ».
 SELECT titre FROM morceaux WHERE titre like '%night%';
  -- je veux voir le Raï, le Gnaoua et le Chaâbi en une seule requête
  SELECT * FROM morceaux WHERE genre in('Gnaoua','Rai','Pop')

  -- , je veux voir les playlists privées au mood study.
  SELECT * FROM playlist WHERE mood='chill' and status=0
-- je veux voir les morceaux du plus récent au plus ancien.

SELECT * FROM morceaux ORDER BY annee_sortie DESC;

-- je veux voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY ecoutes desc LIMIT 5;

-- je veux voir les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER BY duree asc LIMIT 3;

-- je veux voir les morceaux triés par genre, puis par titre.
SELECT * FROM morceaux ORDER BY genre asc,titre desc;

 -- je veux voir les 10 derniers morceaux ajoutés.
 SELECT * FROM morceaux ORDER BY date_ajout desc LIMIT 10;


 -- =================================**Niveau 4 — Calculer*=========================
  -- je veux connaître le nombre total de morceaux.
  SELECT COUNT(*) as total_morceaux FROM morceaux ;

   -- je veux connaître la durée moyenne, en secondes puis en minutes arrondies
   SELECT SUM(duree) as total_minutes FROM morceaux; 
   SELECT SUM(duree)/60 as total_minutes FROM morceaux;

 -- je veux connaître la durée du morceau le plus long et du plus court.
 SELECT MAX(duree) as max_duree FROM morceaux
 SELECT MIN(duree) as max_duree FROM morceaux

  -- je veux connaître le total des écoutes de la plateforme.
  SELECT SUM(ecoutes) FROM morceaux;

  -- je veux connaître la durée totale du catalogue en minutes.
   SELECT SUM(duree)/60 as total_minutes FROM morceaux;

 -- je veux savoir combien de morceaux contient la playlist n°1.
SELECT COUNT(*)  FROM morceaux WHERE id=1;

-- ====================================**Niveau 5 — Regrouper :**===========================
je veux connaître le nombre de morceaux par genre.
SELECT COUNT(*) , genre FROM morceaux GROUP BY genre;

-- je veux connaître les écoutes par artiste, du plus au moins écouté.
SELECT SUM(ecoutes) as total , artiste FROM morceaux GROUP BY artiste ORDER BY total desc;

-- , je veux voir les genres qui ont au moins 3 morceaux.
SELECT count(*) as total ,genre from morceaux GROUP BY genre HAVING total>2;

-- je veux connaître le nombre de morceaux de chaque playlist.
SELECT COUNT(*),playlist_id FROM morceaux GROUP BY playlist_id;

 -- je veux voir les playlists d'au moins 5 morceaux.
SELECT COUNT(*) as tot,playlist_id FROM morceaux GROUP BY playlist_id HAVING tot>4;


