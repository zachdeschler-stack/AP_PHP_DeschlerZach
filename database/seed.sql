# Base APP_QCM : structure et contenu

Plateforme de QCM en ligne (SQL Server). Les professeurs créent des QCM pour leurs classes, les étudiants les passent et obtiennent une note.

Ce document décrit **chaque table** (son rôle et ses colonnes) puis **ce qu'elle contient** une fois `insert_APP_QCM_v2.sql` exécuté.

**Légende** : PK = clé primaire, FK = clé étrangère, `NULL` = valeur facultative.

## Lecture rapide des données

| Qui | Quoi |
|---|---|
| **Claire Martin** (prof, U1) | Enseigne Base de données (`E1`) et Développement web (`E2`) à la classe SLAM |
| **Paul Bernard** (prof, U2) | Enseigne Cybersécurité à la classe SLAM (`E3`) et Réseaux à la classe SISR (`E4`) |
| **Alex Admin** (U3) | Administrateur, sans classe |
| **SLAM** (C2) | 4 étudiants : Lucas, Emma, Hugo, Léa |
| **SISR** (C3) | 2 étudiants : Nathan, Zoé |
| **4 QCM** | SQL, Sécurité web, HTML et MVC, Réseaux (celui-ci est déjà terminé) |
| **8 passages** | 6 validés et notés, 2 non validés |

## 1. Personnes

### utilisateur
Toutes les personnes qui se connectent : étudiants, professeurs, administrateurs.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idUtilisateur | VARCHAR(50) | PK | Identifiant |
| nom | VARCHAR(50) | | Nom de famille |
| prenom | VARCHAR(50) | | Prénom |
| email | VARCHAR(100) | UNIQUE | Adresse e-mail, unique |
| mdp | VARCHAR(255) | | Mot de passe (à stocker haché avec `password_hash()`) |

**Contenu : 9 lignes** (mot de passe `test123` pour tous, en clair, pour les tests seulement)

| idUtilisateur | nom | prenom | email |
|---|---|---|---|
| U1 | Martin | Claire | claire.martin@example.com |
| U2 | Bernard | Paul | paul.bernard@example.com |
| U3 | Admin | Alex | admin@example.com |
| U4 | Petit | Lucas | lucas.petit@example.com |
| U5 | Durand | Emma | emma.durand@example.com |
| U6 | Moreau | Hugo | hugo.moreau@example.com |
| U7 | Lambert | Lea | lea.lambert@example.com |
| U8 | Roux | Nathan | nathan.roux@example.com |
| U9 | Faure | Zoe | zoe.faure@example.com |

### role
Le rôle d'un utilisateur.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idRole | VARCHAR(50) | PK | Identifiant |
| role | VARCHAR(50) | | `etudiant`, `professeur` ou `administrateur` |
| idUtilisateur | VARCHAR(50) | FK → utilisateur | Utilisateur concerné |

**Contenu : 9 lignes**

| idRole | role | idUtilisateur |
|---|---|---|
| R1 | professeur | U1 |
| R2 | professeur | U2 |
| R3 | administrateur | U3 |
| R4 | etudiant | U4 |
| R5 | etudiant | U5 |
| R6 | etudiant | U6 |
| R7 | etudiant | U7 |
| R8 | etudiant | U8 |
| R9 | etudiant | U9 |

### classe
Les classes d'élèves.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idCLasse | VARCHAR(50) | PK | Identifiant |
| libelle | VARCHAR(50) | | Nom de la classe |
| année | DATE | | Début de l'année scolaire |

**Contenu : 3 lignes**

| idCLasse | libelle | année |
|---|---|---|
| C1 | BTS SIO 1 | 2026-09-01 |
| C2 | BTS SIO 2 SLAM | 2026-09-01 |
| C3 | BTS SIO 2 SISR | 2026-09-01 |

### appartenir *(association)*
Quels étudiants sont dans quelle classe. PK composée des deux colonnes, chacune FK vers `classe` et `utilisateur`.

**Contenu : 6 lignes**

| idCLasse | idUtilisateur |
|---|---|
| C2 | U4 (Lucas) |
| C2 | U5 (Emma) |
| C2 | U6 (Hugo) |
| C2 | U7 (Léa) |
| C3 | U8 (Nathan) |
| C3 | U9 (Zoé) |

La classe `C1` n'a aucun étudiant pour l'instant.

## 2. Enseignement

### matiere
Les matières enseignées.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idMatiere | VARCHAR(50) | PK | Identifiant |
| libelle | VARCHAR(50) | | Nom de la matière |

**Contenu : 4 lignes**

| idMatiere | libelle |
|---|---|
| M1 | Base de donnees |
| M2 | Developpement web |
| M3 | Cybersecurite |
| M4 | Reseaux |

### enseignement
Quel professeur enseigne quelle matière à quelle classe. Chaque QCM est rattaché à un enseignement, ce qui détermine quelle classe peut le passer.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idEnsgeignement | VARCHAR(50) | PK | Identifiant |
| idUtilisateur | VARCHAR(50) | FK → utilisateur | Professeur |
| idCLasse | VARCHAR(50) | FK → classe | Classe |
| idMatiere | VARCHAR(50) | FK → matiere | Matière |

**Contenu : 4 lignes**

| idEnsgeignement | Professeur | Classe | Matière |
|---|---|---|---|
| E1 | U1 (Martin) | C2 (SLAM) | M1 (Base de données) |
| E2 | U1 (Martin) | C2 (SLAM) | M2 (Développement web) |
| E3 | U2 (Bernard) | C2 (SLAM) | M3 (Cybersécurité) |
| E4 | U2 (Bernard) | C3 (SISR) | M4 (Réseaux) |

## 3. QCM et questions

### QCM
Les questionnaires.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idQCM | VARCHAR(50) | PK | Identifiant |
| titre | VARCHAR(100) | | Titre |
| dateDebut | DATE | | Date d'ouverture |
| dateFin | DATE | | Date de fermeture (contrôle : `dateFin >= dateDebut`) |
| nbQuestion | TINYINT | | Nombre de questions (0 à 255) |
| idEnsgeignement | VARCHAR(50) | FK → enseignement | Enseignement concerné |

**Contenu : 4 lignes**

| idQCM | titre | dateDebut | dateFin | nbQuestion | idEnsgeignement |
|---|---|---|---|---|---|
| QCM1 | Les bases du SQL | 2026-12-01 | 2026-12-15 | 3 | E1 |
| QCM2 | Securite web | 2026-12-05 | 2026-12-20 | 2 | E3 |
| QCM3 | HTML et architecture MVC | 2026-12-10 | 2026-12-22 | 2 | E2 |
| QCM4 | Reseaux : notions de base | 2026-11-20 | 2026-12-04 | 1 | E4 |

### typeQuestion
Les formats de question.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idType | VARCHAR(50) | PK | Identifiant |
| libelle | VARCHAR(50) | | Nom du type |

**Contenu : 3 lignes**

| idType | libelle |
|---|---|
| T1 | Choix unique |
| T2 | Choix multiple |
| T3 | Remise en ordre |

### question
Les questions, réutilisables dans plusieurs QCM.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idQuestion | VARCHAR(50) | PK | Identifiant |
| enoncer | VARCHAR(MAX) | | Énoncé (texte long possible) |
| correction | VARCHAR(MAX) | | Correction affichée à l'étudiant |
| commentaire | VARCHAR(MAX) | | Explication ou remarque |
| idType | VARCHAR(50) | FK → typeQuestion | Format de la question |

**Contenu : 8 lignes**

| idQuestion | Énoncé | Correction | Type |
|---|---|---|---|
| Q1 | Quelle commande SQL permet de lire des données ? | SELECT | T1 |
| Q2 | Lesquelles de ces instructions sont des jointures ? | INNER JOIN et LEFT JOIN | T2 |
| Q3 | Remettez dans l'ordre les clauses d'une requête SQL | SELECT, FROM, WHERE, ORDER BY | T3 |
| Q4 | Quelle fonction PHP permet de hacher un mot de passe ? | password_hash | T1 |
| Q5 | Comment se protéger d'une injection SQL ? | Requêtes préparées | T1 |
| Q6 | Lesquelles sont des balises HTML5 sémantiques ? | header et section | T2 |
| Q7 | Remettez dans l'ordre le traitement d'une requête en MVC | Requête, Contrôleur, Modèle, Vue | T3 |
| Q8 | Quel est le port par défaut du protocole HTTPS ? | 443 | T1 |

(Dans la base, les textes sont écrits sans accents. La colonne `commentaire` contient une courte remarque pour chaque question.)

### reponsePossible
Les réponses proposées pour chaque question.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idReponse | VARCHAR(50) | PK | Identifiant |
| libelle | VARCHAR(255) | | Texte de la réponse |
| estCorecte | BIT | | `1` si la réponse est juste, sinon `0` |
| estFausse | BIT | | `1` si la réponse est fausse, sinon `0` (toujours l'inverse de `estCorecte` ici) |
| ordreAttendue | TINYINT | NULL | Position attendue, uniquement pour les questions de remise en ordre ; `NULL` sinon |
| idQuestion | VARCHAR(50) | FK → question | Question concernée |

**Contenu : 28 lignes**

| Question | idReponse | libelle | estCorecte | ordreAttendue |
|---|---|---|---|---|
| Q1 | REP01 | SELECT | 1 | NULL |
| Q1 | REP02 | UPDATE | 0 | NULL |
| Q1 | REP03 | DELETE | 0 | NULL |
| Q2 | REP04 | INNER JOIN | 1 | NULL |
| Q2 | REP05 | LEFT JOIN | 1 | NULL |
| Q2 | REP06 | GROUP BY | 0 | NULL |
| Q2 | REP07 | ORDER BY | 0 | NULL |
| Q3 | REP08 | SELECT | 1 | 1 |
| Q3 | REP09 | FROM | 1 | 2 |
| Q3 | REP10 | WHERE | 1 | 3 |
| Q3 | REP11 | ORDER BY | 1 | 4 |
| Q4 | REP12 | password_hash | 1 | NULL |
| Q4 | REP13 | md5 | 0 | NULL |
| Q4 | REP14 | base64_encode | 0 | NULL |
| Q5 | REP15 | Requetes preparees | 1 | NULL |
| Q5 | REP16 | Concatener les variables | 0 | NULL |
| Q5 | REP17 | Desactiver les erreurs | 0 | NULL |
| Q6 | REP18 | header | 1 | NULL |
| Q6 | REP19 | section | 1 | NULL |
| Q6 | REP20 | blink | 0 | NULL |
| Q6 | REP21 | font | 0 | NULL |
| Q7 | REP22 | Requete HTTP | 1 | 1 |
| Q7 | REP23 | Controleur | 1 | 2 |
| Q7 | REP24 | Modele | 1 | 3 |
| Q7 | REP25 | Vue | 1 | 4 |
| Q8 | REP26 | 443 | 1 | NULL |
| Q8 | REP27 | 80 | 0 | NULL |
| Q8 | REP28 | 21 | 0 | NULL |

### compeser *(association)*
Quelles questions composent un QCM.

**Contenu : 8 lignes**

| QCM | Questions |
|---|---|
| QCM1 | Q1, Q2, Q3 |
| QCM2 | Q4, Q5 |
| QCM3 | Q6, Q7 |
| QCM4 | Q8 |

## 4. Mots-clés

### motCle
Les mots-clés servant à classer les QCM et les questions.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idMotCle | VARCHAR(50) | PK | Identifiant |
| libelle | VARCHAR(50) | | Mot-clé |

**Contenu : 6 lignes**

| idMotCle | libelle |
|---|---|
| MC1 | SQL |
| MC2 | PHP |
| MC3 | Securite |
| MC4 | Reseau |
| MC5 | HTML |
| MC6 | MVC |

### cibler *(association)*
Quels mots-clés un QCM cible.

**Contenu : 6 lignes**

| QCM | Mots-clés |
|---|---|
| QCM1 | MC1 (SQL) |
| QCM2 | MC2 (PHP), MC3 (Sécurité) |
| QCM3 | MC5 (HTML), MC6 (MVC) |
| QCM4 | MC4 (Réseau) |

### caracteriser *(association)*
Quels mots-clés décrivent une question.

**Contenu : 11 lignes**

| Question | Mots-clés |
|---|---|
| Q1, Q2, Q3 | MC1 (SQL) |
| Q4 | MC2 (PHP), MC3 (Sécurité) |
| Q5 | MC1 (SQL), MC3 (Sécurité) |
| Q6 | MC5 (HTML) |
| Q7 | MC6 (MVC) |
| Q8 | MC4 (Réseau), MC3 (Sécurité) |

## 5. Résultats

### passage
La tentative d'un étudiant sur un QCM.

| Colonne | Type | Clé | Contenu |
|---|---|---|---|
| idPassage | VARCHAR(50) | PK | Identifiant |
| dateValidation | DATE | NULL | Date de validation ; `NULL` tant que le passage n'est pas terminé |
| note | DECIMAL(5,2) | NULL | Note sur 20 ; `NULL` tant que le passage n'est pas noté |
| idUtilisateur | VARCHAR(50) | FK → utilisateur | Étudiant |
| idQCM | VARCHAR(50) | FK → QCM | QCM passé |

**Contenu : 8 lignes**

| idPassage | Étudiant | QCM | dateValidation | note |
|---|---|---|---|---|
| P1 | U4 (Lucas) | QCM1 | 2026-12-02 | 20.00 |
| P2 | U5 (Emma) | QCM1 | 2026-12-03 | 13.33 |
| P3 | U6 (Hugo) | QCM1 | 2026-12-04 | 6.67 |
| P4 | U4 (Lucas) | QCM2 | 2026-12-07 | 10.00 |
| P5 | U5 (Emma) | QCM2 | 2026-12-08 | 20.00 |
| P6 | U6 (Hugo) | QCM2 | NULL | NULL |
| P7 | U8 (Nathan) | QCM4 | 2026-12-02 | 20.00 |
| P8 | U9 (Zoé) | QCM4 | NULL | NULL |

`P6` est en cours, `P8` n'a jamais été validé. Léa (U7) n'a encore passé aucun QCM.

### choisir *(association)*
Quelles réponses ont été cochées lors d'un passage. C'est avec cette table qu'on calcule la note, en comparant les réponses cochées à `estCorecte`.

**Contenu : 22 lignes**

| Passage | Réponses cochées | Résultat |
|---|---|---|
| P1 | REP01, REP04, REP05, REP08, REP09, REP10, REP11 | 3 questions justes sur 3, soit 20/20 |
| P2 | REP01, REP04, REP05, REP08, REP09 | Q1 et Q2 justes, Q3 incomplète, soit 13,33/20 |
| P3 | REP01, REP04, REP06, REP11 | Seule Q1 juste, soit 6,67/20 |
| P4 | REP12, REP16 | Q4 juste, Q5 fausse, soit 10/20 |
| P5 | REP12, REP15 | 2 questions justes sur 2, soit 20/20 |
| P6 | REP12 | Passage en cours, une seule réponse cochée |
| P7 | REP26 | 1 question juste sur 1, soit 20/20 |
| P8 | (aucune) | Passage jamais commencé |

## Chaîne des relations

```
classe ── enseignement ── QCM ── compeser ── question ── reponsePossible
              │              │
          matiere        passage ── choisir ── reponsePossible
                            │
                       utilisateur ── role
```

Un étudiant (`utilisateur`) appartient à une classe (`appartenir`). Un professeur donne une matière à cette classe (`enseignement`) et lui propose des QCM. L'étudiant ouvre un `passage` sur un QCM, coche des réponses (`choisir`), et la `note` est calculée à partir de `estCorecte`.
