-- Base de données du projet QCM

-- pour l'instant juste des donnée inserer dedans

USE APP_QCM;
GO

-- Jeu de test (a executer une seule fois, sur des tables vides)

INSERT INTO motCle (idMotCle, libelle) VALUES
('MC1', 'SQL'),
('MC2', 'PHP'),
('MC3', 'Securite'),
('MC4', 'Reseau');

INSERT INTO typeQuestion (idType, libelle) VALUES
('T1', 'Choix unique'),
('T2', 'Choix multiple'),
('T3', 'Remise en ordre');

INSERT INTO matiere (idMatiere, libelle) VALUES
('M1', 'Base de donnees'),
('M2', 'Developpement web'),
('M3', 'Cybersecurite');

-- classe : idCLasse, libelle, annee
INSERT INTO classe VALUES
('C1', 'BTS SIO 1', '2026-09-01'),
('C2', 'BTS SIO 2 SLAM', '2026-09-01');

-- Mots de passe fictifs en clair, uniquement pour les tests
INSERT INTO utilisateur (idUtilisateur, nom, prenom, email, mdp) VALUES
('U1', 'Martin', 'Claire', 'claire.martin@example.com', 'test123'),
('U2', 'Bernard', 'Paul', 'paul.bernard@example.com', 'test123'),
('U3', 'Petit', 'Lucas', 'lucas.petit@example.com', 'test123'),
('U4', 'Durand', 'Emma', 'emma.durand@example.com', 'test123'),
('U5', 'Moreau', 'Hugo', 'hugo.moreau@example.com', 'test123'),
('U6', 'Admin', 'Alex', 'admin@example.com', 'test123');

INSERT INTO role (idRole, role, idUtilisateur) VALUES
('R1', 'professeur', 'U1'),
('R2', 'professeur', 'U2'),
('R3', 'etudiant', 'U3'),
('R4', 'etudiant', 'U4'),
('R5', 'etudiant', 'U5'),
('R6', 'administrateur', 'U6');

INSERT INTO question (idQuestion, enoncer, correction, commentaire, idType) VALUES
('Q1', 'Quelle commande lit des donnees ?', 'SELECT', 'Bases du SQL', 'T1'),
('Q2', 'Lesquelles sont des jointures ?', 'INNER et LEFT', 'Deux reponses', 'T2'),
('Q3', 'Ordonnez les clauses SQL', 'SELECT, FROM, WHERE', 'Ordre d''ecriture', 'T3'),
('Q4', 'Quelle fonction hache un mot de passe ?', 'password_hash', 'Securite PHP', 'T1'),
('Q5', 'Comment eviter une injection SQL ?', 'Requetes preparees', 'Avec PDO', 'T1');

INSERT INTO reponsePossible (idReponse, libelle, estCorecte, estFausse, ordreAttendue, idQuestion) VALUES
('REP01', 'SELECT', '1', '0', '0', 'Q1'),
('REP02', 'UPDATE', '0', '1', '0', 'Q1'),
('REP03', 'DELETE', '0', '1', '0', 'Q1'),
('REP04', 'INNER JOIN', '1', '0', '0', 'Q2'),
('REP05', 'LEFT JOIN', '1', '0', '0', 'Q2'),
('REP06', 'GROUP BY', '0', '1', '0', 'Q2'),
('REP07', 'SELECT', '1', '0', '1', 'Q3'),
('REP08', 'FROM', '1', '0', '2', 'Q3'),
('REP09', 'WHERE', '1', '0', '3', 'Q3'),
('REP10', 'password_hash', '1', '0', '0', 'Q4'),
('REP11', 'md5', '0', '1', '0', 'Q4'),
('REP12', 'Requetes preparees', '1', '0', '0', 'Q5'),
('REP13', 'Concatener les variables', '0', '1', '0', 'Q5');

INSERT INTO enseignement (idEnsgeignement, idUtilisateur, idCLasse, idMatiere) VALUES
('E1', 'U1', 'C2', 'M1'),
('E2', 'U2', 'C2', 'M3');

INSERT INTO QCM (idQCM, titre, dateDebut, dateFin, nbQuestion, idEnsgeignement) VALUES
('QCM1', 'Les bases du SQL', '2026-12-01', '2026-12-15', 3, 'E1'),
('QCM2', 'Securite web', '2026-12-05', '2026-12-20', 2, 'E2');

-- U5 n'a pas encore valide son passage (date et note a NULL)
INSERT INTO passage (idPassage, dateValidation, note, idUtilisateur, idQCM) VALUES
('P1', '2026-12-02', 20.00, 'U3', 'QCM1'),
('P2', '2026-12-03', 13.33, 'U4', 'QCM1'),
('P3', '2026-12-07', 10.00, 'U3', 'QCM2'),
('P4', NULL, NULL, 'U5', 'QCM2');

INSERT INTO cibler (idQCM, idMotCle) VALUES
('QCM1', 'MC1'),
('QCM2', 'MC2'),
('QCM2', 'MC3');

INSERT INTO compeser (idQCM, idQuestion) VALUES
('QCM1', 'Q1'),
('QCM1', 'Q2'),
('QCM1', 'Q3'),
('QCM2', 'Q4'),
('QCM2', 'Q5');

INSERT INTO caracteriser (idMotCle, idQuestion) VALUES
('MC1', 'Q1'),
('MC1', 'Q2'),
('MC1', 'Q3'),
('MC2', 'Q4'),
('MC3', 'Q4'),
('MC1', 'Q5'),
('MC3', 'Q5');

INSERT INTO appartenir (idCLasse, idUtilisateur) VALUES
('C2', 'U3'),
('C2', 'U4'),
('C2', 'U5');

INSERT INTO choisir (idReponse, idPassage) VALUES
('REP01', 'P1'), ('REP04', 'P1'), ('REP05', 'P1'),
('REP07', 'P1'), ('REP08', 'P1'), ('REP09', 'P1'),
('REP01', 'P2'), ('REP04', 'P2'), ('REP06', 'P2'),
('REP07', 'P2'), ('REP08', 'P2'), ('REP09', 'P2'),
('REP10', 'P3'), ('REP13', 'P3');
GO
