# Projet IHM - [Nom de votre application]

Ce dépôt contient le code source de l'application développée dans le cadre du cours d'**Interfaces Homme-Machine (IHM)** à l'aide du framework **Qt** et de l'IDE **Qt Creator**.

---

## 📋 Table des matières
1. [Installation de Qt (Licence Éducative)](#1-installation-de-qt-licence-éducative)
2. [Récupération du projet (Git)](#2-récupération-du-projet-git)
3. [Compilation et exécution avec Qt Creator](#3-compilation-et-exécution-avec-qt-creator)
4. [Présentation et fonctionnalités de l'application](#4-présentation-et-fonctionnalités-de-lapplication)
5. [Auteurs](#5-auteurs)

---

## 1. Installation de Qt (Licence Éducative)

Pour compiler et exécuter ce projet, il est nécessaire d'installer **Qt** et **Qt Creator** sur votre machine. Vous pouvez utiliser la licence éducative (gratuite pour les étudiants et enseignants) en suivant les étapes ci-dessous :

### Étape 1 : Demander une licence éducative et créer un compte Qt
1. **Remplir le formulaire :** Rendez-vous sur la page [Qt Educational License](https://www.qt.io/development/qt-educational-license) et remplissez le formulaire avec votre adresse e-mail académique. *(La licence est personnelle et valable 12 mois).*
2. **Créer un mot de passe :** Une fois le formulaire soumis, définissez un mot de passe pour votre **Qt Account** (créé automatiquement à cette étape).
3. **Accepter les conditions :** Sélectionnez *I accept* sur le contrat de licence éducative (*Qt Educational End User License Agreement*).

### Étape 2 : Vérifier votre adresse e-mail
* Consultez votre boîte de réception et cliquez sur le lien de vérification envoyé par Qt pour activer votre compte.

### Étape 3 : Télécharger l'installateur en ligne
* Le lien de vérification vous redirigera automatiquement vers la page de téléchargement. Vous pouvez également y accéder directement via [ce lien](https://www.qt.io/development/download-qt-installer).
* Le site détecte automatiquement votre système d'exploitation et vous propose la version adaptée (cliquez sur *View other options* si vous souhaitez choisir manuellement une autre plateforme), puis cliquez sur **Download**.

### Étape 4 : Lancer l'installateur
Rendez-vous dans votre dossier de téléchargements et lancez le fichier récupéré :
* **Windows :** Double-cliquez sur le fichier `.exe`.
* **macOS :** Ouvrez le fichier `.dmg` puis double-cliquez sur l'icône de l'installateur.
* **Linux :** Accordez les droits d'exécution au fichier binaire avant de le lancer :
  ```bash
  chmod +x qt-online-installer-linux-*.run
  ./qt-online-installer-linux-*.run
  ```

### Étape 5 : Configuration de l'installation
1. **Connexion :** Connectez-vous avec l'adresse e-mail et le mot de passe créés à l'étape 1, puis cliquez sur **Next**.
2. **Contribution au développement :** Choisissez si vous souhaitez partager des données d'utilisation anonymes avec Qt, puis cliquez sur **Next**.
3. **Dossier d'installation :** Sélectionnez le répertoire où vous souhaitez installer Qt (laissez le chemin par défaut si vous n'avez pas de préférence) et cliquez sur **Next**.
4. **Sélection des composants :** *(Important)* Assurez-vous de cocher la version de **Qt** utilisée pour le projet (ex. *Qt 6.x* avec le compilateur adapté à votre système : *MinGW* sur Windows, *Clang* sur macOS, *GCC* sur Linux) ainsi que **Qt Creator**.
5. **Accords de licence :** Faites défiler et acceptez les conditions d'utilisation en cochant la case correspondante, puis cliquez sur **Next**.

### Étape 6 : Finaliser et ouvrir Qt Creator
* Cliquez sur **Install** pour démarrer le téléchargement et l'installation des composants.
* Une fois l'installation terminée, cliquez sur **Finish**. Par défaut, **Qt Creator** s'ouvrira automatiquement.

---

## 2. Récupération du projet (Git)

Ouvrez un terminal (ou votre client Git habituel) et clonez ce dépôt sur votre ordinateur :

```bash
git clone <URL_DU_DEPOT_GIT>
cd <NOM_DU_DOSSIER_DU_PROJET>
```
*(Pensez à remplacer `<URL_DU_DEPOT_GIT>` par le lien exact de ce dépôt).*

---

## 3. Compilation et exécution avec Qt Creator

1. Lancez **Qt Creator**.
2. Dans le menu principal, cliquez sur **Fichier > Ouvrir un fichier ou un projet...** (ou `Ctrl + O` / `Cmd + O`).
3. Naviguez jusqu'au dossier cloné et sélectionnez le fichier de configuration du projet (le fichier se terminant par **`.pro`** ou **`CMakeLists.txt`**).
4. **Configuration du Kit :** Qt Creator vous demandera de configurer le projet. Sélectionnez le kit de compilation installé précédemment (ex. *Desktop Qt 6.x.x MinGW 64-bit* ou *Desktop Qt 6.x.x clang 64bit*) et cliquez sur **Configure Project**.
5. **Lancer l'application :** Cliquez sur le bouton vert **Exécuter** (icône triangle ▶ en bas à gauche) ou utilisez le raccourci `Ctrl + R` (`Cmd + R` sur macOS).

---

## 4. Présentation et fonctionnalités de l'application

*(À compléter selon votre application)*

### Objectif
Décrivez ici brièvement le but de votre application (ex. : *Cette application permet de gérer...*).

### Fonctionnalités principales
* **Fonctionnalité 1 :** Description rapide (ex. *Création et édition d'éléments via une interface intuitive*).
* **Fonctionnalité 2 :** Description rapide (ex. *Raccourcis clavier et gestion des erreurs utilisateur*).
* **Fonctionnalité 3 :** Description rapide (ex. *Sauvegarde et chargement des données*).

### Choix ergonomiques (IHM)
* Mentionnez ici 2 ou 3 choix d'interface importants (ex. *Respect de la loi de Fitts pour les boutons principaux, retours visuels immédiats lors des actions, cohérence des couleurs et de la navigation*).

---

## 5. Auteurs

* **[Votre Prénom NOM]** – Groupe / Parcours [Votre groupe]
