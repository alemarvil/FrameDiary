DROP TABLE if EXISTS EspectadoresReview;
DROP TABLE IF EXISTS Seguimientos;
DROP TABLE IF EXISTS WatchLists;
DROP TABLE IF EXISTS Favoritos;
DROP TABLE IF EXISTS Diaries;
DROP TABLE IF EXISTS Reviews;
DROP TABLE IF EXISTS PeliculasLabel;
DROP TABLE IF EXISTS Labels;
DROP TABLE IF EXISTS Peliculas;
DROP TABLE IF EXISTS Directores;
DROP TABLE IF EXISTS Espectadores;
DROP TABLE IF EXISTS Administradores;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
	id INT PRIMARY KEY AUTO_INCREMENT,
	correo VARCHAR(255) UNIQUE NOT NULL,
	contrasena VARCHAR(255) NOT NULL,
	nombre VARCHAR(255) NOT NULL,
	CONSTRAINT chk_contrasena_longitud CHECK(CHAR_LENGTH(contrasena) >= 8)
);

CREATE TABLE Administradores (
	id INT PRIMARY KEY AUTO_INCREMENT,
	usuarioId INT UNIQUE NOT NULL,
	FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE Espectadores (
	id INT PRIMARY KEY AUTO_INCREMENT,
	usuarioId INT UNIQUE NOT NULL,
	biografia TEXT,
	fotoPerfil VARCHAR(255),
	FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE Directores (
	id INT PRIMARY KEY AUTO_INCREMENT,
	nombre VARCHAR(255) NOT NULL,
	apellidos VARCHAR(255) NOT NULL,
	foto VARCHAR(255) NOT NULL,
	biografia TEXT NOT NULL,
	fechaNacimiento DATE NOT NULL,
	UNIQUE(nombre, apellidos, fechaNacimiento)
);

CREATE TABLE Peliculas (
	id INT PRIMARY KEY AUTO_INCREMENT,
	directorId INT NOT NULL,
	titulo VARCHAR(255) NOT NULL,
	poster VARCHAR(255) NOT NULL,
	sinopsis TEXT NOT NULL,
	duracion INT NOT NULL,
	fechaEstreno DATE NOT NULL,
	CONSTRAINT chk_duracion_pelicula CHECK(duracion > 0),
	FOREIGN KEY (directorId) REFERENCES Directores(id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE,
	UNIQUE(titulo, directorId, fechaEstreno)
);

CREATE TABLE Labels (
	id INT PRIMARY KEY AUTO_INCREMENT,
	nombre VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE PeliculasLabel (
	id INT PRIMARY KEY AUTO_INCREMENT,
	peliculaId INT NOT NULL,
	labelId INT NOT NULL,
	FOREIGN KEY (peliculaId) REFERENCES Peliculas(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (labelId) REFERENCES Labels(id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE,
	UNIQUE(peliculaId, labelId)
);

CREATE TABLE Reviews (
	id INT PRIMARY KEY AUTO_INCREMENT,
	espectadorId INT NOT NULL,
	peliculaId INT NOT NULL,
	puntuacion DECIMAL(2, 1) NOT NULL,
	comentario TEXT NOT NULL,
	fechaPublicacion DATE NOT NULL,
	FOREIGN KEY (espectadorId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (peliculaId) REFERENCES Peliculas(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	UNIQUE(espectadorId, peliculaId),
	CONSTRAINT chk_puntuacion_validez CHECK(puntuacion BETWEEN 0.5 AND 5),
	CONSTRAINT chk_puntuacion_medias CHECK((puntuacion*2)=FLOOR(puntuacion*2))
);

CREATE TABLE Diaries (
	id INT PRIMARY KEY AUTO_INCREMENT,
	espectadorId INT NOT NULL,
	peliculaId INT NOT NULL,
	fechaVisionado DATE NOT NULL,
	FOREIGN KEY (espectadorId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (peliculaId) REFERENCES Peliculas(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	UNIQUE(espectadorId, peliculaId)
);

CREATE TABLE Favoritos (
	id INT PRIMARY KEY AUTO_INCREMENT,
	espectadorId INT NOT NULL,
	peliculaId INT NOT NULL,
	FOREIGN KEY (espectadorId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (peliculaId) REFERENCES Peliculas(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	UNIQUE(espectadorId, peliculaId)
);

CREATE TABLE WatchLists (
	id INT PRIMARY KEY AUTO_INCREMENT,
	espectadorId INT NOT NULL,
	peliculaId INT NOT NULL,
	FOREIGN KEY (espectadorId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (peliculaId) REFERENCES Peliculas(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	UNIQUE(espectadorId, peliculaId)
);

CREATE TABLE Seguimientos (
	id INT PRIMARY KEY AUTO_INCREMENT,
	seguidorId INT NOT NULL,
	seguidoId INT NOT NULL,
	FOREIGN KEY (seguidorId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (seguidoId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	UNIQUE(seguidorId, seguidoId)
);

CREATE TABLE EspectadoresReview (
	id INT PRIMARY KEY AUTO_INCREMENT,
	espectadorId INT NOT NULL,
	reviewId INT NOT NULL,
	FOREIGN KEY (espectadorId) REFERENCES Espectadores(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	FOREIGN KEY (reviewId) REFERENCES Reviews(id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	UNIQUE(espectadorId, reviewId)
);
