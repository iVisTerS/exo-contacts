
DROP DATABASE IF EXISTS exo_contacts;
CREATE DATABASE exo_contacts;
USE exo_contacts;

CREATE TABLE pays (
    iso_3 VARCHAR(3) PRIMARY KEY,
    nom VARCHAR(70) NOT NULL,
    iso_2 VARCHAR(2) UNIQUE NOT NULL,
    nationalite VARCHAR(70) NOT NULL
);

CREATE TABLE contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(70) NOT NULL,
    prenom VARCHAR(70) NOT NULL,
    date_de_naissance DATE,
    sexe VARCHAR(10),
    adresse VARCHAR(255),
    cp VARCHAR(10),
    ville VARCHAR(70),
    pays_iso_3 VARCHAR(3),
    FOREIGN KEY (pays_iso_3) REFERENCES pays(iso_3)
);

CREATE TABLE telephone (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contact INT NOT NULL,
    numero VARCHAR(20) NOT NULL,
    type VARCHAR(20),
    FOREIGN KEY (id_contact) REFERENCES contacts(id)
);

INSERT INTO pays VALUES
('FRA','France','FR','Française'),
('ESP','Espagne','ES','Espagnole'),
('ITA','Italie','IT','Italienne'),
('DEU','Allemagne','DE','Allemande'),
('USA','États-Unis','US','Américaine'),
('CAN','Canada','CA','Canadienne'),
('BRA','Brésil','BR','Brésilienne'),
('CHN','Chine','CN','Chinoise'),
('JPN','Japon','JP','Japonaise'),
('AUS','Australie','AU','Australienne');

INSERT INTO contacts (nom, prenom, date_de_naissance, sexe, adresse, cp, ville, pays_iso_3) VALUES
('Martin','Luc','1990-02-10','M','12 rue A','75001','Paris','FRA'),
('Garcia','Ana','1988-05-20','F','45 calle B','28001','Madrid','ESP'),
('Rossi','Marco','1992-09-12','M','Via C 10','00100','Rome','ITA'),
('Müller','Sophie','1995-01-02','F','Straße D 5','10115','Berlin','DEU'),
('Smith','John','1980-07-07','M','12 Main St','10001','NYC','USA'),
('Lavigne','Claire','2000-11-11','F','23 Rue E','H3A1A1','Montreal','CAN'),
('Silva','Pedro','1993-03-03','M','Rua F 22','01000','São Paulo','BRA'),
('Li','Mei','1998-12-12','F','Hu Rd 99','20000','Shanghai','CHN'),
('Tanaka','Yuki','1997-04-04','F','Sakura 3','15000','Tokyo','JPN'),
('Miller','Chris','1985-08-08','M','George St 50','2000','Sydney','AUS');

INSERT INTO telephone (id_contact, numero, type) VALUES
(1,'0601020304','mobile'),
(1,'0145789654','fixe'),
(2,'612345678','mobile'),
(3,'33445566','mobile'),
(4,'55667788','mobile'),
(5,'9998887777','mobile'),
(6,'55443322','mobile'),
(7,'11223344','mobile'),
(8,'77889900','mobile'),
(9,'44556677','mobile');
