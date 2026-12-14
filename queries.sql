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