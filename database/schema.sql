-- Base de données du projet QCM
CREATE DATABASE APP_QCM

CREATE TABLE motCle(
   idMotCle VARCHAR(50) ,
   libelle VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idMotCle)
);

CREATE TABLE typeQuestion(
   idType VARCHAR(50) ,
   libelle VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idType)
);

CREATE TABLE matiere(
   idMatiere VARCHAR(50) ,
   libelle VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idMatiere)
);

CREATE TABLE classe(
   idCLasse VARCHAR(50) ,
   libelle VARCHAR(50)  NOT NULL,
   année DATE NOT NULL,
   PRIMARY KEY(idCLasse)
);

CREATE TABLE utilisateur(
   idUtilisateur VARCHAR(50) ,
   nom VARCHAR(50)  NOT NULL,
   prenom VARCHAR(50)  NOT NULL,
   email VARCHAR(50)  NOT NULL,
   mdp VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idUtilisateur)
);

CREATE TABLE role(
   idRole VARCHAR(50) ,
   role VARCHAR(50)  NOT NULL,
   idUtilisateur VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idRole),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur)
);

CREATE TABLE question(
   idQuestion VARCHAR(50) ,
   enoncer VARCHAR(50)  NOT NULL,
   correction VARCHAR(50)  NOT NULL,
   commentaire VARCHAR(50)  NOT NULL,
   idType VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idQuestion),
   FOREIGN KEY(idType) REFERENCES typeQuestion(idType)
);

CREATE TABLE enseignement(
   idEnsgeignement VARCHAR(50) ,
   idUtilisateur VARCHAR(50)  NOT NULL,
   idCLasse VARCHAR(50)  NOT NULL,
   idMatiere VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idEnsgeignement),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur),
   FOREIGN KEY(idCLasse) REFERENCES classe(idCLasse),
   FOREIGN KEY(idMatiere) REFERENCES matiere(idMatiere)
);

CREATE TABLE reponsePossible(
   idReponse VARCHAR(50) ,
   libelle VARCHAR(50)  NOT NULL,
   estCorecte VARCHAR(50)  NOT NULL,
   estFausse VARCHAR(50)  NOT NULL,
   ordreAttendue VARCHAR(50)  NOT NULL,
   idQuestion VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idReponse),
   FOREIGN KEY(idQuestion) REFERENCES question(idQuestion)
);

CREATE TABLE QCM(
   idQCM VARCHAR(50) ,
   titre VARCHAR(50)  NOT NULL,
   dateDebut DATE NOT NULL,
   dateFin DATE NOT NULL,
   nbQuestion TINYINT NOT NULL,
   idEnsgeignement VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idQCM),
   FOREIGN KEY(idEnsgeignement) REFERENCES enseignement(idEnsgeignement)
);

CREATE TABLE passage(
   idPassage VARCHAR(50) ,
   dateValidation DATE,
   note DECIMAL(15,2)  ,
   idUtilisateur VARCHAR(50)  NOT NULL,
   idQCM VARCHAR(50)  NOT NULL,
   PRIMARY KEY(idPassage),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur),
   FOREIGN KEY(idQCM) REFERENCES QCM(idQCM)
);

CREATE TABLE cibler(
   idQCM VARCHAR(50) ,
   idMotCle VARCHAR(50) ,
   PRIMARY KEY(idQCM, idMotCle),
   FOREIGN KEY(idQCM) REFERENCES QCM(idQCM),
   FOREIGN KEY(idMotCle) REFERENCES motCle(idMotCle)
);

CREATE TABLE compeser(
   idQCM VARCHAR(50) ,
   idQuestion VARCHAR(50) ,
   PRIMARY KEY(idQCM, idQuestion),
   FOREIGN KEY(idQCM) REFERENCES QCM(idQCM),
   FOREIGN KEY(idQuestion) REFERENCES question(idQuestion)
);

CREATE TABLE caracteriser(
   idMotCle VARCHAR(50) ,
   idQuestion VARCHAR(50) ,
   PRIMARY KEY(idMotCle, idQuestion),
   FOREIGN KEY(idMotCle) REFERENCES motCle(idMotCle),
   FOREIGN KEY(idQuestion) REFERENCES question(idQuestion)
);

CREATE TABLE appartenir(
   idCLasse VARCHAR(50) ,
   idUtilisateur VARCHAR(50) ,
   PRIMARY KEY(idCLasse, idUtilisateur),
   FOREIGN KEY(idCLasse) REFERENCES classe(idCLasse),
   FOREIGN KEY(idUtilisateur) REFERENCES utilisateur(idUtilisateur)
);

CREATE TABLE choisir(
   idReponse VARCHAR(50) ,
   idPassage VARCHAR(50) ,
   PRIMARY KEY(idReponse, idPassage),
   FOREIGN KEY(idReponse) REFERENCES reponsePossible(idReponse),
   FOREIGN KEY(idPassage) REFERENCES passage(idPassage)
);
