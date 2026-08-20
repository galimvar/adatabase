-- Active: 1787040604651@@127.0.0.1@5400@adatabase
CREATE TYPE modepaiement AS ENUM ('espèces', 'CB', 'chèque');
CREATE TYPE statut AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');

CREATE TYPE categorie AS ENUM ('mobilier', 'électroménager', 'livres', 'vaisselle', 'textile', 'jouets', 'bricolage');

CREATE TYPE etat AS ENUM ('bon état', 'à réparer', 'hors services');

CREATE TABLE IF NOT EXISTS competence (
    id_competence INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_competence VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS personne(
    id_personne INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_personne VARCHAR(50) NOT NULL,
    prenom_personne VARCHAR(50) NOT NULL,
    tel_personne VARCHAR(12) NOT NULL,
    mail_personne VARCHAR(50) NOT NULL,
    statut_adhesion BOOLEAN DEFAULT false
);

CREATE TABLE IF NOT EXISTS benevole(
    id_benevole INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_entree DATE NOT NULL,
    disponibilite BOOLEAN NOT NULL,
    id_personne INT NOT NULL REFERENCES personne(id_personne)
);

CREATE TABLE IF NOT EXISTS atelier (
    id_atelier INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_atelier VARCHAR(50) NOT NULL,
    date_atelier DATE NOT NULL,
    duree_atelier FLOAT NOT NULL,
    nbplace SMALLINT NOT NULL,
    id_benevole INT NOT NULL REFERENCES benevole(id_benevole)
);

CREATE TABLE IF NOT EXISTS vente (
    id_vente INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_vente DATE NOT NULL,
    mode_paiement modepaiement NOT NULL,
    id_personne INT NOT NULL REFERENCES personne(id_personne)
);


CREATE TABLE IF NOT EXISTS depot (
    id_depot INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_don DATE NOT NULL,
    lieux_don VARCHAR(50),
    id_personne INT NOT NULL REFERENCES personne(id_personne)
);

CREATE TABLE IF NOT EXISTS categories(
    id_categorie INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_categorie VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS objet (
    numero_objet INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_objet VARCHAR(50) NOT NULL,
    etat_arrive etat NOT NULL,
    poids_objet INT NOT NULL,
    statut_objet statut NOT NULL DEFAULT('arrivé'),
    prix_objet INT,
    date_mise_en_rayon DATE,
    prix_vente INT,
    id_depot INT NOT NULL REFERENCES depot(id_depot),
    id_vente INT REFERENCES vente(id_vente),
    id_categorie INT NOT NULL REFERENCES categories(id_categorie)
);

CREATE TABLE IF NOT EXISTS maitriser (
    id_competence INT NOT NULL REFERENCES competence(id_competence),
    id_benevole INT NOT NULL REFERENCES benevole(id_benevole)
);

CREATE TABLE IF NOT EXISTS reparer(
    numero_objet INT NOT NULL REFERENCES objet(numero_objet),
    id_benevole INT NOT NULL REFERENCES benevole (id_benevole),
    debut_reparation TIMESTAMP NOT NULL,
    fin_reparation TIMESTAMP,
    resultat_reparation BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS participer (
    id_atelier INT NOT NULL REFERENCES atelier(id_atelier),
    id_personne INT NOT NULL REFERENCES personne (id_personne),
    date_inscription DATE NOT NULL,
    present BOOLEAN
);

