# Base de données APP_QCM

Base d'une plateforme de QCM en ligne.

**Légende** : PK = clé primaire, FK = clé étrangère. `VARCHAR(50)` = texte de 50 caractères maximum.

## Tables principales

### utilisateur
Les personnes qui utilisent la plateforme.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idUtilisateur | VARCHAR(50) | PK | Identifiant de l'utilisateur |
| nom | VARCHAR(50) | | Nom de famille |
| prenom | VARCHAR(50) | | Prénom |
| email | VARCHAR(50) | | Adresse e-mail |
| mdp | VARCHAR(50) | | Mot de passe |

### role
Le rôle d'un utilisateur (étudiant, professeur, administrateur).

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idRole | VARCHAR(50) | PK | Identifiant du rôle |
| role | VARCHAR(50) | | Nom du rôle |
| idUtilisateur | VARCHAR(50) | FK → utilisateur | Utilisateur concerné |

### classe
Les classes d'élèves.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idCLasse | VARCHAR(50) | PK | Identifiant de la classe |
| libelle | VARCHAR(50) | | Nom de la classe |
| année | DATE | | Année scolaire (date de début) |

### matiere
Les matières enseignées.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idMatiere | VARCHAR(50) | PK | Identifiant de la matière |
| libelle | VARCHAR(50) | | Nom de la matière |

### enseignement
Indique quel utilisateur enseigne quelle matière à quelle classe.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idEnsgeignement | VARCHAR(50) | PK | Identifiant de l'enseignement |
| idUtilisateur | VARCHAR(50) | FK → utilisateur | Professeur |
| idCLasse | VARCHAR(50) | FK → classe | Classe concernée |
| idMatiere | VARCHAR(50) | FK → matiere | Matière enseignée |

### QCM
Les questionnaires, rattachés à un enseignement.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idQCM | VARCHAR(50) | PK | Identifiant du QCM |
| titre | VARCHAR(50) | | Titre |
| dateDebut | DATE | | Date d'ouverture |
| dateFin | DATE | | Date de fermeture |
| nbQuestion | TINYINT | | Nombre de questions (0 à 255) |
| idEnsgeignement | VARCHAR(50) | FK → enseignement | Enseignement concerné |

### typeQuestion
Les formats de question (choix unique, choix multiple, remise en ordre).

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idType | VARCHAR(50) | PK | Identifiant du type |
| libelle | VARCHAR(50) | | Nom du type |

### question
Les questions, réutilisables dans plusieurs QCM.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idQuestion | VARCHAR(50) | PK | Identifiant de la question |
| enoncer | VARCHAR(50) | | Énoncé |
| correction | VARCHAR(50) | | Correction affichée |
| commentaire | VARCHAR(50) | | Explication ou remarque |
| idType | VARCHAR(50) | FK → typeQuestion | Format de la question |

### reponsePossible
Les réponses proposées pour chaque question.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idReponse | VARCHAR(50) | PK | Identifiant de la réponse |
| libelle | VARCHAR(50) | | Texte de la réponse |
| estCorecte | VARCHAR(50) | | 1 si la réponse est juste, sinon 0 |
| estFausse | VARCHAR(50) | | 1 si la réponse est fausse, sinon 0 |
| ordreAttendue | VARCHAR(50) | | Position attendue (0 si sans objet) |
| idQuestion | VARCHAR(50) | FK → question | Question concernée |

### passage
La tentative d'un étudiant sur un QCM.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idPassage | VARCHAR(50) | PK | Identifiant du passage |
| dateValidation | DATE | | Date de validation (vide si non terminé) |
| note | DECIMAL(15,2) | | Note obtenue (vide si non notée) |
| idUtilisateur | VARCHAR(50) | FK → utilisateur | Étudiant |
| idQCM | VARCHAR(50) | FK → QCM | QCM passé |

### motCle
Les mots-clés servant à classer les QCM et les questions.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idMotCle | VARCHAR(50) | PK | Identifiant du mot-clé |
| libelle | VARCHAR(50) | | Mot-clé |

## Tables d'association

Elles relient deux tables (relation plusieurs à plusieurs). Toutes leurs colonnes sont en `VARCHAR(50)`, et chacune est à la fois FK et partie de la PK.

| Table | Colonnes | Rôle |
|---|---|---|
| appartenir | idCLasse, idUtilisateur | Quels élèves sont dans quelle classe |
| compeser | idQCM, idQuestion | Quelles questions composent un QCM |
| cibler | idQCM, idMotCle | Quels mots-clés un QCM cible |
| caracteriser | idMotCle, idQuestion | Quels mots-clés décrivent une question |
| choisir | idReponse, idPassage | Quelles réponses ont été cochées lors d'un passage |
