DELIMITER //

CREATE OR REPLACE TRIGGER tNoAutoSeguimiento
BEFORE INSERT ON Seguimientos
FOR EACH ROW
BEGIN

	IF NEW.seguidorId = NEW.seguidoId THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Un espectador no puede seguirse a sí mismo.';
	END IF;
END //

DELIMITER ;


-- -------------------------------------------------------------------


DELIMITER //

CREATE OR REPLACE TRIGGER tReviewSoloSiVista
BEFORE INSERT ON reviews
FOR EACH ROW
BEGIN
	DECLARE v_existeEnDiary BOOL;
	
	SELECT EXISTS(
		SELECT *
		FROM diaries d
		WHERE (d.espectadorId = NEW.espectadorId) AND (d.peliculaId = NEW.peliculaId)
	) INTO v_existeEnDiary;
	
	IF NOT v_existeEnDiary THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'No se puede hacer una review de una película que no se ha visto.';
	END IF;
END //

DELIMITER ;
-- --------------------------------------------------------------------
