# 🎯 Organisation des Dashboards et Imports CSV

## 📊 Vue d'Ensemble

Chaque dashboard peut maintenant **importer ses propres CSV** et **voir ses propres statistiques** !

## 🔐 Dashboards et Leurs Responsabilités

### 1. 📚 Dashboard DEE (Direction des Études et des Étudiants)

**Responsable de :** Formation Initiale (Licence, Ingénieur, Master)

**Fonctionnalités :**
- ✅ Import du planning scolaire (CSV)
- ✅ Statistiques des cours de Formation Initiale
- ✅ Gestion des événements
- ✅ Déclaration des retards/absences

**Type d'import :** `planning_scolaire`
- **Endpoint :** `/api/dashboard/import-planning`
- **Comportement :** ÉCRASE les anciens cours de Licence, Ingénieur, Master
- **Préserve :** Formation Continue et Relations Entreprises

**Cycles affichés dans les statistiques :**
- Licence
- Ingénieur
- Master

---

### 2. 🎓 Dashboard Formation Continue

**Responsable de :** Formation Continue

**Fonctionnalités :**
- ✅ Import des formations continues (CSV)
- ✅ Statistiques des formations continues

**Type d'import :** `formation_continue`
- **Endpoint :** `/api/dashboard/import-append`
- **Comportement :** AJOUTE sans écraser
- **Cycle :** Formation Continue

**Cycles affichés dans les statistiques :**
- Formation Continue

---

### 3. 🏢 Dashboard Relations Entreprises (DRE)

**Responsable de :** Visites d'entreprises et partenariats

**Fonctionnalités :**
- ✅ Import des visites d'entreprises (CSV)
- ✅ Statistiques des relations entreprises

**Type d'import :** `visites`
- **Endpoint :** `/api/dashboard/import-append`
- **Comportement :** AJOUTE sans écraser
- **Cycle :** Relations Entreprises

**Cycles affichés dans les statistiques :**
- Relations Entreprises

---

### 4. 👑 Dashboard Admin

**Responsable de :** Vue globale et gestion complète

**Fonctionnalités :**
- ✅ Accès à TOUS les dashboards (DEE, DRE, FC, Scolarité)
- ✅ Statistiques COMPLÈTES de tous les cycles
- ✅ Journal des actions de tous les dashboards

**Cycles affichés dans les statistiques :**
- Licence
- Ingénieur
- Master
- Formation Continue
- Relations Entreprises
- Autre

---

## 📁 Format des CSV par Dashboard

### DEE - Planning Scolaire

```csv
Date,HD,HF,Salle,Prof,Groupe,Module,CodeModule
04/02/2026,08:00,10:00,A101,Pr. Dupont,GCLM1,Mathématiques,GCLM_MATH
04/02/2026,10:15,12:15,B202,Pr. Martin,LILIM2,Physique,LILIM_PHY
```

**Colonnes requises :**
- `Date` : Date du cours (format JJ/MM/AAAA)
- `HD` : Heure de début (format HH:MM)
- `HF` : Heure de fin (format HH:MM)
- `Salle` : Numéro de salle
- `Prof` : Nom du professeur
- `Groupe` : Nom du groupe
- `Module` : Nom du module
- `CodeModule` : Code du module (utilisé pour détecter le cycle)

**Détection automatique du cycle :**
Le système détecte automatiquement le cycle basé sur le `CodeModule` :
- **Licence :** GCLM, GPHM, GPTM, DEHM, GASM
- **Ingénieur :** CPTCM, LILIM, THTHM, GI_, CTMM, ITTIM, IMSM
- **Master :** MDMM, MPTHM, ELOGM, HSEM

---

### Formation Continue

```csv
DATE,HEURE,SALLE,MODULE,GROUPE
04/02/2026,08:00-12:00,B201,Gestion de Projet,Entreprise A
04/02/2026,14:00-18:00,C301,Leadership,Groupe FC1
```

**Colonnes requises :**
- `DATE` : Date de la formation
- `HEURE` : Plage horaire (format HH:MM-HH:MM)
- `SALLE` : Numéro de salle
- `MODULE` : Nom du module/thème
- `GROUPE` : Nom du groupe ou entreprise

**Note :** Le cycle est automatiquement défini comme "Formation Continue"

---

### Relations Entreprises

```csv
DATE,HEURE,SALLE,THEME,ENTREPRISE
04/02/2026,14:00-16:00,Hall,Visite Usine Textile,Société XYZ
05/02/2026,10:00-12:00,A301,Présentation Partenariat,Entreprise ABC
```

**Colonnes requises :**
- `DATE` : Date de la visite
- `HEURE` : Plage horaire
- `SALLE` : Lieu de la visite
- `THEME` : Thème de la visite
- `ENTREPRISE` : Nom de l'entreprise

**Note :** Le cycle est automatiquement défini comme "Relations Entreprises"

---

## 🎨 Composants Utilisés

### 1. `ImportCSV` - Composant d'Import
**Fichier :** `frontend-dashboard/src/components/ImportCSV.js`

**Props :**
- `type` : Type d'import (`planning_scolaire`, `formation_continue`, `visites`)
- `isAdmin` : (optionnel) Si l'utilisateur est admin

**Fonctionnalités :**
- Upload de fichier CSV
- Indicateur de chargement
- Message de succès avec nombre de cours importés
- Gestion des erreurs

---

### 2. `CycleStats` - Statistiques par Cycle
**Fichier :** `frontend-dashboard/src/components/CycleStats.js`

**Props :**
- `cycles` : Array des cycles à afficher (ex: `['Licence', 'Ingénieur', 'Master']`)
- `title` : Titre de la section
- `description` : Description (optionnel)

**Fonctionnalités :**
- Affichage du total des cours pour les cycles sélectionnés
- Affichage des cours d'aujourd'hui
- Détail par cycle
- Rafraîchissement automatique toutes les 30 secondes
- Bouton de rafraîchissement manuel

---

### 3. `DatabaseStats` - Statistiques Complètes
**Fichier :** `frontend-dashboard/src/components/DatabaseStats.js`

**Utilisé uniquement dans :** Dashboard Admin

**Fonctionnalités :**
- Affichage de TOUS les cycles
- Statistiques globales
- Vue d'ensemble complète

---

## 🔄 Flux de Travail

### Pour le DEE (Formation Initiale)

1. **Se connecter** au Dashboard DEE
2. **Préparer le CSV** avec les colonnes requises
3. **Cliquer sur "Choisir un fichier"** dans la section "Import Planning Scolaire"
4. **Sélectionner le CSV**
5. **Attendre la confirmation** : "✅ X séances importées"
6. **Vérifier les statistiques** : Elles se mettent à jour automatiquement
7. **Vérifier dans le Hall** : Les cours apparaissent dans les 10 secondes

### Pour la Formation Continue

1. **Se connecter** au Dashboard Formation Continue
2. **Préparer le CSV** avec les colonnes requises
3. **Cliquer sur "Choisir un fichier"**
4. **Sélectionner le CSV**
5. **Vérifier les statistiques** de Formation Continue

### Pour les Relations Entreprises

1. **Se connecter** au Dashboard DRE
2. **Préparer le CSV** avec les colonnes requises
3. **Cliquer sur "Choisir un fichier"**
4. **Sélectionner le CSV**
5. **Vérifier les statistiques** des Relations Entreprises

---

## 🎯 Avantages de cette Organisation

### ✅ Séparation des Responsabilités
- Chaque département gère ses propres données
- Pas de risque de confusion ou d'écrasement accidentel

### ✅ Statistiques Ciblées
- Chaque dashboard voit uniquement ce qui le concerne
- Pas de surcharge d'information

### ✅ Autonomie
- Chaque département peut importer indépendamment
- Pas besoin d'attendre l'admin

### ✅ Sécurité
- Les imports de Formation Continue et Relations Entreprises utilisent l'APPEND (ajout)
- Seul le planning scolaire peut écraser (et uniquement les cycles académiques)

### ✅ Traçabilité
- L'admin peut voir toutes les actions dans le journal
- Chaque import est enregistré

---

## 🔍 Vérification des Imports

### Méthode 1 : Via les Statistiques du Dashboard
- Les statistiques se mettent à jour automatiquement
- Affichage du nombre total et du nombre aujourd'hui

### Méthode 2 : Via le Hall ESITH
- Ouvrir `http://localhost:3000` (frontendhall)
- Les cours apparaissent dans les 10 secondes
- Rotation automatique entre les cycles

### Méthode 3 : Via l'API
- Ouvrir `http://localhost:5001/api/stats`
- Voir les statistiques en JSON

### Méthode 4 : Via le Terminal
```bash
cd BACKEND
python check_database.py
```

---

## 📊 Tableau Récapitulatif

| Dashboard | Type Import | Endpoint | Comportement | Cycles Gérés | Statistiques Affichées |
|-----------|-------------|----------|--------------|--------------|------------------------|
| **DEE** | `planning_scolaire` | `/api/dashboard/import-planning` | ÉCRASE (cycles académiques) | Licence, Ingénieur, Master | Licence, Ingénieur, Master |
| **Formation Continue** | `formation_continue` | `/api/dashboard/import-append` | AJOUTE | Formation Continue | Formation Continue |
| **Relations Entreprises** | `visites` | `/api/dashboard/import-append` | AJOUTE | Relations Entreprises | Relations Entreprises |
| **Admin** | Tous | Tous | Tous | Tous | TOUS les cycles |

---

## 🎉 Résultat Final

Maintenant :
- ✅ Chaque dashboard peut importer ses propres CSV
- ✅ Chaque dashboard voit ses propres statistiques
- ✅ Pas de confusion entre les différents types de cours
- ✅ L'admin a une vue globale
- ✅ Tout est tracé dans le journal des actions

---

**Date de mise à jour :** 04/02/2026  
**Développé par :** Équipe IMS - ESITH
