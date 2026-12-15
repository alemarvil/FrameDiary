DELIMITER //

CREATE OR REPLACE FUNCTION fNotaMediaPelicula(
	p_peliculaId INT
) RETURNS DECIMAL(2, 1)
BEGIN
	DECLARE v_notaMedia DECIMAL(2,1);
	
	SELECT AVG(r.puntuacion) INTO v_notaMedia
	FROM reviews r
	WHERE r.peliculaId = p_peliculaId;
	
	RETURN v_notaMedia;
END //

DELIMITER ;

-- -----------------------------------------------------------------------
DELIMITER //

CREATE OR REPLACE FUNCTION fNumSeguidores(
	p_espectadorId INT
) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(s.id)
		FROM	seguimientos s
		WHERE	s.seguidoId = p_espectadorId
	);
END //

DELIMITER ;

-- --------------------------------------------------------------------------

DELIMITER //

CREATE OR REPLACE FUNCTION fNumLikesReview(
	p_reviewId INT
) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(er.id)
		FROM	espectadoresreview er
		WHERE	er.reviewId = p_reviewId
	);
END //

DELIMITER ;

-- -----------------------------------------------------------------------
DELIMITER //

CREATE OR REPLACE FUNCTION fNumPeliculasVistas(
	p_espectadorId INT
) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(d.id)
		FROM	diaries d
		WHERE	d.espectadorId = p_espectadorId
	);
END //

DELIMITER ;

-- -----------------------------------------------------------------------
DELIMITER //

CREATE OR REPLACE FUNCTION fAfinidad(
	p_espectadorId INT,
	p_peliculaId INT
) RETURNS INT
BEGIN
	DECLARE v_numeroPeliculasDirector INT;
	DECLARE v_numeroLabelsCoincidentes INT;
	DECLARE v_directorPeliculaId INT;
	
	SELECT p.directorId INTO v_directorPeliculaId
	FROM peliculas p
	WHERE p.id = p_peliculaId;
	
	SELECT COUNT(*) INTO v_numeroPeliculasDirector
	FROM favoritos f
	JOIN peliculas p ON p.id = f.peliculaId
	WHERE (p.directorId = v_directorPeliculaId) AND (f.espectadorId = p_espectadorId);
	
	SELECT COUNT(*) INTO v_numeroLabelsCoincidentes
	FROM peliculaslabel plp
	JOIN peliculaslabel plf ON plf.labelId = plp.labelId
	JOIN favoritos f ON f.peliculaId = plf.peliculaId
	WHERE (plp.peliculaId = p_peliculaId) AND (f.espectadorId = p_espectadorId);
	
	RETURN (v_numeroPeliculasDirector * 10) + (v_numeroLabelsCoincidentes * 2);
END //

DELIMITER ;
	
-- -----------------------------------------------------------------------------------

