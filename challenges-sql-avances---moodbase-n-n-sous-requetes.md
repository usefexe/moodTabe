# Challenges SQL Avances - MoodBase (Architecture N:N)

Ce document contient la suite des user stories pour maitriser les jointures complexes sur plusieurs tables (3 et 4 tables), la relation plusieurs-a-plusieurs (`N:N`), les sous-requetes imbriquees et les vues SQL.

---

## Niveau 6 — Jointures Multiples (3 et 4 tables — Relation N:N)

1. **Catalogue complet par playlist :** En tant qu'utilisateur, je veux voir pour chaque playlist son nom, le pseudo de son createur, et les titres des morceaux qu'elle contient, tries par nom de playlist puis par position dans la playlist.
2. **Popularite des morceaux dans les playlists :** En tant que membre de l'equipe, je veux voir tous les morceaux du catalogue avec le nombre de playlists dans lesquelles ils apparaissent (y compris `0` s'ils ne sont dans aucune playlist).
3. **Les morceaux indispensables :** En tant que membre de l'equipe, je veux voir les morceaux qui sont presents dans au moins 3 playlists differentes.
4. **Activite et audience des createurs :** En tant que membre de l'equipe, je veux voir le pseudo de chaque utilisateur, le nombre de playlists qu'il a creees, et le total cumule des ecoutes de tous les morceaux presents dans ses playlists.
5. **Createurs actifs sur le mood Chill ou Study :** En tant que membre de l'equipe, je veux voir le pseudo et le pays des utilisateurs qui ont cree au moins 2 playlists publiques (`status = TRUE`) avec le mood `'chill'` ou `'study'`.
6. **Diversite musicale par playlist :** En tant qu'utilisateur, je veux voir le nom de chaque playlist, le pseudo de son createur, le nombre de genres musicaux differents qu'elle contient, et sa duree totale en minutes arrondies.

---

## Niveau 7 — Requetes Imbriquees (Sous-requetes : IN, NOT IN, EXISTS, Comparaisons)

 7. **Morceaux au-dessus de la moyenne :** En tant que membre de l'equipe, je veux voir le titre, l'artiste et le nombre d'ecoutes des morceaux dont les ecoutes sont strictement superieures a la moyenne generale des ecoutes de toute la plateforme.
 8. **Les morceaux orphelins :** En tant que membre de l'equipe, je veux voir les morceaux du catalogue qui n'ont jamais ete ajoutes a aucune playlist (en utilisant une sous-requete avec `NOT IN` ou `NOT EXISTS`).
 9. **Les playlists XXL :** En tant que membre de l'equipe, je veux voir le nom des playlists et le pseudo de leur createur dont la duree totale depasse la duree moyenne de toutes les playlists de la plateforme.
10. **Auditeurs fans de Rap :** En tant que membre de l'equipe, je veux voir le pseudo et l'email des utilisateurs qui possedent au moins une playlist contenant un morceau du genre `'Rap'` (en utilisant des sous-requetes imbriquees).
11. **Le morceau le plus long par genre :** En tant qu'utilisateur, je veux voir pour chaque genre le titre, l'artiste et la duree du morceau le plus long de ce genre (en utilisant une sous-requete correlee).
12. **Createurs ultra-productifs :** En tant que membre de l'equipe, je veux voir le pseudo des utilisateurs qui ont cree strictement plus de playlists que la moyenne du nombre de playlists par utilisateur.

---

## Niveau 8 — Bonus Architecture (Vues et Procedures Stockees)

13. **Creation d'une Vue (View) :** En tant que developpeur, je veux creer une vue nommee `v_details_playlists` qui affiche directement : le nom de la playlist, son mood, le pseudo du createur, le nombre total de morceaux et sa duree totale en secondes.
14. **Procedure Stockee avec Jointure :** En tant que developpeur, je veux creer une procedure stockee `ajouter_morceau_playlist(IN p_playlist_id INT, IN p_morceau_id INT, IN p_position INT)` qui insere un morceau dans une playlist tout en verifiant que la position est superieure a 0.