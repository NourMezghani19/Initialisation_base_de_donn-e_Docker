USE loyalty_platform;

INSERT INTO partenaire (nom_etablissement, mot_de_passe, secteur_activite, adresse, email_contact) VALUES
  ('Mimers', SHA2('Partenaire@1!', 256), 'Salle de sport', 'route bouzayen', 'mimers@gmail.com'),
  ('Pathe',  SHA2('Partenaire@2!', 256), 'Cinema', 'mall of sousse', 'pathe@gmail.com');

INSERT INTO utilisateur (nom, prenom, mot_de_passe, date_naissance, sexe, email, telephone) VALUES
  ('Abdelkefi', 'Emna',   SHA2('Utili@1!', 256), '1995-03-14', 'F', 'emna@mail.tn',    '22111111'),
  ('Meselmeni', 'Farah',  SHA2('Utili@2!', 256), '2003-07-22', 'F', 'farah@mail.tn',   '22222222'),
  ('Mezghani',  'Nour',   SHA2('Utili@3!', 256), '2000-11-05', 'F', 'nour@mail.tn',    '22333333'),
  ('Lahyeni',   'Mohamed',SHA2('Utili@4!', 256), '1988-01-30', 'M', 'mohamed@mail.tn', '22444444');

INSERT INTO type_abonnement (id_partenaire, nom) VALUES
  (1, 'Mensuel'),
  (1, 'Trimestriel');

INSERT INTO abonnement (id_utilisateur, id_partenaire, id_type_abonnement, date_debut, date_fin, statut) VALUES
  (1, 1, 1, '2026-06-01', '2026-07-01', 'ACTIF'),
  (2, 1, 2, '2026-04-01', '2026-07-01', 'ACTIF'),
  (3, 1, 1, '2026-04-01', '2026-05-01', 'EXPIRÉ');

INSERT INTO qr_code (id_utilisateur, id_partenaire, code_chiffre, etat, date_expiration) VALUES
  (1, 1, 'QR_U1P1_ACTIF',   'ACTIF',   '2026-07-01'),
  (2, 1, 'QR_U2P1_ACTIF',   'ACTIF',   '2026-07-01'),
  (3, 2, 'QR_U3P2_INACTIF', 'INACTIF', '2026-05-01');

INSERT INTO session_pointage (id_qr, id_partenaire, action, horodatage, duree_visite) VALUES
  (1, 1, 'ENTREE', '2026-02-10 08:00:00', NULL),
  (1, 1, 'PAUSE',  '2026-03-10 09:30:00', NULL),
  (1, 1, 'SORTIE', '2026-05-10 10:45:00', 105),
  (2, 1, 'ENTREE', '2026-05-10 09:00:00', NULL),
  (2, 1, 'SORTIE', '2026-05-10 10:00:00', 60),
  (3, 1, 'ENTREE', '2026-05-11 14:00:00', NULL),
  (3, 1, 'SORTIE', '2026-05-11 16:30:00', 150);

INSERT INTO administrateur (nom, email, mot_de_passe) VALUES
  ('Admin', 'admin@gmail.com', SHA2('Admin@2026!', 256));