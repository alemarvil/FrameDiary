-- R.F.04
SELECT p.titulo, d.nombre AS nombreDirector, d.apellidos AS apellidosDirector, p.duracion, p.fechaEstreno,
	COUNT(pl.id) AS numLabels, fNotaMediaPelicula(p.id) AS notaMedia
FROM peliculas p
JOIN directores d ON d.id = p.directorId
JOIN peliculaslabel pl ON pl.peliculaId = p.id
GROUP BY p.id, p.titulo, d.nombre, d.apellidos, p.duracion, p.fechaEstreno
ORDER BY p.titulo;

-- -----------------------------------------------------------------------

-- R.F.08
SELECT d.nombre, d.apellidos, COUNT(p.id) AS numPeliculas
FROM directores d
LEFT JOIN peliculas p ON p.directorId = d.id
GROUP BY d.id, d.nombre, d.apellidos
ORDER BY numPeliculas DESC, d.apellidos;

-- -----------------------------------------------------------------------

-- R.F.13
SELECT u.nombre, u.correo, fNumPeliculasVistas(e.id) AS peliculasVistas,
	fNumSeguidores(e.id) AS seguidores
FROM espectadores e
JOIN usuarios u ON u.id = e.usuarioId
ORDER BY peliculasVistas DESC, seguidores DESC, u.nombre;

-- -----------------------------------------------------------------------

-- R.F.14
SELECT u.nombre AS autor, p.titulo, r.puntuacion, r.comentario, r.fechaPublicacion
FROM seguimientos s
JOIN reviews r ON r.espectadorId = s.seguidoId
JOIN espectadores e ON e.id = r.espectadorId
JOIN usuarios u ON u.id = e.usuarioId
JOIN peliculas p ON p.id = r.peliculaId
WHERE s.seguidorId = 2
ORDER BY r.fechaPublicacion DESC;

-- -----------------------------------------------------------------------

-- R.F.16, R.F.19
SELECT u.nombre AS autor, r.puntuacion, r.comentario, r.fechaPublicacion, COUNT(er.id) AS likes
FROM reviews r
JOIN espectadores e ON e.id = r.espectadorId
JOIN usuarios u ON u.id = e.usuarioId
LEFT JOIN espectadoresreview er ON er.reviewId = r.id
WHERE r.peliculaId = 1
GROUP BY r.id, u.nombre, r.puntuacion, r.comentario, r.fechaPublicacion
ORDER BY likes DESC, r.fechaPublicacion DESC;

-- -----------------------------------------------------------------------

-- R.F.19
SELECT r.id, p.titulo, u.nombre AS autor, COUNT(er.id) AS likes
FROM reviews r
JOIN peliculas p ON p.id = r.peliculaId
JOIN espectadores e ON e.id = r.espectadorId
JOIN usuarios u ON u.id = e.usuarioId
JOIN espectadoresreview er ON er.reviewId = r.id
GROUP BY r.id, p.titulo, u.nombre
HAVING COUNT(er.id) >= ALL (
	SELECT COUNT(er2.id)
	FROM espectadoresreview er2
	GROUP BY er2.reviewId
);

-- -----------------------------------------------------------------------

-- R.F.20
SELECT p.titulo, COUNT(f.id) AS vecesFavorita
FROM peliculas p
LEFT JOIN favoritos f ON f.peliculaId = p.id
GROUP BY p.id, p.titulo
ORDER BY vecesFavorita DESC, p.titulo;

-- -----------------------------------------------------------------------

-- R.F.22
SELECT u.nombre AS espectador, p.titulo, d.nombre AS nombreDirector, d.apellidos AS apellidosDirector,
	fNotaMediaPelicula(p.id) AS notaMedia
FROM watchlists w
JOIN espectadores e ON e.id = w.espectadorId
JOIN usuarios u ON u.id = e.usuarioId
JOIN peliculas p ON p.id = w.peliculaId
JOIN directores d ON d.id = p.directorId
ORDER BY u.nombre, notaMedia DESC;

-- -----------------------------------------------------------------------

-- R.F.24
SELECT p.titulo, d.fechaVisionado, r.puntuacion
FROM diaries d
JOIN peliculas p ON p.id = d.peliculaId
LEFT JOIN reviews r ON (r.espectadorId = d.espectadorId) AND (r.peliculaId = d.peliculaId)
WHERE d.espectadorId = 3
ORDER BY d.fechaVisionado DESC;

-- -----------------------------------------------------------------------

-- R.F.26, RN-06
SELECT p.titulo, fAfinidad(3, p.id) AS afinidad
FROM peliculas p
WHERE NOT EXISTS (
	SELECT *
	FROM favoritos f
	WHERE (f.espectadorId = 3) AND (f.peliculaId = p.id)
)
ORDER BY afinidad DESC
LIMIT 10;

-- -----------------------------------------------------------------------

-- R.F.18, R.F.24, RN-04
SELECT u.nombre AS espectador, p.titulo, d.fechaVisionado
FROM diaries d
JOIN espectadores e ON e.id = d.espectadorId
JOIN usuarios u ON u.id = e.usuarioId
JOIN peliculas p ON p.id = d.peliculaId
WHERE NOT EXISTS (
	SELECT *
	FROM reviews r
	WHERE (r.espectadorId = d.espectadorId) AND (r.peliculaId = d.peliculaId)
)
ORDER BY u.nombre, d.fechaVisionado;

-- -----------------------------------------------------------------------

-- R.F.14
SELECT u1.nombre AS espectador1, u2.nombre AS espectador2
FROM seguimientos s1
JOIN seguimientos s2 ON (s2.seguidorId = s1.seguidoId) AND (s2.seguidoId = s1.seguidorId)
JOIN espectadores e1 ON e1.id = s1.seguidorId
JOIN usuarios u1 ON u1.id = e1.usuarioId
JOIN espectadores e2 ON e2.id = s1.seguidoId
JOIN usuarios u2 ON u2.id = e2.usuarioId
WHERE s1.seguidorId < s1.seguidoId
ORDER BY u1.nombre;

-- -----------------------------------------------------------------------

-- R.F.04, RN-05
SELECT l.nombre AS label, COUNT(pl.peliculaId) AS numPeliculas
FROM labels l
JOIN peliculaslabel pl ON pl.labelId = l.id
GROUP BY l.id, l.nombre
HAVING COUNT(pl.peliculaId) >= 2
ORDER BY numPeliculas DESC, l.nombre;

-- -----------------------------------------------------------------------

-- R.F.13, R.F.24
SELECT u.nombre AS espectador, COUNT(d.id) AS peliculasVistas
FROM diaries d
JOIN espectadores e ON e.id = d.espectadorId
JOIN usuarios u ON u.id = e.usuarioId
GROUP BY e.id, u.nombre
HAVING COUNT(d.id) > (
	SELECT AVG(vistas.numVistas)
	FROM (
		SELECT COUNT(d2.id) AS numVistas
		FROM diaries d2
		GROUP BY d2.espectadorId
	) vistas
)
ORDER BY peliculasVistas DESC, u.nombre;

-- -----------------------------------------------------------------------

-- OBJ-006
SELECT fPeliculaMasVistaMes('2025-08-01') AS peliculaMasVistaAgosto;
