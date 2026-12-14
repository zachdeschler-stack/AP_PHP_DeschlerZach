# APP_QCM : script SQL complet (SQL Server)

Ce fichier regroupe tout le script de la base de données APP_QCM, pour **SSMS (SQL Server Management Studio)** : la création des 16 tables, puis les données de test.

## Mode d'emploi

1. Copie le bloc de l'étape 1 dans une nouvelle requête SSMS, puis exécute-le avec F5. Le résultat doit afficher `16`.
2. Copie le bloc de l'étape 2 dans une nouvelle requête, puis exécute-le avec F5. Un tableau final donne le nombre de lignes par table.
3. Fais un clic droit sur *Bases de données* → *Actualiser* pour voir `APP_QCM` dans l'Explorateur d'objets.

Les deux scripts peuvent se relancer à volonté, mais ils **suppriment les données existantes**. Les lignes `GO` sont des séparateurs propres à SQL Server : garde-les dans SSMS.

## 1. Création de la base et des tables

```sql
-- =====================================================
-- Base APP_QCM (SQL Server) - script de creation
-- Re-executable : supprime les tables si elles existent, puis les recree
-- ATTENTION : les donnees des tables sont perdues a chaque execution
-- =====================================================

-- 1. Creation de la base si elle n'existe pas
USE master;
GO

IF DB_ID('APP_QCM') IS NULL
    CREATE DATABASE APP_QCM;
GO

USE APP_QCM;
GO

-- 2. Suppression des tables si elles existent
--    (ordre inverse des dependances : les tables liees d'abord)
DROP TABLE IF EXISTS choisir;
DROP TABLE IF EXISTS appartenir;
DROP TABLE IF EXISTS caracteriser;
DROP TABLE IF EXISTS compeser;
DROP TABLE IF EXISTS cibler;
DROP TABLE IF EXISTS passage;
DROP TABLE IF EXISTS QCM;
DROP TABLE IF EXISTS reponsePossible;
DROP TABLE IF EXISTS enseignement;
DROP TABLE IF EXISTS question;
DROP TABLE IF EXISTS role;
DROP TABLE IF EXISTS utilisateur;
DROP TABLE IF EXISTS classe;
DROP TABLE IF EXISTS matiere;
DROP TABLE IF EXISTS typeQuestion;
DROP TABLE IF EXISTS motCle;
GO

-- 3. Tables sans dependance
CREATE TABLE motCle(
   idMotCle VARCHAR(50),
   libelle  VARCHAR(50) NOT NULL,
   PRIMARY KEY(idMotCle)
);

CREATE TABLE typeQuestion(
   idType  VARCHAR(50),
   libelle VARCHAR(50) NOT NULL,
   PRIMARY KEY(idType)
);

CREATE TABLE matiere(
   idMatiere VARCHAR(50),
   libelle   VARCHAR(50) NOT NULL,
   PRIMARY KEY(idMatiere)
);

CREATE TABLE classe(
   idCLasse VARCHAR(50),
   libelle  VARCHAR(50) NOT NULL,
   année    DATE NOT NULL,
   PRIMARY KEY(idCLasse)
);

CREATE TABLE utilisateur(
   idUtilisateur VARCHAR(50),
   nom           VARCHAR(50)  NOT NULL,
   prenom        VARCHAR(50)  NOT NULL,
   email         VARCHAR(100) NOT NULL UNIQUE,
   mdp           VARCHAR(255) NOT NULL,   -- 255 : assez long pour un mot de passe hache
   PRIMARY KEY(idUtilisateur)
);
GO

-- 4. Tables dependantes
CREATE TABLE role(
   idRole        VARCHAR(50),
   role          VARCHAR(50) NOT NULL,
   idUtilisateur VARCHAR(50) NOT NULL,
   PRIMARY KEY(idRole),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur)
);

CREATE TABLE question(
   idQuestion  VARCHAR(50),
   enoncer     VARCHAR(MAX) NOT NULL,
   correction  VARCHAR(MAX) NOT NULL,
   commentaire VARCHAR(MAX) NOT NULL,
   idType      VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idQuestion),
   FOREIGN KEY(idType) REFERENCES typeQuestion(idType)
);

CREATE TABLE enseignement(
   idEnsgeignement VARCHAR(50),
   idUtilisateur   VARCHAR(50) NOT NULL,
   idCLasse        VARCHAR(50) NOT NULL,
   idMatiere       VARCHAR(50) NOT NULL,
   PRIMARY KEY(idEnsgeignement),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur),
   FOREIGN KEY(idCLasse)      REFERENCES classe(idCLasse),
   FOREIGN KEY(idMatiere)     REFERENCES matiere(idMatiere)
);

CREATE TABLE reponsePossible(
   idReponse     VARCHAR(50),
   libelle       VARCHAR(255) NOT NULL,
   estCorecte    BIT         NOT NULL,   -- 1 = reponse juste
   estFausse     BIT         NOT NULL,   -- 1 = reponse fausse
   ordreAttendue TINYINT     NULL,       -- position attendue (questions a ordonner)
   idQuestion    VARCHAR(50) NOT NULL,
   PRIMARY KEY(idReponse),
   FOREIGN KEY(idQuestion) REFERENCES question(idQuestion)
);

CREATE TABLE QCM(
   idQCM           VARCHAR(50),
   titre           VARCHAR(100) NOT NULL,
   dateDebut       DATE         NOT NULL,
   dateFin         DATE         NOT NULL,
   nbQuestion      TINYINT      NOT NULL,
   idEnsgeignement VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idQCM),
   FOREIGN KEY(idEnsgeignement) REFERENCES enseignement(idEnsgeignement),
   CHECK (dateFin >= dateDebut)
);

CREATE TABLE passage(
   idPassage      VARCHAR(50),
   dateValidation DATE         NULL,     -- vide tant que le passage n'est pas valide
   note           DECIMAL(5,2) NULL,     -- vide tant que le passage n'est pas note
   idUtilisateur  VARCHAR(50)  NOT NULL,
   idQCM          VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idPassage),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur),
   FOREIGN KEY(idQCM)         REFERENCES QCM(idQCM)
);
GO

-- 5. Tables d'association
CREATE TABLE cibler(
   idQCM    VARCHAR(50),
   idMotCle VARCHAR(50),
   PRIMARY KEY(idQCM, idMotCle),
   FOREIGN KEY(idQCM)    REFERENCES QCM(idQCM),
   FOREIGN KEY(idMotCle) REFERENCES motCle(idMotCle)
);

CREATE TABLE compeser(
   idQCM      VARCHAR(50),
   idQuestion VARCHAR(50),
   PRIMARY KEY(idQCM, idQuestion),
   FOREIGN KEY(idQCM)      REFERENCES QCM(idQCM),
   FOREIGN KEY(idQuestion) REFERENCES question(idQuestion)
);

CREATE TABLE caracteriser(
   idMotCle   VARCHAR(50),
   idQuestion VARCHAR(50),
   PRIMARY KEY(idMotCle, idQuestion),
   FOREIGN KEY(idMotCle)   REFERENCES motCle(idMotCle),
   FOREIGN KEY(idQuestion) REFERENCES question(idQuestion)
);

CREATE TABLE appartenir(
   idCLasse      VARCHAR(50),
   idUtilisateur VARCHAR(50),
   PRIMARY KEY(idCLasse, idUtilisateur),
   FOREIGN KEY(idCLasse)      REFERENCES classe(idCLasse),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur)
);

CREATE TABLE choisir(
   idReponse VARCHAR(50),
   idPassage VARCHAR(50),
   PRIMARY KEY(idReponse, idPassage),
   FOREIGN KEY(idReponse) REFERENCES reponsePossible(idReponse),
   FOREIGN KEY(idPassage) REFERENCES passage(idPassage)
);
GO

-- 6. Verification : doit afficher 16
SELECT COUNT(*) AS nb_tables_creees FROM sys.tables;
GO
```

## 2. Données de test

À lancer **après** l'étape 1. Les mots de passe `test123` sont en clair, pour les tests seulement.

```sql
-- =====================================================
-- Donnees de test APP_QCM (SQL Server) - version 2
-- A lancer APRES creation_APP_QCM.sql (les tables doivent exister)
-- Re-executable : vide d'abord les tables, puis les remplit
-- ATTENTION : les donnees existantes sont supprimees
-- =====================================================

USE APP_QCM;
GO

-- 1. Vidage des tables (tables liees d'abord)
DELETE FROM choisir;
DELETE FROM appartenir;
DELETE FROM caracteriser;
DELETE FROM compeser;
DELETE FROM cibler;
DELETE FROM passage;
DELETE FROM QCM;
DELETE FROM reponsePossible;
DELETE FROM enseignement;
DELETE FROM question;
DELETE FROM role;
DELETE FROM utilisateur;
DELETE FROM classe;
DELETE FROM matiere;
DELETE FROM typeQuestion;
DELETE FROM motCle;
GO

-- 2. Tables sans dependance
INSERT INTO motCle (idMotCle, libelle) VALUES
('MC1', 'SQL'),
('MC2', 'PHP'),
('MC3', 'Securite'),
('MC4', 'Reseau'),
('MC5', 'HTML'),
('MC6', 'MVC');

INSERT INTO typeQuestion (idType, libelle) VALUES
('T1', 'Choix unique'),
('T2', 'Choix multiple'),
('T3', 'Remise en ordre');

INSERT INTO matiere (idMatiere, libelle) VALUES
('M1', 'Base de donnees'),
('M2', 'Developpement web'),
('M3', 'Cybersecurite'),
('M4', 'Reseaux');

INSERT INTO classe (idCLasse, libelle, année) VALUES
('C1', 'BTS SIO 1', '2026-09-01'),
('C2', 'BTS SIO 2 SLAM', '2026-09-01'),
('C3', 'BTS SIO 2 SISR', '2026-09-01');

-- Mots de passe fictifs en clair, uniquement pour les tests
INSERT INTO utilisateur (idUtilisateur, nom, prenom, email, mdp) VALUES
('U1', 'Martin',  'Claire', 'claire.martin@example.com',  'test123'),
('U2', 'Bernard', 'Paul',   'paul.bernard@example.com',   'test123'),
('U3', 'Admin',   'Alex',   'admin@example.com',          'test123'),
('U4', 'Petit',   'Lucas',  'lucas.petit@example.com',    'test123'),
('U5', 'Durand',  'Emma',   'emma.durand@example.com',    'test123'),
('U6', 'Moreau',  'Hugo',   'hugo.moreau@example.com',    'test123'),
('U7', 'Lambert', 'Lea',    'lea.lambert@example.com',    'test123'),
('U8', 'Roux',    'Nathan', 'nathan.roux@example.com',    'test123'),
('U9', 'Faure',   'Zoe',    'zoe.faure@example.com',      'test123');
GO

-- 3. Tables dependantes
INSERT INTO role (idRole, role, idUtilisateur) VALUES
('R1', 'professeur',     'U1'),
('R2', 'professeur',     'U2'),
('R3', 'administrateur', 'U3'),
('R4', 'etudiant',       'U4'),
('R5', 'etudiant',       'U5'),
('R6', 'etudiant',       'U6'),
('R7', 'etudiant',       'U7'),
('R8', 'etudiant',       'U8'),
('R9', 'etudiant',       'U9');

INSERT INTO question (idQuestion, enoncer, correction, commentaire, idType) VALUES
('Q1', 'Quelle commande SQL permet de lire des donnees ?',          'SELECT',                       'Bases du SQL',                         'T1'),
('Q2', 'Lesquelles de ces instructions sont des jointures ?',       'INNER JOIN et LEFT JOIN',      'Deux bonnes reponses',                 'T2'),
('Q3', 'Remettez dans l''ordre les clauses d''une requete SQL',     'SELECT, FROM, WHERE, ORDER BY', 'Ordre d''ecriture d''une requete',     'T3'),
('Q4', 'Quelle fonction PHP permet de hacher un mot de passe ?',    'password_hash',                'Ne jamais stocker un mot de passe en clair', 'T1'),
('Q5', 'Comment se proteger d''une injection SQL ?',                'Requetes preparees',           'Avec PDO ou MySQLi',                   'T1'),
('Q6', 'Lesquelles sont des balises HTML5 semantiques ?',           'header et section',            'Deux bonnes reponses',                 'T2'),
('Q7', 'Remettez dans l''ordre le traitement d''une requete en MVC', 'Requete, Controleur, Modele, Vue', 'Parcours d''une requete',             'T3'),
('Q8', 'Quel est le port par defaut du protocole HTTPS ?',          '443',                          'HTTP utilise le port 80',              'T1');

INSERT INTO enseignement (idEnsgeignement, idUtilisateur, idCLasse, idMatiere) VALUES
('E1', 'U1', 'C2', 'M1'),
('E2', 'U1', 'C2', 'M2'),
('E3', 'U2', 'C2', 'M3'),
('E4', 'U2', 'C3', 'M4');

-- ordreAttendue : NULL sauf pour les questions de remise en ordre
INSERT INTO reponsePossible (idReponse, libelle, estCorecte, estFausse, ordreAttendue, idQuestion) VALUES
('REP01', 'SELECT',                     1, 0, NULL, 'Q1'),
('REP02', 'UPDATE',                     0, 1, NULL, 'Q1'),
('REP03', 'DELETE',                     0, 1, NULL, 'Q1'),

('REP04', 'INNER JOIN',                 1, 0, NULL, 'Q2'),
('REP05', 'LEFT JOIN',                  1, 0, NULL, 'Q2'),
('REP06', 'GROUP BY',                   0, 1, NULL, 'Q2'),
('REP07', 'ORDER BY',                   0, 1, NULL, 'Q2'),

('REP08', 'SELECT',                     1, 0, 1,    'Q3'),
('REP09', 'FROM',                       1, 0, 2,    'Q3'),
('REP10', 'WHERE',                      1, 0, 3,    'Q3'),
('REP11', 'ORDER BY',                   1, 0, 4,    'Q3'),

('REP12', 'password_hash',              1, 0, NULL, 'Q4'),
('REP13', 'md5',                        0, 1, NULL, 'Q4'),
('REP14', 'base64_encode',              0, 1, NULL, 'Q4'),

('REP15', 'Requetes preparees',         1, 0, NULL, 'Q5'),
('REP16', 'Concatener les variables',   0, 1, NULL, 'Q5'),
('REP17', 'Desactiver les erreurs',     0, 1, NULL, 'Q5'),

('REP18', 'header',                     1, 0, NULL, 'Q6'),
('REP19', 'section',                    1, 0, NULL, 'Q6'),
('REP20', 'blink',                      0, 1, NULL, 'Q6'),
('REP21', 'font',                       0, 1, NULL, 'Q6'),

('REP22', 'Requete HTTP',               1, 0, 1,    'Q7'),
('REP23', 'Controleur',                 1, 0, 2,    'Q7'),
('REP24', 'Modele',                     1, 0, 3,    'Q7'),
('REP25', 'Vue',                        1, 0, 4,    'Q7'),

('REP26', '443',                        1, 0, NULL, 'Q8'),
('REP27', '80',                         0, 1, NULL, 'Q8'),
('REP28', '21',                         0, 1, NULL, 'Q8');

INSERT INTO QCM (idQCM, titre, dateDebut, dateFin, nbQuestion, idEnsgeignement) VALUES
('QCM1', 'Les bases du SQL',         '2026-12-01', '2026-12-15', 3, 'E1'),
('QCM2', 'Securite web',             '2026-12-05', '2026-12-20', 2, 'E3'),
('QCM3', 'HTML et architecture MVC', '2026-12-10', '2026-12-22', 2, 'E2'),
('QCM4', 'Reseaux : notions de base','2026-11-20', '2026-12-04', 1, 'E4');

-- Notes sur 20. Passage non valide : dateValidation et note a NULL
INSERT INTO passage (idPassage, dateValidation, note, idUtilisateur, idQCM) VALUES
('P1', '2026-12-02', 20.00, 'U4', 'QCM1'),
('P2', '2026-12-03', 13.33, 'U5', 'QCM1'),
('P3', '2026-12-04',  6.67, 'U6', 'QCM1'),
('P4', '2026-12-07', 10.00, 'U4', 'QCM2'),
('P5', '2026-12-08', 20.00, 'U5', 'QCM2'),
('P6', NULL,          NULL, 'U6', 'QCM2'),
('P7', '2026-12-02', 20.00, 'U8', 'QCM4'),
('P8', NULL,          NULL, 'U9', 'QCM4');
GO

-- 4. Tables d'association
INSERT INTO appartenir (idCLasse, idUtilisateur) VALUES
('C2', 'U4'), ('C2', 'U5'), ('C2', 'U6'), ('C2', 'U7'),
('C3', 'U8'), ('C3', 'U9');

INSERT INTO compeser (idQCM, idQuestion) VALUES
('QCM1', 'Q1'), ('QCM1', 'Q2'), ('QCM1', 'Q3'),
('QCM2', 'Q4'), ('QCM2', 'Q5'),
('QCM3', 'Q6'), ('QCM3', 'Q7'),
('QCM4', 'Q8');

INSERT INTO cibler (idQCM, idMotCle) VALUES
('QCM1', 'MC1'),
('QCM2', 'MC2'), ('QCM2', 'MC3'),
('QCM3', 'MC5'), ('QCM3', 'MC6'),
('QCM4', 'MC4');

INSERT INTO caracteriser (idMotCle, idQuestion) VALUES
('MC1', 'Q1'), ('MC1', 'Q2'), ('MC1', 'Q3'),
('MC2', 'Q4'), ('MC3', 'Q4'),
('MC1', 'Q5'), ('MC3', 'Q5'),
('MC5', 'Q6'),
('MC6', 'Q7'),
('MC4', 'Q8'), ('MC3', 'Q8');

-- Reponses cochees, coherentes avec les notes ci-dessus
INSERT INTO choisir (idReponse, idPassage) VALUES
-- P1 (20/20) : tout juste
('REP01', 'P1'), ('REP04', 'P1'), ('REP05', 'P1'),
('REP08', 'P1'), ('REP09', 'P1'), ('REP10', 'P1'), ('REP11', 'P1'),
-- P2 (13.33/20) : Q3 incomplete
('REP01', 'P2'), ('REP04', 'P2'), ('REP05', 'P2'),
('REP08', 'P2'), ('REP09', 'P2'),
-- P3 (6.67/20) : seule Q1 juste
('REP01', 'P3'), ('REP04', 'P3'), ('REP06', 'P3'), ('REP11', 'P3'),
-- P4 (10/20) : Q4 juste, Q5 fausse
('REP12', 'P4'), ('REP16', 'P4'),
-- P5 (20/20)
('REP12', 'P5'), ('REP15', 'P5'),
-- P6 : passage en cours, une seule reponse cochee
('REP12', 'P6'),
-- P7 (20/20)
('REP26', 'P7');
GO

-- 5. Verification : nombre de lignes par table
SELECT 'utilisateur' AS nom_table, COUNT(*) AS nb_lignes FROM utilisateur
UNION ALL SELECT 'role',            COUNT(*) FROM role
UNION ALL SELECT 'classe',          COUNT(*) FROM classe
UNION ALL SELECT 'matiere',         COUNT(*) FROM matiere
UNION ALL SELECT 'enseignement',    COUNT(*) FROM enseignement
UNION ALL SELECT 'QCM',             COUNT(*) FROM QCM
UNION ALL SELECT 'question',        COUNT(*) FROM question
UNION ALL SELECT 'reponsePossible', COUNT(*) FROM reponsePossible
UNION ALL SELECT 'passage',         COUNT(*) FROM passage
UNION ALL SELECT 'choisir',         COUNT(*) FROM choisir;
GO
```
