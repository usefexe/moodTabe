-- -- ## Niveau 6 — Jointures Multiples (3 et 4 tables — Relation N:N)
-- je veux voir pour chaque playlist son nom, le pseudo de son createur, et les titres des morceaux qu'elle contient, tries par nom de playlist puis par position dans la playlist.
SELECT p.nom,u.pseudo,m.titre 
from morceaux m
JOIN  playlist_morceaux pm
on pm.morceau_id=m.id
JOIN playlist p on p.id=pm.playlist_id
JOIN utilisateurs u on p.utilisateur_id=m.id;


-- je veux voir tous les morceaux du catalogue avec le nombre de playlists dans lesquelles ils apparaissent (y compris `0` s'ils ne sont dans aucune 
SELECT m.titre ,count(pm.morceau_id) as total from morceaux m
JOIN playlist_morceaux pm on pm.morceau_id=m.id
GROUP BY pm.morceau_id;

 -- je veux voir les morceaux qui sont presents dans au moins 3 playlists differentes. 
 SELECT pm.morceau_id,COUNT(pm.morceau_id) as total_playlist, m.titre
 FROM playlist_morceaux pm JOIN morceaux m ON m.id=pm.morceau_id
 GROUP BY pm.morceau_id
 HAVING  total_playlist>2;

 -- je veux voir le pseudo de chaque utilisateur, le nombre de playlists qu'il a creees, et le total cumule des ecoutes de tous les morceaux presents dans ses playlists.

 SELECT u.pseudo, COUNT(p.utilisateur_id) from playlist p
 JOIN utilisateurs u on u.id = p.utilisateur_id
 GROUP BY p.utilisateur_id;

 -- je veux voir le pseudo et le pays des utilisateurs qui ont cree au moins 2 playlists publiques 
 
SELECT u.pseudo,u.pays ,count(p.utilisateur_id) as tot,p.mood as md ,p.status as st
FROM utilisateurs u
JOIN playlist p on p.utilisateur_id=u.id
GROUP BY u.pseudo,u.pays,md,st
HAVING tot>1 and md in ('chill','study') and  st=1;

 -- je veux voir le nom de chaque playlist, le pseudo de son createur, le nombre de genres musicaux differents qu'elle contient, et sa duree totale en minutes arrondies.

SELECT p.nom  ,u.pseudo  , COUNT(DISTINCT m.genre) as count_grf,sum(m.duree)/60 as dureet FROM playlist_morceaux pm
JOIN morceaux m on m.id=pm.morceau_id
JOIN playlist p on p.id=pm.playlist_id
JOIN utilisateurs u on u.id=p.utilisateur_id
GROUP BY p.nom,u.pseudo

-- ====================## Niveau 7 — Requetes Imbriquees (Sous-requetes : IN, NOT IN, EXISTS, Comparaisons)===============
-- je veux voir le titre, l'artiste et le nombre d'ecoutes des morceaux dont les ecoutes sont strictement superieures a la moyenne generale des ecoutes de toute la plateforme.
SELECT titre , artiste FROM morceaux
WHERE ecoutes >(SELECT AVG(ecoutes) FROM morceaux);

-- je veux voir les morceaux du catalogue qui n'ont jamais ete ajoutes a aucune playlist (en utilisant une sous-requete avec `NOT IN` ou `NOT EXISTS`).
SELECT * FROM morceaux 
WHERE id not in(SELECT morceau_id FROM playlist_morceaux)

 -- je veux voir le nom des playlists et le pseudo de leur createur dont la duree totale depasse la duree moyenne de toutes les playlists de la plateforme.
 SELECT p.nom ,u.pseudo ,SUM(m.duree)  FROM playlist p
 JOIN playlist_morceaux pm on pm.playlist_id=p.id
 JOIN utilisateurs u on u.id=p.utilisateur_id
 JOIN morceaux m on m.id=pm.morceau_id 
 GROUP BY p.nom ,u.pseudo
 HAVING  SUM(m.duree)>(SELECT AVG(m.duree) from playlist_morceaux pm JOIN morceaux m ON m.id=pm.morceau_id );

-- je veux voir le pseudo et l'email des utilisateurs qui possedent au moins une playlist contenant un morceau du genre `'Rap'` (en utilisant des sous-requetes imbriquees).
SELECT pseudo , email  FROM  utilisateurs
WHERE id in (
 SELECT utilisateur_id FROM playlist WHERE id in(
  SELECT playlist_id FROM playlist_morceaux
  WHERE morceau_id in(
   SELECT id FROM morceaux WHERE genre='Rap'
  )
  )
)


-- je veux voir pour chaque genre le titre, l'artiste et la duree du morceau le plus long de ce genre
SELECT titre ,genre, duree from morceaux m
WHERE duree=(SELECT MAX(duree) FROM morceaux m2 WHERE m2.genre=m.genre)

-- ====================================## Niveau 8 — Bonus Architecture (Vues et Procedures Stockees)==========================================
CREATE VIEW v_details_playlists AS
SELECT  p.nom , p.mood , u.pseudo ,count()