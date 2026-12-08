# Présentation de l'environnement de travail – Plateforme de QCM (Atelier pro 3)

Dec 8, 2026 · @Nolix

## 1. Contexte

Ce document présente l'environnement de travail mis en place pour l'Atelier de professionnalisation 3 du BTS SIO option SLAM (Lycée René Cassin, Strasbourg) : le développement d'une plateforme de QCM en ligne en PHP, selon le modèle MVC, avec une base SQL Server Express et du JavaScript.

Il correspond au deuxième rendu du projet, mené en gestion de projet en cascade. Il décrit les outils utilisés, leur rôle et la façon de reconstituer l'environnement sur un autre poste.

## 2. Poste de travail et système

| Élément | Valeur |
| --- | --- |
| Système d'exploitation | À renseigner |
| Machine (physique ou virtuelle) | À renseigner |

## 3. Environnement de développement

| Composant | Rôle | Version |
| --- | --- | --- |
| PHP | Langage serveur, architecture MVC | À renseigner |
| SQL Server Express | Base de données | À renseigner |
| Pilote PHP pour SQL Server (`sqlsrv` / `pdo_sqlsrv`) | Connexion de PHP à la base | À renseigner |
| JavaScript | Interactions côté navigateur | Sans objet |
| Serveur web local | Exécution de l'application en développement | À renseigner |
| Éditeur de code | Écriture du code | À renseigner |
| Outil de gestion de la base | Création et consultation des tables | À renseigner |

## 4. Gestion de version et de projet

**GitHub** héberge le code source et sert d'outil de planification : les étapes du projet sont suivies par des *milestones* et les tâches par des tickets (*issues*).

**Planification.** Le projet suit une méthode en cascade, en quatre rendus :

| Rendu | Contenu | Échéance |
| --- | --- | --- |
| 1 | Planification GitHub et `planification.md` | 06/10/2026 |
| 2 | Environnement de travail (ce document) | 06/10/2026 |
| 3 | Conception | 06/11/2026 |
| 4 | Application en ligne | 04/01/2027 |

L'épreuve E6 blanche a lieu le 08/01/2027. Un diagramme de Gantt sous Excel (`GANTT_Projet_QCM1_2.xlsx`) reprend ces échéances et comporte une feuille consacrée à GitHub (milestones et tickets).

*À compléter : lien du dépôt, organisation des branches et convention de messages de commit.*

## 5. Outils de conception

| Outil | Usage dans le projet |
| --- | --- |
| Looping | Modèle conceptuel de données (dix entités) |
| draw.io | Diagramme de contexte, diagramme de cas d'utilisation, maquettes |
| Excel | Diagramme de Gantt de la planification |

Le modèle conceptuel de données et les diagrammes sont décrits dans le document de synthèse de conception.

## 6. Organisation du projet

Le code suit le modèle MVC. Structure type, à ajuster selon l'arborescence réelle du dépôt :

```
projet-qcm/
├── controllers/   contrôleurs : reçoivent la requête et choisissent la vue
├── models/        modèles : accès à la base et règles métier
├── views/         vues : pages affichées
├── public/        point d'entrée, CSS, JavaScript
├── config/        paramètres de connexion à la base
└── sql/           script de création de la base
```

## 7. Installation et configuration

Pour reconstituer l'environnement sur un autre poste :

1. Cloner le dépôt GitHub du projet.
2. Installer SQL Server Express et un outil de gestion de la base.
3. Installer PHP et le pilote PHP pour SQL Server, puis activer les extensions `sqlsrv` et `pdo_sqlsrv` dans `php.ini`.
4. Créer la base et exécuter le script SQL du projet pour créer les tables.
5. Renseigner les paramètres de connexion (serveur, base, identifiants) dans le fichier de configuration.
6. Démarrer le serveur web local et ouvrir la page de connexion de l'application.

## 8. Conclusion

L'environnement repose sur PHP en MVC, SQL Server Express, JavaScript, GitHub pour le code et la planification, et Looping et draw.io pour la conception. Il sert de base au développement de l'application en ligne, attendue au rendu 4 (04/01/2027).
