  CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE Artist_Genres (
    artist_id INTEGER REFERENCES Artists(artist_id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES Genres(genre_id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);


CREATE TABLE Albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER
);

CREATE TABLE Album_Artists (
    album_id INTEGER REFERENCES Albums(album_id) ON DELETE CASCADE,
    artist_id INTEGER REFERENCES Artists(artist_id) ON DELETE CASCADE,
    PRIMARY KEY (album_id, artist_id) 
);


CREATE TABLE Tracks (
    track_id SERIAL PRIMARY KEY,
    album_id INTEGER NOT NULL REFERENCES Albums(album_id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    duration INTEGER NOT NULL 
);


CREATE TABLE Compilations (
    compilation_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER NOT NULL
);

CREATE TABLE Compilation_Tracks (
    compilation_id INTEGER REFERENCES Compilations(compilation_id) ON DELETE CASCADE,
    track_id INTEGER REFERENCES Tracks(track_id) ON DELETE CASCADE,
    PRIMARY KEY (compilation_id, track_id) 
);


