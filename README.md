# 🎓 Smart ESITH - Système d'Affichage Dynamique

Smart ESITH est un système complet de gestion et d'affichage dynamique pour le hall de l'ESITH. Il permet de centraliser le planning scolaire (Formation Initiale, Formation Continue, Relations Entreprises), les événements, ainsi que les alertes en temps réel (Retards, Absences, Changements de salle).

## 📂 Structure du Projet

- **`/BACKEND`** : API Python (Flask) gérant la base de données SQLite et la logique métier.
- **`/frontendhall`** : Interface d'affichage public (Hall) - React.js.
- **`/frontend-dashboard`** : Interface de gestion administrative - React.js.

---

## 🚀 Guide de Démarrage (Développement)

### 1. Backend (Python)
Préparez l'environnement :
```bash
cd BACKEND
python -m venv venv
venv\Scripts\activate  # Windows
pip install -r requirements.txt
python app.py
```
*Le serveur tourne sur `http://localhost:5001`.*

### 2. Frontend (React)
Pour chacun des deux dossiers (`frontendhall` et `frontend-dashboard`) :
```bash
npm install
npm start
```
- Le **Hall** tourne généralement sur `http://localhost:3000`.
- Le **Dashboard** tourne généralement sur `http://localhost:3001` (ou 3002).

---

## 🛠 Fonctionnalités Clés Implémentées

1. **Import CSV Intelligent** : Détecte automatiquement les colonnes (Date, HD, HF, Prof, Salle, Groupe) même si le format du fichier change.
2. **Rotation Dynamique** : L'écran du hall change de page et de cycle (Licence -> Ingénieur -> Master) toutes les 10 secondes.
3. **Filtres de Temps Réels** : 
   - Masque les cours terminés (avec un buffer de 60 min).
   - Masque les événements passés.
   - Masque les retards/absences après 4 heures.
4. **Gestion des Salles** : Un changement de salle sur le dashboard met à jour le planning ET crée une alerte visuelle bleue sur le hall jusqu'à la fin de la journée.

---

## 🌐 Guide de Déploiement (Production)

### Recommandations Serveur :
1. **Dossier Dist** : Lancez `npm run build` sur les deux frontends et servez les fichiers statiques via Nginx ou via Flask.
2. **Reverse Proxy (Nginx)** :
   - Configurez Nginx pour rediriger `/api` vers le port 5001.
   - Servez les fichiers React sur les ports 80/443.
3. **Base de données** : Le projet utilise SQLite (`hall_esith_v3.db`). Pour un usage très intensif, prévoyez une migration vers PostgreSQL.

---

## 📝 Bonnes Pratiques pour la suite

1. **Sécurité** : 
   - Actuellement, l'authentification est basique (localStorage). Implémentez des **JWT Tokens** pour une production réelle.
   - Changez les mots de passe par défaut.
2. **Maintenance de la DB** : 
   - Pensez à faire un backup régulier du fichier `.db`.
   - Script de nettoyage : Un script `cron` pourrait supprimer les cours vieux de plus d'un mois pour garder la base légère.
3. **Responsive** : L'affichage Hall est optimisé pour les grands écrans TV. Testez bien le rendu sur le moniteur final.

---

## 👥 Équipe de Développement
Projet réalisé par les ingénieurs IMS :
- WALID BOUZIANE
- BOUYA ZINEB
- BOUCHARI KAOUTAR
- SAAFLAOUKETE OUISSAL

Handover préparé par Antigravity - Advanced Agentic Coding.
