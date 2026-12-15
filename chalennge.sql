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

