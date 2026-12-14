INSERT INTO Usuarios (correo, contrasena, nombre) VALUES
('admin@framediary.com', 'AdminLucia1', 'Lucía Romero'),
('carlos.ruiz@gmail.com', 'CineCarlos24', 'Carlos Ruiz'),
('ana.lopez@gmail.com', 'Palomitas#9', 'Ana López'),
('marta.gil@gmail.com', 'MartaCine88', 'Marta Gil');


INSERT INTO Administradores (usuarioId) VALUES
(1);


-- id: 1 Carlos, 2 Ana, 3 Marta
INSERT INTO Espectadores (usuarioId, biografia, fotoPerfil) VALUES
(2, 'Fan de la ciencia ficción', 'https://framediary.com/fotos/carlos.jpg'),
(3, NULL, NULL),
(4, 'Me encanta el cine de autor', NULL);


-- id: 1 Nolan, 2 Gerwig, 3 Gray, 4 Jeunet
INSERT INTO Directores (nombre, apellidos, foto, biografia, fechaNacimiento) VALUES
('Christopher', 'Nolan', 'https://framediary.com/directores/nolan.jpg',
 'Director y guionista británico, conocido por sus narrativas complejas y el uso del tiempo como recurso narrativo.', '1970-07-30'),
('Greta', 'Gerwig', 'https://framediary.com/directores/gerwig.jpg',
 'Directora, guionista y actriz estadounidense, referente del cine independiente y de comedia dramática.', '1983-08-04'),
('James', 'Gray', 'https://framediary.com/directores/gray.jpg',
 'Director estadounidense de dramas intimistas, con incursiones en la ciencia ficción.', '1969-04-14'),
('Jean-Pierre', 'Jeunet', 'https://framediary.com/directores/jeunet.jpg',
 'Director francés de estilo visual muy reconocible, mezcla de fantasía y humor.', '1953-09-03');


-- id: 1 Interstellar, 2 Oppenheimer, 3 Barbie, 4 Ad Astra, 5 Amélie
INSERT INTO Peliculas (directorId, titulo, poster, sinopsis, duracion, fechaEstreno) VALUES
(1, 'Interstellar', 'https://framediary.com/posters/interstellar.jpg',
 'Un grupo de astronautas viaja a través de un agujero de gusano en busca de un nuevo hogar para la humanidad.', 169, '2014-11-07'),
(1, 'Oppenheimer', 'https://framediary.com/posters/oppenheimer.jpg',
 'La historia del físico que dirigió el desarrollo de la primera bomba atómica.', 180, '2023-07-21'),
(2, 'Barbie', 'https://framediary.com/posters/barbie.jpg',
 'Barbie abandona su mundo perfecto y descubre cómo es el mundo real.', 114, '2023-07-21'),
(3, 'Ad Astra', 'https://framediary.com/posters/adastra.jpg',
 'Un astronauta recorre el sistema solar para encontrar a su padre, desaparecido en una misión.', 123, '2019-09-20'),
(4, 'Amélie', 'https://framediary.com/posters/amelie.jpg',
 'Una joven camarera de París decide cambiar en secreto la vida de quienes la rodean.', 122, '2001-04-25');


-- id: 1 Ciencia ficción, 2 Aventura, 3 Espacio, 4 Astronautas, 5 Padres e hijos,
--     6 Supervivencia, 7 Drama, 8 Inglés, 9 Biografía, 10 Historia,
--     11 Fantasía, 12 Comedia, 13 Romance, 14 Francés
INSERT INTO Labels (nombre) VALUES
('Ciencia ficción'), ('Aventura'), ('Espacio'), ('Astronautas'), ('Padres e hijos'),
('Supervivencia'), ('Drama'), ('Inglés'), ('Biografía'), ('Historia'),
('Fantasía'), ('Comedia'), ('Romance'), ('Francés');


INSERT INTO PeliculasLabel (peliculaId, labelId) VALUES
-- Interstellar: 8 labels (máximo permitido por RN-05)
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8),
-- Oppenheimer: Inglés, Biografía, Historia
(2, 8), (2, 9), (2, 10),
-- Barbie: Inglés, Fantasía, Comedia
(3, 8), (3, 11), (3, 12),
-- Ad Astra: los mismos 8 labels que Interstellar
(4, 1), (4, 2), (4, 3), (4, 4), (4, 5), (4, 6), (4, 7), (4, 8),
-- Amélie: Comedia, Romance, Francés
(5, 12), (5, 13), (5, 14);


INSERT INTO Diaries (espectadorId, peliculaId, fechaVisionado) VALUES
(1, 1, '2025-03-15'),   -- Carlos ve Interstellar
(2, 3, '2025-07-21'),   -- Ana ve Barbie
(3, 1, '2025-02-10'),   -- Marta ve Interstellar
(2, 5, '2025-08-02'),   -- Ana ve Amélie
(3, 4, '2025-08-15');   -- Marta ve Ad Astra (sin review)


-- id: 1 Carlos-Interstellar, 2 Ana-Barbie, 3 Marta-Interstellar, 4 Ana-Amélie
INSERT INTO Reviews (espectadorId, peliculaId, puntuacion, comentario, fechaPublicacion) VALUES
(1, 1, 5.0, 'Una obra maestra', '2025-03-16'),
(2, 3, 3.5, 'Divertida y original', '2025-07-22'),
(3, 1, 4.5, 'Emocionante de principio a fin', '2025-02-11'),
(2, 5, 4.0, 'Encantadora y con mucho estilo', '2025-08-03');


INSERT INTO Favoritos (espectadorId, peliculaId) VALUES
(1, 1),   -- Carlos: Interstellar
(2, 3),   -- Ana: Barbie
(3, 1);   -- Marta: Interstellar (escenario 2)


INSERT INTO WatchLists (espectadorId, peliculaId) VALUES
(1, 2),   -- Carlos quiere ver Oppenheimer
(2, 1),   -- Ana quiere ver Interstellar
(3, 5);   -- Marta quiere ver Amélie


INSERT INTO Seguimientos (seguidorId, seguidoId) VALUES
(1, 2),   -- Carlos sigue a Ana
(2, 1),   -- Ana sigue a Carlos (se siguen mutuamente)
(3, 1);   -- Marta sigue a Carlos (no recíproco)


INSERT INTO EspectadoresReview (espectadorId, reviewId) VALUES
(2, 1),   -- Ana da like a la review de Carlos
(3, 1),   -- Marta da like a la review de Carlos
(1, 2);   -- Carlos da like a la review de Ana
