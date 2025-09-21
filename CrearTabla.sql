-- =============================
-- CREACIÓN DE TABLAS SPOTIALPES
-- =============================

-- 1. Tabla de géneros musicales
CREATE TABLE Generos (
    Id          NUMBER PRIMARY KEY,
    Nombre      VARCHAR2(100) NOT NULL
);

-- 2. Tipos de medio (formatos de archivo)
CREATE TABLE Tipos_medio (
    Id          NUMBER PRIMARY KEY,
    Nombre      VARCHAR2(100) NOT NULL
);

-- 3. Artistas
CREATE TABLE Artistas (
    Id          NUMBER PRIMARY KEY,
    Nombre      VARCHAR2(200) NOT NULL
);

-- 4. Álbumes
CREATE TABLE Albumes (
    Id          NUMBER PRIMARY KEY,
    Titulo      VARCHAR2(200) NOT NULL,
    Artista_id  NUMBER NOT NULL,
    CONSTRAINT fk_album_artista FOREIGN KEY (Artista_id)
        REFERENCES Artistas(Id)
);

-- 5. Canciones
CREATE TABLE Canciones (
    Id              NUMBER PRIMARY KEY,
    Nombre          VARCHAR2(200) NOT NULL,
    Album_id        NUMBER,
    Medio_id        NUMBER NOT NULL,
    Genero_id       NUMBER,
    Compositor      VARCHAR2(200),
    Milisegundos    NUMBER NOT NULL,
    Bytes           NUMBER,
    Precio_unitario NUMBER(5,2) NOT NULL,
    CONSTRAINT fk_cancion_album FOREIGN KEY (Album_id)
        REFERENCES Albumes(Id),
    CONSTRAINT fk_cancion_medio FOREIGN KEY (Medio_id)
        REFERENCES Tipos_medio(Id),
    CONSTRAINT fk_cancion_genero FOREIGN KEY (Genero_id)
        REFERENCES Generos(Id)
);

-- 6. Listas de reproducción
CREATE TABLE Listas_reproduccion (
    Id          NUMBER PRIMARY KEY,
    Nombre      VARCHAR2(200) NOT NULL
);

-- 7. Relación N:M entre listas y canciones
CREATE TABLE Canciones_lista (
    Lista_id    NUMBER NOT NULL,
    Cancion_id  NUMBER NOT NULL,
    CONSTRAINT pk_canciones_lista PRIMARY KEY (Lista_id, Cancion_id),
    CONSTRAINT fk_lista FOREIGN KEY (Lista_id)
        REFERENCES Listas_reproduccion(Id),
    CONSTRAINT fk_cancion FOREIGN KEY (Cancion_id)
        REFERENCES Canciones(Id)
);

