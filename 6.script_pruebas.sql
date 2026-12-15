#INSERT INTO Usuarios (correo, contrasena, nombre) VALUES ('carlos.ruiz@gmail.com', 'CineCarlos24', 'Carlos Ruiz');
#INSERT INTO Espectadores (usuarioId) VALUES(1);
#INSERT INTO Espectadores (usuarioId) VALUES(1); Falla por el UNIQUE como debe ser
#DELETE FROM Usuarios WHERE id = 1;
#SELECT * FROM Espectadores
#SELECT * FROM Usuarios
#SELECT * FROM Espectadores
#SELECT * FROM Administradores
#SELECT * FROM Reviews
#SELECT * FROM Labels
#INSERT INTO Seguimientos (seguidorId, seguidoId) VALUES (1, 1);  -- debe FALLAR
#INSERT INTO Seguimientos (seguidorId, seguidoId) VALUES (1, 3);  -- debe funcionar (Carlos sigue a Marta)
#SELECT * FROM seguimientos
#DELETE FROM Seguimientos WHERE id = 5
#INSERT INTO Reviews (espectadorId, peliculaId, puntuacion, comentario, fechaPublicacion)
#VALUES (1, 3, 4.0, 'Prueba', '2025-08-01');   -- Carlos y Barbie: debe FALLAR
#INSERT INTO Reviews (espectadorId, peliculaId, puntuacion, comentario, fechaPublicacion)
#VALUES (3, 4, 4.0, 'Prueba', '2025-08-16');   -- Marta y Ad Astra: debe funcionar
#DELETE FROM Diaries WHERE espectadorId = 1 AND peliculaId = 1;  -- Carlos e Interstellar (tiene review): debe FALLAR
#DELETE FROM Diaries WHERE espectadorId = 3 AND peliculaId = 4;  -- Marta y Ad Astra (sin review): debe funcionar
#INSERT INTO PeliculasLabel (peliculaId, labelId) VALUES (1, 9);   -- Interstellar ya tiene 8: debe FALLAR
#INSERT INTO PeliculasLabel (peliculaId, labelId) VALUES (2, 7);   -- Oppenheimer tiene 3: debe funcionar
#DELETE FROM PeliculasLabel WHERE peliculaId = 3 AND labelId = 8;   -- quedan 2: funciona
#DELETE FROM PeliculasLabel WHERE peliculaId = 3 AND labelId = 11;  -- queda 1: funciona
#DELETE FROM PeliculasLabel WHERE peliculaId = 3 AND labelId = 12;  -- la última: debe FALLAR
#SELECT fNotaMediaPelicula(1);   -- Interstellar: 4.75 (o 4.8 con DECIMAL(2,1))
#SELECT fNotaMediaPelicula(3);   -- Barbie: 3.5
#SELECT fNotaMediaPelicula(4);   -- Ad Astra, sin reviews: NULL
#SELECT titulo, fNotaMediaPelicula(id) AS nota FROM Peliculas ORDER BY nota DESC;
#SELECT fNumSeguidores(1);   -- Carlos: 2 (le siguen Ana y Marta)
#SELECT fNumSeguidores(2);   -- Ana: 1 (le sigue Carlos)
#SELECT fNumSeguidores(3);   -- Marta: 0 (nadie la sigue)
#SELECT fNumSeguidores(99);  -- espectador que no existe: 0
#SELECT fAfinidad(3, 4);   -- Ad Astra: 16
#SELECT fAfinidad(3, 2);   -- Oppenheimer: 12
#SELECT fAfinidad(3, 3);   -- Barbie: 2
#SELECT fAfinidad(3, 5);   -- Amélie: 0
-- Funciones
#SELECT fPeliculaMasVistaMes('2025-03-01');   -- Interstellar
#SELECT fPeliculaMasVistaMes('2025-08-01');   -- Ad Astra (empate con Amélie, se desempata por título)
#SELECT fPeliculaMasVistaMes('2025-12-01');   -- 'No hay visionados en ese mes.'

#SELECT fNotaMediaEspectador(1);   -- Carlos: 5.0
#SELECT fNotaMediaEspectador(2);   -- Ana: 3.8 (media de 3.5 y 4.0 = 3.75, redondeada)
#SELECT fNotaMediaEspectador(3);   -- Marta: 4.5

-- Procedimientos
CALL pSeguirEspectador(3, 2);    -- Marta sigue a Ana: funciona
#CALL pSeguirEspectador(3, 2);    -- otra vez: error, ya la sigue
#CALL pSeguirEspectador(1, 99);   -- error: el espectador no existe
#CALL pSeguirEspectador(1, 1);    -- error del trigger tNoAutoSeguimiento

#CALL pPublicarReview(3, 4, 4.0, 'Muy buena');    -- Marta y Ad Astra (está en su Diary): funciona
#CALL pPublicarReview(3, 4, 3.0, 'Otra vez');     -- error: ya tiene review (UNIQUE)
#CALL pPublicarReview(1, 3, 4.0, 'Sin verla');    -- error del trigger tReviewSoloSiVista
#CALL pPublicarReview(1, 99, 4.0, 'No existe');   -- error: la película no existe
#CALL pPublicarReview(2, 5, 6.0, 'Fuera rango');  -- error: chk_puntuacion_validez (aunque Ana ya la reseñó, salta antes el CHECK)
