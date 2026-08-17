USE loyalty_platform;

-- ⚠️ Prérequis : exécutez migration_titre_heures.sql AVANT ce fichier
-- (ajoute titre / heure_debut / heure_fin, rend date_debut/date_fin nullable).

-- ============================================================
-- Nettoyage (ordre inverse des dépendances FK) — rend ce script rejouable
-- ============================================================
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE avis;
TRUNCATE TABLE session_pointage;
TRUNCATE TABLE qr_code;
TRUNCATE TABLE inscription;
TRUNCATE TABLE abonnement;
TRUNCATE TABLE type_abonnement;
TRUNCATE TABLE code_reinitialisation;
TRUNCATE TABLE utilisateur;
TRUNCATE TABLE partenaire;
TRUNCATE TABLE administrateur;
TRUNCATE TABLE secteur_mode_defaut;
TRUNCATE TABLE code_reference;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- Données
-- ============================================================

INSERT INTO code_reference (ref_domaine, ref_abrev, ref_valeur, ref_description, ordre_tri) VALUES
  ('GENRE','H','Homme','Genre masculin',1),
  ('GENRE','F','Femme','Genre feminin',2),
  ('STATUT_INSCRIPTION','ACTIF','Actif','Inscription active',1),
  ('STATUT_INSCRIPTION','INACTIF','Inactif','Inscription inactive',2),
  ('STATUT_ABONNEMENT','ACTIF','Actif','Abonnement actif',1),
  ('STATUT_ABONNEMENT','EXPIRE','Expire','Abonnement expire',2),
  ('STATUT_ABONNEMENT', 'EN_ATTENTE', 'En attente', 'Abonnement en attente d''acceptation par l''utilisateur', 4),
  ('STATUT_ABONNEMENT', 'REFUSE',     'Refuse',      'Demande d''abonnement refusee par l''utilisateur',       5),
  ('STATUT_QR','ACTIF','Actif','QR code actif',1),
  ('STATUT_QR','INACTIF','Inactif','QR code inactif',2),
  ('ACTION_POINTAGE','ENTREE','Entree','Entree',1),
  ('ACTION_POINTAGE','PAUSE','Pause','Pause',2),
  ('ACTION_POINTAGE','SORTIE','Sortie','Sortie',3),
  ('STATUT_AVIS','PUBLIE','Publie','Avis visible sur le site',1),
  ('STATUT_AVIS','MASQUE','Masque','Avis cache/en attente de moderation',2),
  ('STATUT_AVIS','EN_ATTENTE','En attente','Avis en attente de moderation',3),
  ('SECTEUR_ACTIVITE', 'SALLE_DE_SPORT', 'Salle de sport', NULL, 1),
  ('SECTEUR_ACTIVITE', 'COWORKING', 'Coworking', NULL, 2),
  ('SECTEUR_ACTIVITE', 'CINEMA', 'Cinema', NULL, 3),
  ('SECTEUR_ACTIVITE', 'PARKING', 'Parking', NULL, 4),
  ('SECTEUR_ACTIVITE', 'HOTEL', 'Hotel', NULL, 5),
  ('SECTEUR_ACTIVITE', 'CENTRE_MASSAGE', 'Centre de massage', NULL, 6),
  ('SECTEUR_ACTIVITE', 'SPECTACLE_EVENT', 'Spectacle / Evenement', NULL, 7),
  ('SECTEUR_ACTIVITE', 'TRANSPORT', 'Transport public', NULL, 8),
  ('SECTEUR_ACTIVITE', 'BIBLIOTHEQUE', 'Bibliotheque', NULL, 9),
  ('SECTEUR_ACTIVITE', 'COACHING', 'Coaching', NULL, 10),
  ('SECTEUR_ACTIVITE', 'SOCIETE', 'Societe', NULL, 11),
  ('SECTEUR_ACTIVITE', 'FACULTE', 'Faculte', NULL, 12),
  ('SECTEUR_ACTIVITE', 'CONCERT', 'Concert', NULL, 13),
  ('SECTEUR_ACTIVITE', 'CONFRENCE', 'Conference', NULL, 14),
  ('SECTEUR_ACTIVITE', 'MUSEE', 'Musee', NULL, 15),
  ('SECTEUR_ACTIVITE', 'PARC', 'Parc', NULL, 16),
  ('SECTEUR_ACTIVITE', 'CLINIQUE', 'Clinique', NULL, 17),
  ('SECTEUR_ACTIVITE', 'CLUB_NATATION', 'Club de natation', NULL, 18),
  ('SECTEUR_ACTIVITE', 'SAISON_SPORTIVE', 'Saison sportive', NULL, 19),
  ('SECTEUR_ACTIVITE', 'BIBLIO_PUBLIQUE', 'Bibliotheque publique', NULL, 20),
  ('SECTEUR_ACTIVITE', 'AUTRE', 'Autre', NULL , 21),
  ('MODE_PARTENAIRE' , 'ACCES_CONTINU', 'Acces continu',     NULL, 22),
  ('MODE_PARTENAIRE' , 'BILLET_UNIQUE', 'Billet unique',     NULL, 23),
  ('MODE_PARTENAIRE' , 'CARNET_CREDITS','Carnet / credits',  NULL, 24),
  ('MODE_PARTENAIRE' , 'HORODATE',      'Horodate',          NULL, 25),
  ('MODE_PARTENAIRE' , 'ABONNEMENT',    'Abonnement',        NULL, 26);
INSERT INTO secteur_mode_defaut (id_secteur_activite, id_mode_defaut) VALUES
  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='SALLE_DE_SPORT'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ACCES_CONTINU')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='COWORKING'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ACCES_CONTINU')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CINEMA'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='BILLET_UNIQUE')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='PARKING'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='HORODATE')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='HOTEL'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='HORODATE')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CENTRE_MASSAGE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ABONNEMENT')), 

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='SPECTACLE_EVENT'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='HORODATE')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='TRANSPORT'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ABONNEMENT')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='BIBLIOTHEQUE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ABONNEMENT')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='COACHING'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='CARNET_CREDITS')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='SOCIETE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ACCES_CONTINU')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='FACULTE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ACCES_CONTINU')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='MUSEE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='CARNET_CREDITS')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CONFRENCE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='CARNET_CREDITS')),

  ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CONCERT'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='CARNET_CREDITS')),

   ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='BIBLIO_PUBLIQUE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ABONNEMENT')),

    ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='SAISON_SPORTIVE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ABONNEMENT')),

    ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CLUB_NATATION'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ABONNEMENT')), 

   ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CLINIQUE'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='HORODATE')),

    ((SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='PARC'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='BILLET_UNIQUE'));
    
  
INSERT INTO partenaire (nom_etablissement, mot_de_passe,  adresse, email_contact, num_telephone, logo , id_secteur_activite, id_mode) VALUES
  ('Mimers', SHA2('Partenaire@1!', 256), 'route bouzayen', 'mimers@gmail.com', '22444446', 'mimers.png', 
  (SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='SALLE_DE_SPORT'),
   (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='ACCES_CONTINU')),
  ('Pathe',  SHA2('Partenaire@2!', 256), 'mall of sousse', 'pathe@gmail.com', '22444445', 'pathe.png',
   (SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CINEMA'),
    (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_PARTENAIRE' AND ref_abrev='BILLET_UNIQUE'));

INSERT INTO utilisateur (nom, prenom, mot_de_passe, date_naissance, id_genre, email, telephone) VALUES
  ('Abdelkefi', 'Emna', SHA2('Utili@1!', 256), '1995-03-14',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='GENRE' AND ref_abrev='F'),
    'emna@mail.tn', '22111111'),
  ('Meselmeni', 'Farah', SHA2('Utili@2!', 256), '2003-07-22',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='GENRE' AND ref_abrev='F'),
    'farah@mail.tn', '22222222'),
  ('Mezghani', 'Nour', SHA2('Utili@3!', 256), '2000-11-05',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='GENRE' AND ref_abrev='F'),
    'nour@mail.tn', '22333333'),
  ('Lahyeni', 'Mohamed', SHA2('Utili@4!', 256), '1988-01-30',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='GENRE' AND ref_abrev='H'),
    'mohamed@mail.tn', '22444444');

-- ------------------------------------------------------------
-- type_abonnement : Mimers (accès continu, formules d'abonnement salle)
-- + Pathé (billet unique, catégories de séance cinéma)
-- ------------------------------------------------------------
INSERT INTO type_abonnement (id_partenaire, nom) VALUES
  (1, 'Mensuel'),
  (1, 'Trimestriel'),
  (2, 'Seance standard'),
  (2, 'Seance VIP');

-- ------------------------------------------------------------
-- abonnement
-- Mimers (ACCES_CONTINU) : pas de titre, pas de dates, pas d'heures.
-- Pathé (BILLET_UNIQUE)  : titre = nom du film, dates+heures = la séance.
-- ------------------------------------------------------------
INSERT INTO abonnement
  (id_partenaire, id_type_abonnement, titre, date_debut, date_fin, heure_debut, heure_fin,
   id_statut_abonnement, prix, description, nb_utilisations_max)
VALUES
  -- Mimers : accès continu, aucune date/heure/titre
  (1, 1, NULL, NULL, NULL, NULL, NULL,
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    170, 'Abonnement mensuel Mimers', NULL),
  (1, 2, NULL, NULL, NULL, NULL, NULL,
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    70, 'Abonnement trimestriel Mimers', NULL),
  (1, 2, NULL, NULL, NULL, NULL, NULL,
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    200, 'Abonnement mensuel actif', NULL),
  (1, 1, NULL, NULL, NULL, NULL, NULL,
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    70, 'Abonnement trimestriel Mimers', NULL),

  -- Pathé : billet unique, titre du film + créneau de la séance
  (2, 3, 'Dune : Deuxieme Partie', '2026-07-20', '2026-07-20', '18:30:00', '21:00:00',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    18, 'Seance standard - salle 3', NULL),
  (2, 4, 'Dune : Deuxieme Partie', '2026-07-20', '2026-07-20', '21:30:00', '23:59:00',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    28, 'Seance VIP - fauteuils inclinables', NULL),
  (2, 3, 'Le Roi Lion', '2026-07-15', '2026-07-15', '10:00:00', '11:45:00',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='EXPIRE'),
    15, 'Seance matinale famille', NULL);

-- ↓ inscription maintenant après abonnement
INSERT INTO inscription (id_utilisateur, id_partenaire, id_abonnement, id_statut_inscription) VALUES
  (1, 1, 1, (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_INSCRIPTION' AND ref_abrev='INACTIF')),
  (2, 1, 2, (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_INSCRIPTION' AND ref_abrev='ACTIF'));

INSERT INTO qr_code (id_utilisateur, id_partenaire, code_chiffre, id_etat, date_expiration) VALUES
  (1, 1, 'QR_U1P1_ACTIF',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_QR' AND ref_abrev='ACTIF'),
    '2026-08-01'),
  (2, 1, 'QR_U2P1_ACTIF',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_QR' AND ref_abrev='ACTIF'),
    '2026-09-15'),
  (3, 2, 'QR_U3P2_EXPIRE',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_QR' AND ref_abrev='ACTIF'),
    '2026-05-01'),
  (4, 1, 'QR_U4P1_INACTIF',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_QR' AND ref_abrev='INACTIF'),
    '2026-12-31'),
  (1, 2, 'QR_U1P2_ACTIF_PERMANENT',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_QR' AND ref_abrev='ACTIF'),
    NULL);

INSERT INTO session_pointage (id_qr, id_partenaire, date_visite, heure_entree, heure_sortie) VALUES
  (1, 1, '2026-07-08', '08:00:00', '10:30:00'),
  (2, 1, '2026-07-08', '09:00:00', '10:00:00'),
  (3, 2, '2026-07-08', '14:00:00', '16:30:00');

INSERT INTO administrateur (nom, email, mot_de_passe) VALUES
  ('Admin', 'admin@gmail.com', SHA2('Admin@2026!', 256));

INSERT INTO avis (id_partenaire, note, commentaire, id_statut_avis) VALUES
  (1, 5, 'Une application intuitive et rapide, exactement ce dont j''avais besoin.',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_AVIS' AND ref_abrev='PUBLIE')),
  (1, 5, 'Rien à redire, tout fonctionne parfaitement du premier coup.',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_AVIS' AND ref_abrev='PUBLIE')),
  (1, 5, 'Simplifie vraiment mes journees, je recommande sans hesiter.',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_AVIS' AND ref_abrev='PUBLIE')),
  (1, 4, 'Une experience agreable et des fonctionnalites bien pensees.',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_AVIS' AND ref_abrev='PUBLIE')),
  (1, 5, 'Le suivi est clair et l''interface est tres agreable a utiliser.',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_AVIS' AND ref_abrev='PUBLIE')),
  (1, 5, 'Un support reactif et une application fiable au quotidien.',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_AVIS' AND ref_abrev='PUBLIE'));