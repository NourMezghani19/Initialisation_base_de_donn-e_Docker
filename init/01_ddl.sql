-- ============================================================
-- loyalty_platform : schéma corrigé
-- - remplace les ENUM par la table générique code_reference
-- - inscription déplacée après abonnement (elle en dépend)
-- - abonnement : titre / heure_debut / heure_fin ajoutés,
--   date_debut/date_fin nullable (Accès continu n'a ni titre, ni dates, ni heures)
-- ============================================================

CREATE DATABASE IF NOT EXISTS loyalty_platform;
USE loyalty_platform;

-- ------------------------------------------------------------
-- Table de référence générique (remplace tous les ENUM)
-- ------------------------------------------------------------
CREATE TABLE code_reference (
  id_ref          INT AUTO_INCREMENT PRIMARY KEY,
  ref_domaine     VARCHAR(50)  NOT NULL,
  ref_abrev       VARCHAR(50)  NOT NULL,
  ref_valeur      VARCHAR(250) NOT NULL,
  ref_description VARCHAR(250),
  ordre_tri       INT,
  UNIQUE KEY uq_code_reference (ref_domaine, ref_abrev)
);

CREATE TABLE secteur_mode_defaut (
  id_secteur_activite INT PRIMARY KEY,
  id_mode_defaut      INT NOT NULL,
  FOREIGN KEY (id_secteur_activite) REFERENCES code_reference(id_ref),
  FOREIGN KEY (id_mode_defaut)      REFERENCES code_reference(id_ref)
);

CREATE TABLE administrateur (
  id_admin      INT AUTO_INCREMENT PRIMARY KEY,
  nom           VARCHAR(100) NOT NULL,
  email         VARCHAR(150) UNIQUE NOT NULL,
  mot_de_passe  VARCHAR(255) NOT NULL
);

CREATE TABLE partenaire (
  id_partenaire      INT AUTO_INCREMENT PRIMARY KEY,
  nom_etablissement  VARCHAR(200) NOT NULL,
  mot_de_passe       VARCHAR(255) NOT NULL,
  adresse            TEXT,
  email_contact      VARCHAR(150) UNIQUE NOT NULL,
  date_creation      DATETIME DEFAULT CURRENT_TIMESTAMP,
  logo               VARCHAR(255),
  num_telephone      VARCHAR(20) UNIQUE NOT NULL,
  id_secteur_activite INT NOT NULL,
  id_mode            INT NOT NULL,
  FOREIGN KEY (id_secteur_activite) REFERENCES code_reference(id_ref),
  FOREIGN KEY (id_mode) REFERENCES code_reference(id_ref)
);

CREATE TABLE utilisateur (
  id_utilisateur   INT AUTO_INCREMENT PRIMARY KEY,
  nom              VARCHAR(100) NOT NULL,
  prenom           VARCHAR(100) NOT NULL,
  mot_de_passe     VARCHAR(255) NOT NULL,
  date_naissance   DATE,
  id_genre         INT,
  email            VARCHAR(150) UNIQUE NOT NULL,
  telephone        VARCHAR(20) UNIQUE NOT NULL,
  date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_genre) REFERENCES code_reference(id_ref) ON DELETE SET NULL
);

CREATE TABLE code_reinitialisation (
  id                INT AUTO_INCREMENT PRIMARY KEY,
  email             VARCHAR(150) NOT NULL,
  code              VARCHAR(6)   NOT NULL,
  date_creation     DATETIME     NOT NULL,
  date_expiration   DATETIME     NOT NULL,
  utilise           BOOLEAN      NOT NULL DEFAULT FALSE
);

-- ------------------------------------------------------------
-- type_abonnement et abonnement AVANT inscription (dépendance)
-- ------------------------------------------------------------
CREATE TABLE type_abonnement (
  id_type_abonnement INT AUTO_INCREMENT PRIMARY KEY,
  nom                VARCHAR(100) NOT NULL,
  id_partenaire      INT NOT NULL,
  duree_jours        INT NULL,
  nb_fois INT NULL,
  FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire) ON DELETE CASCADE
);

-- Abonnement (offre proposée par le partenaire) :
-- - Accès continu       : titre/dates/heures = NULL, seulement prix + description.
-- - Billet unique        : titre + date_debut=date_fin + heure_debut/heure_fin (un événement).
-- - Carnet/crédits       : titre + dates + heures + nb_utilisations_max.
-- - Horodaté / Abonnement: titre + dates + heures (période classique).
CREATE TABLE abonnement (
  id_abonnement        INT AUTO_INCREMENT PRIMARY KEY,
  id_partenaire        INT NOT NULL,
  id_type_abonnement   INT NOT NULL,
  titre                VARCHAR(255) NULL,
  date_debut           DATE NULL,
  date_fin             DATE NULL,
  heure_debut          TIME NULL,
  heure_fin            TIME NULL,
  id_statut_abonnement INT NULL,
  prix                 FLOAT,
  description          VARCHAR(255),
  nb_utilisations_max  INT NULL,
  est_modele           BOOLEAN NOT NULL DEFAULT TRUE,
  FOREIGN KEY (id_partenaire)      REFERENCES partenaire(id_partenaire)           ON DELETE CASCADE,
  FOREIGN KEY (id_type_abonnement) REFERENCES type_abonnement(id_type_abonnement) ON DELETE CASCADE,
  FOREIGN KEY (id_statut_abonnement) REFERENCES code_reference(id_ref)            ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- inscription : maintenant après abonnement, elle peut la référencer
-- ------------------------------------------------------------
CREATE TABLE inscription (
  id_inscription        INT AUTO_INCREMENT PRIMARY KEY,
  id_utilisateur        INT NOT NULL,
  id_partenaire         INT NOT NULL,
  id_abonnement         INT NULL,
  date_inscription      DATETIME DEFAULT CURRENT_TIMESTAMP,
  id_statut_inscription INT NOT NULL,
  FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
  FOREIGN KEY (id_partenaire)  REFERENCES partenaire(id_partenaire)   ON DELETE CASCADE,
  FOREIGN KEY (id_abonnement)  REFERENCES abonnement(id_abonnement)   ON DELETE RESTRICT,
  FOREIGN KEY (id_statut_inscription) REFERENCES code_reference(id_ref) ON DELETE RESTRICT
);

CREATE TABLE qr_code (
  id_qr            INT AUTO_INCREMENT PRIMARY KEY,
  id_utilisateur   INT NOT NULL,
  id_partenaire    INT NOT NULL,
  code_chiffre     VARCHAR(255) UNIQUE NOT NULL,
  id_etat          INT NOT NULL,
  date_generation  DATETIME DEFAULT CURRENT_TIMESTAMP,
  date_expiration  DATETIME,
  id_inscription INT NULL,
  CONSTRAINT fk_qrcode_inscription
    FOREIGN KEY (id_inscription) REFERENCES inscription(id_inscription)
    ON DELETE SET NULL,
  FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
  FOREIGN KEY (id_partenaire)  REFERENCES partenaire(id_partenaire)   ON DELETE CASCADE,
  FOREIGN KEY (id_etat)        REFERENCES code_reference(id_ref)      ON DELETE RESTRICT,
  UNIQUE KEY uq_qr (id_utilisateur, id_partenaire)
);

CREATE TABLE session_pointage (
  id_session    INT AUTO_INCREMENT PRIMARY KEY,
  id_qr         INT NOT NULL,
  id_partenaire INT NOT NULL,
  date_visite   DATE NOT NULL,
  heure_entree  TIME NOT NULL,
  heure_sortie  TIME DEFAULT NULL,
  FOREIGN KEY (id_qr)         REFERENCES qr_code(id_qr) ON DELETE CASCADE,
  FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire) ON DELETE CASCADE
);

CREATE TABLE avis (
  id_avis         INT AUTO_INCREMENT PRIMARY KEY,
  id_partenaire   INT NOT NULL,
  note            TINYINT NOT NULL,
  commentaire     TEXT NOT NULL,
  id_statut_avis  INT NOT NULL,
  date_avis       DATETIME DEFAULT CURRENT_TIMESTAMP,
  CHECK (note BETWEEN 1 AND 5),
  FOREIGN KEY (id_partenaire)  REFERENCES partenaire(id_partenaire)   ON DELETE CASCADE,
  FOREIGN KEY (id_statut_avis) REFERENCES code_reference(id_ref)      ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- Index
-- ------------------------------------------------------------
CREATE INDEX idx_session_partenaire  ON session_pointage (id_partenaire);
CREATE INDEX idx_qr_utilisateur      ON qr_code (id_utilisateur);
CREATE INDEX idx_qr_partenaire       ON qr_code (id_partenaire);
CREATE INDEX idx_code_reinit_email   ON code_reinitialisation (email, utilise);
CREATE INDEX idx_abonnement_statut   ON abonnement (id_statut_abonnement, date_fin);
CREATE INDEX idx_inscription_statut  ON inscription (id_statut_inscription);
CREATE INDEX idx_avis_statut         ON avis (id_statut_avis);
CREATE INDEX idx_avis_partenaire     ON avis (id_partenaire);