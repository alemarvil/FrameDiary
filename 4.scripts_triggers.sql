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

DELIMITER //

CREATE OR REPLACE TRIGGER tNoDejarSinVistaPeliConReview
BEFORE DELETE ON diaries 
FOR EACH ROW
BEGIN
	DECLARE v_tieneReview BOOL;
	
	SELECT EXISTS (
		SELECT *
		FROM reviews r
		WHERE (OLD.espectadorId = r.espectadorId) AND (OLD.peliculaId = r.peliculaId)
	) INTO v_tieneReview;
	
	IF v_tieneReview THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'No se puede eliminar una película del diario de un espectador si ha hecho una review de ella.';
	END IF;
END //

DELIMITER ;

-- ---------------------------------------------------------------------

DELIMITER //

CREATE OR REPLACE TRIGGER tRangoMaximoLabelsDePelicula
BEFORE INSERT ON PeliculasLabel
FOR EACH ROW
BEGIN
	DECLARE v_numeroLabelsPelicula INT;
	
	SELECT COUNT(pl.labelId) INTO v_numeroLabelsPelicula
	FROM PeliculasLabel pl
	WHERE new.peliculaId = pl.peliculaId;
	
	IF (v_numeroLabelsPelicula >= 8) THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Una película no puede tener más de 8 labels.';
	END IF;
END //

DELIMITER ;

-- -------------------------------------------------------------------------

DELIMITER //

CREATE OR REPLACE TRIGGER tRangoMinimoLabelsDePelicula
BEFORE DELETE ON peliculaslabel 
FOR EACH ROW
BEGIN
	DECLARE v_numeroLabelsPelicula INT;
	
	SELECT COUNT(pl.labelId) INTO v_numeroLabelsPelicula
	FROM peliculaslabel pl
	WHERE pl.peliculaId = old.peliculaId;
	
	IF (v_numeroLabelsPelicula <= 1) THEN 
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Una película no puede tener menos de una label';
	END IF;
END //

DELIMITER ;

-- -------------------------------------------------------------------------
