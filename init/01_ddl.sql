CREATE DATABASE IF NOT EXISTS loyalty_platform;
USE loyalty_platform;

CREATE TABLE utilisateur (
  id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  mot_de_passe VARCHAR(255) NOT NULL,
  date_naissance DATE,
  sexe ENUM('M','F'),
  email VARCHAR(150) UNIQUE NOT NULL,
  telephone VARCHAR(20),
  date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE partenaire (
  id_partenaire INT AUTO_INCREMENT PRIMARY KEY,
  nom_etablissement VARCHAR(200) NOT NULL,
  mot_de_passe VARCHAR(255) NOT NULL,
  secteur_activite VARCHAR(100),
  adresse TEXT,
  email_contact VARCHAR(150) UNIQUE NOT NULL,
  statut_abonnement ENUM('ACTIF','SUSPENDU','EXPIRE') DEFAULT 'ACTIF',
  date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE type_abonnement (
  id_type_abonnement INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  id_partenaire INT NOT NULL,
  FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire) ON DELETE CASCADE
);

CREATE TABLE qr_code (
  id_qr INT AUTO_INCREMENT PRIMARY KEY,
  id_utilisateur INT NOT NULL,
  id_partenaire INT NOT NULL,
  code_chiffre VARCHAR(255) UNIQUE NOT NULL,
  etat ENUM('ACTIF','INACTIF') DEFAULT 'ACTIF',
  date_generation DATETIME DEFAULT CURRENT_TIMESTAMP,
  date_expiration DATETIME,
  FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
  FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire) ON DELETE CASCADE,
  UNIQUE KEY uq_qr (id_utilisateur, id_partenaire)
);

CREATE TABLE abonnement (
  id_abonnement INT AUTO_INCREMENT PRIMARY KEY,
  id_utilisateur INT NOT NULL,
  id_partenaire INT NOT NULL,
  id_type_abonnement INT NOT NULL,
  date_debut DATE NOT NULL,
  date_fin DATE NOT NULL,
  statut ENUM('ACTIF','EXPIRÉ','SUSPENDU') DEFAULT 'ACTIF',
  FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
  FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire) ON DELETE CASCADE,
  FOREIGN KEY (id_type_abonnement) REFERENCES type_abonnement(id_type_abonnement) ON DELETE CASCADE
);

CREATE TABLE session_pointage (
  id_session INT AUTO_INCREMENT PRIMARY KEY,
  id_qr INT NOT NULL,
  id_partenaire INT NOT NULL,
  action ENUM('ENTREE','PAUSE','SORTIE') NOT NULL,
  horodatage DATETIME DEFAULT CURRENT_TIMESTAMP,
  duree_visite INT DEFAULT NULL,
  FOREIGN KEY (id_qr) REFERENCES qr_code(id_qr) ON DELETE CASCADE,
  FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire) ON DELETE CASCADE
);

CREATE TABLE administrateur (
  id_admin INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  mot_de_passe VARCHAR(255) NOT NULL
);

CREATE INDEX idx_qr_utilisateur ON qr_code (id_utilisateur);
CREATE INDEX idx_qr_partenaire ON qr_code (id_partenaire);
CREATE INDEX idx_session_horodatage ON session_pointage (horodatage);
CREATE INDEX idx_session_partenaire ON session_pointage (id_partenaire);
CREATE INDEX idx_abonnement_statut ON abonnement (statut, date_fin);