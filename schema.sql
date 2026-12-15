DROP DATABASE médiathèque;

create database médiathèque;

use médiathèque;

CREATE TABLE Adherents (
	ID_adherent INT primary key ,
    nom_adherent varchar(50) not null,
    prenom_adherent varchar(50),
    email varchar(100) unique,
    telephone varchar(10),
    date_inscription date not null ,
    status enum ("active","suspendu") default "active" not null

);


CREATE TABLE Ouvrages (
	ID_ouvrage INT primary key,
    titre  Varchar (100),
    auteur   Varchar (50),
    ISBN Varchar (50),
    annee_publier YEAR,
    NB_exemplaire  INT
);


CREATE TABLE Prets (
	ID_pret INT primary key ,
    date_sortie DATE NOT NULL,
    date_retour_prevue Date NOT NULL ,
    date_retour_reelle  Date NOT NULL,
    ID_adherent INT not null,
    ID_ouvrage INT NOT NULL,
    foreign key (ID_adherent) references Adherents(ID_adherent) on delete restrict,
    FOREIGN KEY (ID_ouvrage) references Ouvrages(ID_ouvrage) 
)  ;




CREATE TABLE Categories (
	ID_category INT primary key ,
    libelle  Varchar (50),
    description TEXT
);

CREATE TABLE Ouvrage_categories(
	ID_category INT NOT NULL ,
    ID_ouvrage INT NOT NULL ,
	foreign key (ID_category) references Categories(ID_category) on delete cascade,
    foreign key (ID_ouvrage) references Ouvrages(ID_ouvrage) on delete cascade
);