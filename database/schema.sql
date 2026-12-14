
USE master;
GO

IF DB_ID('APP_QCM') IS NULL
    CREATE DATABASE APP_QCM;
GO

USE APP_QCM;
GO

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
