-- R.F.04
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
-- R.F.14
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

-- R.F.19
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
-- R.F.13, R.F.24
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
-- R.F.26, RN-06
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

-- -----------------------------------------------------------------------


-- OBJ-006
DELIMITER //

CREATE OR REPLACE FUNCTION fPeliculaMasVistaMes(
	p_fecha DATE
) RETURNS VARCHAR(255)
BEGIN
	DECLARE v_titulo VARCHAR(255);
	
	SELECT p.titulo INTO v_titulo
	FROM diaries d
	JOIN peliculas p ON p.id = d.peliculaId
	WHERE (YEAR(d.fechaVisionado) = YEAR(p_fecha)) AND (MONTH(d.fechaVisionado) = MONTH(p_fecha))
	GROUP BY p.id, p.titulo
	ORDER BY COUNT(d.id) DESC, p.titulo
	LIMIT 1;
	
	IF v_titulo IS NULL THEN
		SET v_titulo = 'No hay visionados en ese mes.';
	END IF;
	
	RETURN v_titulo;
END //

DELIMITER ;

-- -----------------------------------------------------------------------

-- R.F.13
DELIMITER //

CREATE OR REPLACE FUNCTION fNotaMediaEspectador(
	p_espectadorId INT
) RETURNS DECIMAL(2, 1)
BEGIN
	DECLARE v_notaMedia DECIMAL(2,1);
	
	SELECT AVG(r.puntuacion) INTO v_notaMedia
	FROM reviews r
	WHERE r.espectadorId = p_espectadorId;
	
	RETURN v_notaMedia;
END //

DELIMITER ;
	
-- -----------------------------------------------------------------------------------


-- R.F.10
DELIMITER //

CREATE OR REPLACE PROCEDURE pCrearEspectador(
	IN p_correo VARCHAR(255),
	IN p_contrasena VARCHAR(255),
	IN p_nombre VARCHAR(255),
	IN p_biografia TEXT,
	IN p_fotoPerfil VARCHAR(255)
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	
	START TRANSACTION;
	
	INSERT INTO usuarios (correo, contrasena, nombre)
	VALUES (p_correo, p_contrasena, p_nombre);
	
	INSERT INTO espectadores (usuarioId, biografia, fotoPerfil)
	VALUES (LAST_INSERT_ID(), p_biografia, p_fotoPerfil);
	
	COMMIT;
END //

DELIMITER ;

-- -----------------------------------------------------------------------


-- R.F.01, R.F.09, RN-05
DELIMITER //

CREATE OR REPLACE PROCEDURE pAltaPelicula(
	IN p_directorId INT,
	IN p_titulo VARCHAR(255),
	IN p_poster VARCHAR(255),
	IN p_sinopsis TEXT,
	IN p_duracion INT,
	IN p_fechaEstreno DATE,
	IN p_labelId INT
)
BEGIN
	DECLARE v_existeDirector BOOL;
	DECLARE v_existeLabel BOOL;
	DECLARE v_peliculaId INT;
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	
	START TRANSACTION;
	
	SELECT EXISTS(
		SELECT *
		FROM directores d
		WHERE d.id = p_directorId
	) INTO v_existeDirector;
	
	IF NOT v_existeDirector THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El director indicado no existe.';
	END IF;
	
	SELECT EXISTS(
		SELECT *
		FROM labels l
		WHERE l.id = p_labelId
	) INTO v_existeLabel;
	
	IF NOT v_existeLabel THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'La label indicada no existe.';
	END IF;
	
	INSERT INTO peliculas (directorId, titulo, poster, sinopsis, duracion, fechaEstreno)
	VALUES (p_directorId, p_titulo, p_poster, p_sinopsis, p_duracion, p_fechaEstreno);
	
	SET v_peliculaId = LAST_INSERT_ID();
	
	INSERT INTO peliculaslabel (peliculaId, labelId)
	VALUES (v_peliculaId, p_labelId);
	
	COMMIT;
END //

DELIMITER ;

-- -----------------------------------------------------------------------


-- R.F.03
DELIMITER //

CREATE OR REPLACE PROCEDURE pEliminarPelicula(
	IN p_peliculaId INT
)
BEGIN
	DECLARE v_existePelicula BOOL;
	
	SELECT EXISTS(
		SELECT *
		FROM peliculas p
		WHERE p.id = p_peliculaId
	) INTO v_existePelicula;
	
	IF NOT v_existePelicula THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'La película indicada no existe.';
	END IF;
	
	DELETE FROM peliculas
	WHERE id = p_peliculaId;
END //

DELIMITER ;

-- -----------------------------------------------------------------------


-- R.F.12
DELIMITER //

CREATE OR REPLACE PROCEDURE pEliminarUsuario(
	IN p_usuarioId INT
)
BEGIN
	DECLARE v_existeUsuario BOOL;
	
	SELECT EXISTS(
		SELECT *
		FROM usuarios u
		WHERE u.id = p_usuarioId
	) INTO v_existeUsuario;
	
	IF NOT v_existeUsuario THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El usuario indicado no existe.';
	END IF;
	
	DELETE FROM usuarios
	WHERE id = p_usuarioId;
END //

DELIMITER ;

-- -----------------------------------------------------------------------


-- R.F.15
DELIMITER //

CREATE OR REPLACE PROCEDURE pDejarDeSeguir(
	IN p_seguidorId INT,
	IN p_seguidoId INT
)
BEGIN
	DECLARE v_loSigue BOOL;
	
	SELECT EXISTS(
		SELECT *
		FROM seguimientos s
		WHERE (s.seguidorId = p_seguidorId) AND (s.seguidoId = p_seguidoId)
	) INTO v_loSigue;
	
	IF NOT v_loSigue THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'No se puede dejar de seguir a un espectador al que no se sigue.';
	END IF;
	
	DELETE FROM seguimientos
	WHERE (seguidorId = p_seguidorId) AND (seguidoId = p_seguidoId);
END //

DELIMITER ;

-- -----------------------------------------------------------------------
-- -----------------------------------------------------------------------


-- R.F.14, RN-01
DELIMITER //

CREATE OR REPLACE PROCEDURE pSeguirEspectador(
	IN p_seguidorId INT,
	IN p_seguidoId INT
)
BEGIN
	DECLARE v_existeSeguido BOOL;
	DECLARE v_yaLoSigue BOOL;
	
	SELECT EXISTS(
		SELECT *
		FROM espectadores e
		WHERE e.id = p_seguidoId
	) INTO v_existeSeguido;
	
	IF NOT v_existeSeguido THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El espectador al que se quiere seguir no existe.';
	END IF;
	
	SELECT EXISTS(
		SELECT *
		FROM seguimientos s
		WHERE (s.seguidorId = p_seguidorId) AND (s.seguidoId = p_seguidoId)
	) INTO v_yaLoSigue;
	
	IF v_yaLoSigue THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Ya se sigue a este espectador.';
	END IF;
	
	INSERT INTO seguimientos (seguidorId, seguidoId)
	VALUES (p_seguidorId, p_seguidoId);
END //

DELIMITER ;

-- -----------------------------------------------------------------------


-- R.F.16, RN-04
DELIMITER //

CREATE OR REPLACE PROCEDURE pPublicarReview(
	IN p_espectadorId INT,
	IN p_peliculaId INT,
	IN p_puntuacion DECIMAL(2, 1),
	IN p_comentario TEXT
)
BEGIN
	DECLARE v_existePelicula BOOL;
	
	SELECT EXISTS(
		SELECT *
		FROM peliculas p
		WHERE p.id = p_peliculaId
	) INTO v_existePelicula;
	
	IF NOT v_existePelicula THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'La película indicada no existe.';
	END IF;
	
	INSERT INTO reviews (espectadorId, peliculaId, puntuacion, comentario, fechaPublicacion)
	VALUES (p_espectadorId, p_peliculaId, p_puntuacion, p_comentario, CURDATE());
END //

DELIMITER ;
