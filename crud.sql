-- create creation d un procedure pour ajouter une playlist 
DELIMITER //
CREATE PROCEDURE ajouter_playlist(
    IN p_nom VARCHAR(100),
    IN p_psedu VARCHAR(100),
    IN p_mood ENUM('study','gym','chill','road_trip','party'),
    IN p_status BOOLEAN
)
BEGIN
    INSERT INTO playlist (nom, psedu, mood, status)
    VALUES (p_nom, p_psedu, p_mood, p_status);
END //

DELIMITER ;
CALL ajouter_playlist('Chill Night', 'youssef_dev', 'chill', TRUE);


-- create creation d un procedure pour ajouter une ecoute a une morceaux
DELIMITER $$
CREATE Procedure ajouterecoute(in p_idm int)
begin
UPDATE morceaux SET ecoutes=ecoutes+1  
WHERE id = p_idm ;
end $$
DELIMITER;
CALL ajouterecoute(2)


-- creation  d unprocedue pour suprimer un morceaux 

DELIMITER $$
CREATE Procedure delete_morceaux(in p_idm int)
begin 
DELETE FROM morceaux WHERE id= p_idm ;
end $$
DELIMITER ;
CALL delete_morceaux(2)

SELECT * from morceaux