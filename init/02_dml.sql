USE loyalty_platform;

INSERT INTO code_reference (ref_domaine, ref_abrev, ref_valeur, ref_description, ordre_tri) VALUES
  ('GENRE','H','Homme','Genre masculin',1),
  ('GENRE','F','Femme','Genre feminin',2),
  ('STATUT_INSCRIPTION','ACTIF','Actif','Inscription active',1),
  ('STATUT_INSCRIPTION','INACTIF','Inactif','Inscription inactive',2),
  ('STATUT_ABONNEMENT','ACTIF','Actif','Abonnement actif',1),
  ('STATUT_ABONNEMENT','EXPIRE','Expire','Abonnement expire',2),
  ('STATUT_ABONNEMENT','SUSPENDU','Suspendu','Abonnement suspendu temporairement',3),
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
  ('STATUT_AVIS','REFUSE','Refuse','Avis refuse par un administrateur',4),
  ('SECTEUR_ACTIVITE','SALLE_SPORT','Salle de sport','Salle de sport',1),
  ('SECTEUR_ACTIVITE','COWORKING','Coworking','Espace de coworking',2),
  ('SECTEUR_ACTIVITE','CINEMA','Cinema','Cinema',3),
  ('SECTEUR_ACTIVITE','CONCERT_CONFERENCE','Concert / Conference','Concert ou conference',4),
  ('SECTEUR_ACTIVITE','MUSEE_PARC','Musee / Parc','Musee ou parc a theme',5),
  ('SECTEUR_ACTIVITE','COACHING','Coaching','Seances de coaching',6),
  ('SECTEUR_ACTIVITE','CAFE_RESTAURANT','Cafe / Restaurant','Cafe ou restaurant',7),
  ('SECTEUR_ACTIVITE','PARKING','Parking','Parking',8),
  ('SECTEUR_ACTIVITE','HOTEL','Hotel','Hotel',9),
  ('SECTEUR_ACTIVITE','CLINIQUE','Clinique','Clinique ou centre de massage',10),
  ('SECTEUR_ACTIVITE','EVENT_SOIREE','Event / Soiree','Evenement ou soiree',11),
  ('SECTEUR_ACTIVITE','TRANSPORT','Transport public','Transport en commun',12),
  ('SECTEUR_ACTIVITE','BIBLIOTHEQUE','Bibliotheque','Bibliotheque publique',13),
  ('SECTEUR_ACTIVITE','CLUB_SPORTIF','Club / equipe sportive','Club ou equipe sportive',14),
  ('SECTEUR_ACTIVITE','AUTRE','Autre','Autre secteur',15),
  ('MODE_POINTAGE','ACCES_CONTINU','Acces continu','Entree, sortie et pause autorisees',1),
  ('MODE_POINTAGE','BILLET_UNIQUE','Billet unique','Une seule entree, pas de sortie ni pause',2),
  ('MODE_POINTAGE','CARNET_CREDITS','Carnet / credits','Entrees repetees et limitees, pas de sortie ni pause',3),
  ('MODE_POINTAGE','HORODATE','Horodate','Entree et sortie, pas de pause',4),
  ('MODE_POINTAGE','ABONNEMENT_ILLIMITE','Abonnement illimite','Entrees repetees et illimitees pendant la validite',5);

INSERT INTO partenaire (nom_etablissement, mot_de_passe, id_secteur_activite, id_mode_pointage, adresse, email_contact, num_telephone, logo) VALUES
  ('Mimers', SHA2('Partenaire@1!', 256),
    (SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='SALLE_SPORT'),
    (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_POINTAGE' AND ref_abrev='ACCES_CONTINU'),
    'route bouzayen', 'mimers@gmail.com', '22444446', 'mimers.png'),
  ('Pathe',  SHA2('Partenaire@2!', 256),
    (SELECT id_ref FROM code_reference WHERE ref_domaine='SECTEUR_ACTIVITE' AND ref_abrev='CINEMA'),
    (SELECT id_ref FROM code_reference WHERE ref_domaine='MODE_POINTAGE' AND ref_abrev='BILLET_UNIQUE'),
    'mall of sousse', 'pathe@gmail.com', '22444445', 'pathe.png');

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

-- ↓ type_abonnement et abonnement AVANT inscription (elle en dépend)
INSERT INTO type_abonnement (id_partenaire, nom) VALUES
  (1, 'Mensuel'),      
  (1, 'Trimestriel'),  
  (2, 'Mensuel'),     
  (2, 'Trimestriel');  

INSERT INTO abonnement (id_partenaire, id_type_abonnement, date_debut, date_fin, id_statut_abonnement, prix, description) VALUES
  (1, 2, '2026-07-01', '2026-10-01',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    170, 'Abonnement trimestriel Mimers - juillet 2026'),
  (1, 1, '2026-07-15', '2026-08-15',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    75, 'Abonnement mensuel Mimers - offre speciale juillet'),
  (1, 1, '2026-03-01', '2026-04-01',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='EXPIRE'),
    70, 'Abonnement mensuel Mimers - mars 2026 (expire)'),
  (1, 2, '2025-10-01', '2026-01-01',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='EXPIRE'),
    170, 'Abonnement trimestriel Mimers - fin 2025 (expire)'),
  (1, 1, '2026-06-01', '2026-07-01',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='SUSPENDU'),
    70, 'Abonnement mensuel Mimers - suspendu temporairement'),
  (2, 3, '2026-07-01', '2026-08-01',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='ACTIF'),
    50, 'Abonnement mensuel Pathe - juillet 2026'),
  (2, 4, '2026-01-01', '2026-04-01',
    (SELECT id_ref FROM code_reference WHERE ref_domaine='STATUT_ABONNEMENT' AND ref_abrev='EXPIRE'),
    130, 'Abonnement trimestriel Pathe - expire');

-- ↓ inscription maintenant après abonnement
-- id_abonnement 1 et 2 correspondent toujours au partenaire 1 (Mimers) dans la nouvelle liste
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

-- Corrige : id_qr 3 (QR_U3P2_EXPIRE) appartient au partenaire 2 (Pathe), pas au partenaire 1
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