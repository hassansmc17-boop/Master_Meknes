# 🎓 Master PINEP - ENS Meknès
### Portail Pédagogique Hybride & Ressources de Cours (Semestre 1)
> **Réalisé par : Professeur Hassan Mansouri (Boumia - Midelt)**  
> *École Normale Supérieure de Meknès — Université Moulay Ismaïl*

Portail moderne, réactif et clé en main conçu pour organiser, suivre et réviser les cours du **Master Pédagogie Innovante de l'Enseignement Primaire (M-PINEP)**.

---

## 📚 Bibliothèque des Cours Classés par Professeur (Dossier `cours/`)
* **00_Cadre_General_Master_PINEP** : Descriptif officiel du programme Master PInEP (S1 à S4), Calendrier académique officiel 2026-2027, répartition des groupes d'exposés, et dossier *Morocco's Pioneer Schools (Al-Madrasa Al-Raida)*.
* **01_Langues_Etrangeres_Pr_LAABIDI** : Module Anglais S1 (*Early Reading Habits* + corrigé annoté, *Inclusive Education* + corrigé annoté, grammaire *Simple Present vs Present Progressive*).
* **02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI** : Diaporama Séance 2 (Écologie, écosystèmes, sols, pyramides trophiques), Cours Synthèse Écologie & Micronutriments, Biologie des populations (57p), 4 Fiches de révision Biologie cellulaire & Biochimie (ATP, Osmose, Monde vivant), Zones humides, Exposés (Tectonique & Volcanisme, Santé/Asthme/Cancer), article ScienceDirect + fiche bibliographique, et programme officiel des exposés.
* **03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA** : Cours complet (51 slides, Pr. Omar Benjelloun), Séance pratique sur l'album *The Rabbit Listened*, support Séance 1 (Pr. Bouazza), *أدب الطفل من النشاط الثقافي إلى إشكالية الخطاب الأدبي*, polycopié Dr. Al-Sharifi (67p), ouvrages *في أدب الأطفال* (Dr. Ali Al-Hadidi, 330p) & *أدب الأطفال: أهدافه وسماته* (Brighich, 260p), et synthèse *Morphologie du conte* (Propp, 118p).
* **04_Python_Algorithmique_Pr_CHADLI** : Cours complet d'Informatique & Python (100 pages), Exemples Séance 1 (`input`/`print`/`if`), Fiche TD 2 + **Corrigé officiel TD 2**, et Introduction Python (Gaddis).
* **05_Psychologie_Enfant_Pr_SALAH** : Cours Pr. Hamza Salah (مقدمة في علم النفس النمو وعلم النفس التربوي), ouvrage complet *Psychologie du développement de l'enfant* (Papalia & Martorell, 9e éd., 356p + Chapitre 7 extrait), extrait Tourrette & Guidetti (29p), et résumé Waddell (12 chapitres).
* **06_Developpement_Cognitif_Acquisition_Langues_Pr_SAIDI_AMRANI** : Cours complet (73 slides, Pr. Mounir Bourray) et programme officiel des exposés.
* **docs/Guide_Preparation_Examens_S1_PINEP.md** : Fiche complète de préparation aux examens du Semestre 1.

---

## 📋 Récapitulatif Officiel des Modules & Professeurs (Semestre 1 - Session d'Automne)
*Issu de l'emploi du temps officiel (Temps Aménagé) - Salle C6 :*

| Jour | Créneau Horaire | Module | Professeur Intervenant | Salle / Mode |
| :--- | :--- | :--- | :--- | :--- |
| **Vendredi** | **18H00 - 21H00** | **Langues étrangères** | **Pr. LAABIDI Abdelfattah** | Salle C6 / Hybride |
| **Samedi** | **09H00 - 12H30** | **Sciences 1 : concepts pour l’éveil scientifique** | **Pr. EL ALAOUI Lamiae** | Salle C6 |
| **Samedi** | **12H30 - 15H30** | **Littérature d’enfance et de jeunesse** | **Pr. BOUAZZA Mohammed** | Salle C6 |
| **Samedi** | **15H30 - 18H30** | **Algorithmes et Programmation de base de Python** | **Pr. CHADLI Adil** | Salle C6 |
| **Dimanche** | **09H00 - 12H30** | **Introduction à la psychologie de l’enfant** | **Pr. SALAH Hamza** | Salle C6 |
| **Dimanche** | **12H30 - 15H30** | **Développement cognitif et mécanismes d’acquisition des langues chez l’enfant** | **Pr. Mouhcine SAIDI AMRANI** | Salle C6 |
| **Dimanche** | **15H30 - 18H30** | **Soft Skills** | **Pr. NABIH Mohammed** | Salle C6 |

---

## ✨ Fonctionnalités du Site Web

1. **Mode Hybride Flexible :**
   - Chaque séance possède un badge **Présentiel** (Salle C6) ou **Distanciel** (En ligne).
   - En un clic sur le badge, vous pouvez basculer une séance en distanciel si le professeur donne cours à distance, et y ajouter le lien direct **Google Meet** ou **Teams**.
2. **Bibliothèque de Supports & Documents :**
   - Téléchargement des cours PDF, liens Google Drive, replays vidéo et TPs Python.
3. **Annuaire des Enseignants :**
   - Fiche contact par professeur avec modules attribués et créneaux.
4. **Zéro Serveur / Zéro Frais / Zéro API payante :**
   - Fonctionne directement côté client avec stockage dans `localStorage`.
   - Bouton de **Sauvegarde / Export JSON** pour partager les mises à jour avec toute la promotion en un clic.
5. **Impression & PDF :**
   - Bouton d'impression optimisé pour exporter l'emploi du temps propre au format papier ou PDF.

---

## 🚀 Comment déployer sur Cloudflare Pages (Gratuit en 2 minutes)

### Méthode 1 : Dépôt direct (Glisser-Déposer)
1. Rendez-vous sur votre compte [Cloudflare Dashboard](https://dash.cloudflare.com/).
2. Dans le menu de gauche, cliquez sur **Compute (Workers & Pages)** > **Pages**.
3. Cliquez sur **Upload assets** (Téléverser des fichiers).
4. Donnez un nom au projet (ex: `master-ens-meknes`).
5. Glissez-déposez l'ensemble du dossier `ens-meknes-master` (contenant `index.html`, `js/`, `css/`, etc.).
6. Cliquez sur **Deploy site**.
7. 🎉 Votre site est en ligne instantanément avec une adresse gratuite du type : `https://master-ens-meknes.pages.dev` avec certificat SSL gratuit !

---

## 💻 Test en Local sur votre Ordinateur
Vous pouvez simplement faire un **double-clic sur `index.html`** dans l'Explorateur de fichiers Windows pour l'ouvrir dans Chrome ou Edge !
