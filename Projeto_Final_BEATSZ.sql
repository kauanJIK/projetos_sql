DROP TABLE IF EXISTS Favoritos;
DROP TABLE IF EXISTS PlaylistUsuario;
DROP TABLE IF EXISTS AlbumMusica;
DROP TABLE IF EXISTS Album;
DROP TABLE IF EXISTS Playlist;
DROP TABLE IF EXISTS Reproducao;
DROP TABLE IF EXISTS Musica;
DROP TABLE IF EXISTS Artista;
DROP TABLE IF EXISTS Usuario;

CREATE TABLE Usuario(
id_usuario INTEGER NOT NULL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
senha VARCHAR(22) CHECK(CHAR_LENGTH(senha) >= 8),
musica_fav VARCHAR(150) NOT NULL,
artista_fav VARCHAR(100) NOT NULL,
categoria_fav VARCHAR(25) NOT NULL
);

CREATE TABLE Artista(
id_artista INTEGER NOT NULL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
categoria VARCHAR(25) NOT NULL
);

CREATE TABLE Musica(
id_musica INTEGER NOT NULL PRIMARY KEY,
id_artista INTEGER NOT NULL,
nome VARCHAR(150) NOT NULL,
data_lancamento DATE,
categoria VARCHAR(25) NOT NULL,
FOREIGN KEY (id_artista) REFERENCES Artista(id_artista)
);

CREATE TABLE Album(
id_album INTEGER PRIMARY KEY NOT NULL,
id_artista INTEGER NOT NULL,
nome VARCHAR(150) NOT NULL,
categoria VARCHAR(25) NOT NULL,
data_criacao DATE NOT NULL,
FOREIGN KEY (id_artista) REFERENCES Artista(id_artista)
);

CREATE TABLE AlbumMusica(
id_album INTEGER NOT NULL,
id_musica INTEGER NOT NULL,
PRIMARY KEY(id_album, id_musica),
FOREIGN KEY (id_album) REFERENCES Album(id_album),
FOREIGN KEY (id_musica) REFERENCES Musica(id_musica)
);

CREATE TABLE Reproducao(
id_usuario INTEGER NOT NULL,
id_musica INTEGER NOT NULL,
finalizou BOOLEAN NOT NULL,
data_reproducao TIMESTAMP NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
FOREIGN KEY (id_musica) REFERENCES Musica(id_musica),
PRIMARY KEY(id_usuario, id_musica)
);

CREATE TABLE Playlist(
id_playlist INTEGER PRIMARY KEY NOT NULL,
id_usuario INTEGER NOT NULL,
nome VARCHAR(100) NOT NULL,
data_criacao DATE NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE PlaylistUsuario(
id_playlist INTEGER NOT NULL,
id_musica INTEGER NOT NULL,
modo VARCHAR(50) NOT NULL,
FOREIGN KEY (id_playlist) REFERENCES Playlist(id_playlist),
FOREIGN KEY (id_musica) REFERENCES Musica(id_musica),
PRIMARY KEY (id_playlist,id_musica)
);

CREATE TABLE Favoritos(
id_usuario INTEGER NOT NULL,
id_musica INTEGER NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
FOREIGN KEY (id_musica) REFERENCES Musica(id_musica),
PRIMARY KEY(id_usuario, id_musica)
);

INSERT INTO Usuario(id_usuario, nome, email, senha, musica_fav, artista_fav, categoria_fav)
VALUES
(1,'Kauan', 'kauan@gmail.com','12345678','M4','Teto','Trap'),
(2,'Julia','julia@gmail.com','12345678','Daechwita','AgustD','K-Pop'),
(3,'Enzo', 'enzo@gmail.com','12345678','Mais um Vôo','Teto','Trap'),
(4,'Naryele','naryele@gmail.com','12345678','Ultraviolence','Lana Del Rey','Pop'),
(5,'Henrique','henrique@gmail.com','12345678','ON','BTS','K-Pop'),
(6,'Brian','brian@gmail.com','12345678','Hear Me Now','Alok','Pop'),
(7,'Samuel', 'samuel@gmail.com','12345678','Vilarejo','Tribalistas','Lo-Fi'),
(8,'Luis M', 'luisM@gmail.com','12345678','Fim de Semana no Rio','Teto','Trap'),
(9,'Lucas M','lucasM@gmail.com','12345678','Mustang Preto','Teto','Trap'),
(10,'Mateus','mateus@gmail.com','12345678','Alive (It Feels Like)','Alok','Pop');

INSERT INTO Artista
VALUES
(1,'BTS','K-Pop'),
(2,'AgustD','K-Pop'),
(3,'TWICE','K-Pop'),
(4,'BLACKPINK','K-Pop'),
(5,'Alok','Pop'),
(6,'Teto','Trap'),
(7,'Tribalistas','Lo-Fi'),
(8,'Lana Del Rey','Pop'),
(9,'Matue','Trap'),
(10,'Taylor Swift','Pop');

INSERT INTO Musica(id_musica, id_artista, nome, data_lancamento, categoria)
VALUES
(1,2,'Daechwita','2020-05-22','K-Pop'),
(2,2,'Haegeum','2023-04-21','K-Pop'),
(3,2,'AMYGDALA','2023-04-21','K-Pop'),
(4,2,'Interlude: shadow','2023-04-21','K-Pop'),
(5,1,'Butter','2021-05-21','K-Pop'),
(6,1,'Dynamite','2020-08-21','K-Pop'),
(7,1,'ON','2020-02-21','K-Pop'),
(8,3,'I Cant Stop Me','2020-10-26','K-Pop'),
(9,3,'Set Me Free',NULL,'K-Pop'),
(10,3,'The Feels','2021-10-01','K-Pop'),
(11,4,'How You Like That','2020-06-26','K-Pop'),
(12,4,'Pink Venom','2022-08-19','K-Pop'),
(13,4,'Shut Down','2022-09-16','K-Pop'),
(14,6,'Mais um Vôo',NULL,'Trap'),
(15,6,'Fim de Semana no Rio','2022-03-30','Trap'),
(16,6,'M4',NULL,'Trap'),
(17,6,'Mustang Preto',NULL,'Trap'),
(18,8,'Ultraviolence',NULL,'Pop'),
(19,8,'Summertime Sadness',NULL,'Pop'),
(20,8,'Born to Die','2011-12-14','Pop'),
(21,5,'Hear Me Now',NULL,'Pop'),
(22,5,'Alive (It Feels Like)','2020-10-16','Pop'),
(23,7,'Vilarejo',NULL,'Lo-Fi'),
(24,7,'Já Sei Namorar','2002-10-28','Lo-Fi'),
(25,7,'Velha Infância','2003-03-30','Lo-Fi'),
(26,9,'Quer Voar','2021-08-10','Trap'),
(27,10,'The Fate of Ophelia','2025-10-06','Pop');

INSERT INTO Playlist(id_playlist,id_usuario,nome,data_criacao)
VALUES
(1,1,'Sons','2024-04-06'),
(2,2,'Pop Star','2024-06-30'),
(3,3,'Media','2025-01-05'),
(4,4,'Relaxar','2025-06-04'),
(5,5,'Melhores','2025-07-11'),
(6,6,'Beats','2023-12-24'),
(7,7,'Musicas','2025-11-22'),
(8,8,'Melhores','2025-03-11'),
(9,9,'Reflexão','2024-08-29'),
(10,10,'Sla','2025-06-04');

INSERT INTO PlaylistUsuario(id_playlist, id_musica, modo)
VALUES
(1,17,'Repetir'),
(2,2,'Aleatório'),
(3,19,'Repetir'),
(4,13,'Repetir'),
(5,7,'Aleatório'),
(6,4,'Aleatório'),
(7,9,'Repetir'),
(8,12,'Repetir'),
(9,18,'Aleatório'),
(10,22,'Repetir');

INSERT INTO Favoritos(id_usuario, id_musica)
VALUES
(1,18),
(2,5),
(3,9),
(4,11),
(5,24),
(6,13),
(7,17),
(8,21),
(9,7),
(10,25);

INSERT INTO Reproducao(id_usuario,id_musica,finalizou,data_reproducao)
VALUES
(1,18,TRUE,'2024-12-22 20:20:10'),
(2,1,TRUE,'2024-11-19 21:29:10'),
(3,17,FALSE,'2024-05-01 06:05:04'),
(4,7,FALSE,'2025-04-14 06:11:24'),
(5,8,TRUE,'2023-05-11 06:27:21'),
(6,23,FALSE,'2025-01-09 07:35:24'),
(7,13,TRUE,'2024-02-07 11:30:44'),
(8,26,TRUE,'2025-02-04 12:55:54'),
(9,19,TRUE,'2024-12-25 01:25:14'),
(10,27,FALSE,'2025-07-15 02:15:07');

INSERT INTO Album(id_album,id_artista,nome,categoria,data_criacao)
VALUES
(1,2,'D','K-Pop','2020-05-22'),
(2,5,'Alive','Pop','2020-10-16'),
(3,4,'Pink Music','K-Pop','2022-08-19'),
(4,1,'BTS DY','K-Pop','2020-08-21'),
(5,8,'Lana','Pop','2011-12-14'),
(6,6,'Teto','Trap','2022-03-30'),
(7,7,'Tribalistas','Lo-Fi','2002-10-28'),
(8,3,'Twice Music','K-Pop','2020-10-26'),
(9,9,'Voar','Trap','2021-08-10'),
(10,10,'Ophelia','Pop','2025-10-06');

INSERT INTO AlbumMusica(id_album,id_musica)
VALUES
(1,1),
(2,22),
(3,12),
(4,6),
(5,20),
(6,15),
(7,24),
(8,8),
(9,26),
(10,27);

--1
SELECT nome AS "Nome do Usuario",
musica_fav AS "Musica Favorita",
artista_fav AS "Artista Favorito",
categoria_fav AS "Categoria Favorita"
FROM Usuario
ORDER BY nome ASC;

--2
SELECT nome AS "Nome do Artista",
categoria AS "Categoria do Artista"
FROM Artista
ORDER BY categoria,nome ASC;

--3
SELECT Artista.nome AS "Artista",
Musica.nome AS "Nome da Musica",
Musica.data_lancamento AS "Data Lancamento",
Musica.categoria AS "Categoria da Musica"
FROM Musica
INNER JOIN Artista
ON Musica.id_artista = Artista.id_artista
ORDER BY Artista.nome, Musica.nome;

--4
SELECT Usuario.nome AS "Usuario",
Musica.nome AS "Nome da Musica",
Reproducao.finalizou AS "Escutou a Musica Completa",
Reproducao.data_reproducao AS "Data da Reproducao"
FROM Reproducao
INNER JOIN Usuario
ON Reproducao.id_usuario = Usuario.id_usuario
INNER JOIN Musica
ON Reproducao.id_musica = Musica.id_musica
WHERE Reproducao.finalizou = TRUE;

--5
SELECT COUNT(*) AS "Numero de Playlists"
FROM Playlist;

--6
SELECT Usuario.nome AS "Usuario",
Musica.nome AS "Nome da Musica Favoritada"
FROM Favoritos
INNER JOIN Usuario
ON Favoritos.id_usuario = Usuario.id_usuario
INNER JOIN Musica
ON Favoritos.id_musica = Musica.id_musica
ORDER BY Usuario.nome;

--7
SELECT Usuario.nome AS "Usuario",
Playlist.nome AS "Nome da Playlist",
Musica.nome AS "Musica da Playlist"
FROM PlaylistUsuario
INNER JOIN Playlist
ON PlaylistUsuario.id_playlist = Playlist.id_playlist
INNER JOIN Usuario
ON Playlist.id_usuario = Usuario.id_usuario
INNER JOIN Musica
ON PlaylistUsuario.id_musica = Musica.id_musica
ORDER BY Usuario.nome;

--8
SELECT Album.nome AS "Album",
Artista.nome AS "Artista",
Musica.nome AS "Musica do Album",
Album.categoria AS "Categoria do Album",
Album.data_criacao AS "Data Criacao"
FROM AlbumMusica
INNER JOIN Album
ON AlbumMusica.id_album = Album.id_album
INNER JOIN Musica
ON AlbumMusica.id_musica = Musica.id_musica
INNER JOIN Artista
ON Album.id_artista = Artista.id_artista
ORDER BY Album.nome;

--9
SELECT Artista.nome AS "Artista",
COUNT(*) AS "Quantidade Reproduzida"
FROM Reproducao
INNER JOIN Musica
ON Reproducao.id_musica = Musica.id_musica
INNER JOIN Artista
ON Musica.id_artista = Artista.id_artista
GROUP BY Artista.nome;

--10
SELECT Usuario.nome AS "Usuario",
Musica.nome AS "Musica Escutada",
data_reproducao AS "Data"
FROM Reproducao
INNER JOIN Musica
ON Reproducao.id_musica = Musica.id_musica
INNER JOIN Usuario
ON Reproducao.id_usuario = Usuario.id_usuario;
