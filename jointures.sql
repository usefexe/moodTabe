-- je veux voir les morceaux avec le nom et le mood de leur playlist.
SELECT m.titre ,p.mood FROM morceaux m
JOIN playlist p ON p.id=m.playlist_id;

 -- je veux connaître la durée totale de chaque playlist, avec son nom.
 SELECT SUM(m.duree),p.nom FROM morceaux m
  JOIN playlist p on m.playlist_id=p.id
    GROUP BY playlist_id;

-- , je veux voir les playlists vides.
SELECT count(m.playlist_id) as total,p.nom FROM playlist p 
JOIN morceaux m on m.playlist_id=p.id
GROUP BY m.playlist_id;
HAVING total>0;

 -- je veux connaître le nombre de morceaux par mood.
 SELECT COUNT(m.titre),p.mood
 FROM morceaux m JOIN playlist p
 ON m.playlist_id=p.id
 GROUP BY playlist_id;

 -- je propose un second ERD où un morceau peut être dans plusieurs playlists, expliqué dans le README.