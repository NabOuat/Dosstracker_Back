# DosTracker API

API backend FastAPI pour l'application DosTracker de gestion des dossiers fonciers.

## Technologies utilisées

- **FastAPI**: Framework API moderne, rapide et performant
- **Supabase**: Base de données PostgreSQL avec authentification et stockage
- **JWT**: Authentification sécurisée par tokens
- **Pydantic**: Validation de données et sérialisation
- **Twilio**: Service d'envoi de SMS (optionnel)

## Prérequis

- Python 3.8+
- Compte Supabase avec base de données configurée selon le schéma fourni
- Compte Twilio (optionnel pour l'envoi de SMS)

## Installation

1. Cloner le dépôt:

```bash
git clone https://github.com/votre-utilisateur/dostracker-api.git
cd dostracker-api
```

2. Créer un environnement virtuel:

```bash
python -m venv venv
```

3. Activer l'environnement virtuel:

- Windows:
```bash
venv\Scripts\activate
```

- Linux/Mac:
```bash
source venv/bin/activate
```

4. Installer les dépendances:

```bash
pip install -r requirements.txt
```

5. Configurer les variables d'environnement:

Copier le fichier `.env.example` vers `.env` et remplir les informations nécessaires:

```
# Configuration Supabase
SUPABASE_URL=https://<project-ref>.supabase.co
SUPABASE_PUBLISHABLE_KEY=<cle-publique-supabase>
SUPABASE_SECRET_KEY=<cle-secrete-supabase>

# Configuration de la base de données PostgreSQL
DATABASE_URL=<url-postgresql-supabase>

# Configuration JWT
SECRET_KEY=votre_cle_secrete_tres_securisee_a_changer_en_production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30

# Configuration Twilio (optionnel)
TWILIO_ACCOUNT_SID=
TWILIO_AUTH_TOKEN=
TWILIO_PHONE_NUMBER=
```

## Démarrage de l'API

Pour lancer le serveur de développement:

```bash
uvicorn main:app --reload
```

L'API sera disponible à l'adresse: http://localhost:8000

La documentation interactive Swagger UI sera disponible à: http://localhost:8000/docs

## Structure du projet

```
dostracker-api/
├── app/
│   ├── api/
│   │   └── v1/
│   │       ├── endpoints/
│   │       │   ├── auth.py
│   │       │   ├── dossiers.py
│   │       │   ├── proprietaires.py
│   │       │   ├── sms.py
│   │       │   └── users.py
│   │       └── __init__.py
│   ├── core/
│   │   ├── deps.py
│   │   ├── security.py
│   │   └── __init__.py
│   ├── models/
│   │   ├── dossier.py
│   │   ├── enums.py
│   │   ├── proprietaire.py
│   │   ├── sms.py
│   │   ├── user.py
│   │   └── __init__.py
│   ├── database.py
│   └── __init__.py
├── .env
├── main.py
├── README.md
└── requirements.txt
```

## Points d'API

### Authentification

- `POST /api/v1/auth/login`: Authentification et récupération du token JWT
- `POST /api/v1/auth/refresh-token`: Rafraîchissement du token JWT

### Utilisateurs

- `GET /api/v1/users/`: Liste des utilisateurs (admin uniquement)
- `POST /api/v1/users/`: Création d'un utilisateur (admin uniquement)
- `GET /api/v1/users/me`: Récupération de l'utilisateur connecté
- `GET /api/v1/users/{user_id}`: Récupération d'un utilisateur par ID (admin uniquement)
- `PUT /api/v1/users/{user_id}`: Mise à jour d'un utilisateur (admin uniquement)

### Propriétaires

- `GET /api/v1/proprietaires/`: Liste des propriétaires
- `POST /api/v1/proprietaires/`: Création d'un propriétaire
- `GET /api/v1/proprietaires/{proprietaire_id}`: Récupération d'un propriétaire par ID
- `PUT /api/v1/proprietaires/{proprietaire_id}`: Mise à jour d'un propriétaire
- `GET /api/v1/proprietaires/{proprietaire_id}/dossiers`: Liste des dossiers d'un propriétaire

### Dossiers

- `GET /api/v1/dossiers/`: Liste des dossiers avec filtres
- `POST /api/v1/dossiers/`: Création d'un dossier (SERVICE COURRIER uniquement)
- `GET /api/v1/dossiers/{dossier_id}`: Récupération d'un dossier par ID
- `PUT /api/v1/dossiers/{dossier_id}/spfei-admin`: Mise à jour des informations administratives (SERVICE SPFEI uniquement)
- `PUT /api/v1/dossiers/{dossier_id}/scvaa`: Mise à jour des informations techniques (SERVICE SCVAA uniquement)
- `PUT /api/v1/dossiers/{dossier_id}/spfei-titre`: Attribution d'un titre foncier (SERVICE SPFEI uniquement)
- `POST /api/v1/dossiers/{dossier_id}/envoyer`: Envoi d'un dossier au service suivant

### SMS

- `GET /api/v1/sms/`: Liste des SMS avec filtres
- `POST /api/v1/sms/`: Création et envoi d'un SMS
- `GET /api/v1/sms/{sms_id}`: Récupération d'un SMS par ID
- `POST /api/v1/sms/{sms_id}/resend`: Renvoi d'un SMS existant
- `GET /api/v1/sms/dossier/{dossier_id}`: Liste des SMS pour un dossier spécifique

## Sécurité

L'API utilise JWT (JSON Web Tokens) pour l'authentification. Chaque requête aux endpoints protégés doit inclure un header `Authorization: Bearer {token}`.

Les permissions sont gérées par service:
- SERVICE_COURRIER (1): Accès aux fonctionnalités du service courrier
- SERVICE_SPFEI (2): Accès aux fonctionnalités du service SPFEI
- SERVICE_SCVAA (3): Accès aux fonctionnalités du service SCVAA
- ADMIN (4): Accès complet à toutes les fonctionnalités

## Déploiement en production

### Déploiement sur Render

Le dépôt contient un Blueprint Render dans `render.yaml`. Dans Render, choisissez **New > Blueprint**, connectez `NabOuat/Dosstracker_Back` et laissez Render lire le Blueprint à la racine du dépôt. Le service utilise le plan Free, `dostracker-api` comme dossier racine, installe `requirements.txt`, démarre avec Uvicorn et contrôle `/health`. Le plan Free peut mettre le service en veille après inactivité et entraîner un démarrage à froid.

Lors de la création du service, renseignez dans les variables d'environnement Render les valeurs secrètes demandées :

- `SUPABASE_URL`
- `SUPABASE_PUBLISHABLE_KEY`
- `SUPABASE_SECRET_KEY` (clé privilégiée, à garder uniquement côté backend)
- `SECRET_KEY` (une clé JWT aléatoire forte, distincte des clés Supabase)

Le Blueprint configure `ENVIRONMENT=production`, `ALGORITHM=HS256`, `ACCESS_TOKEN_EXPIRE_MINUTES=30` et autorise actuellement le frontend `https://dostracker.vercel.app`. Si le domaine frontend diffère, remplacez `ALLOWED_ORIGINS` par son origine exacte dans le dashboard Render. Après le premier déploiement, définissez dans Vercel du frontend `VITE_API_URL` à l'URL Render du backend, puis redéployez le frontend.

### Déploiement sur Vercel

1. Dans Vercel, importer le dépôt GitHub `Dosstracker_Back`.
2. Définir le dossier racine du projet sur `dostracker-api`.
3. Ajouter les variables d'environnement suivantes dans Vercel :
   - `SUPABASE_URL`
   - `SUPABASE_PUBLISHABLE_KEY`
   - `SUPABASE_SECRET_KEY`
   - `SECRET_KEY`
   - `ALGORITHM=HS256`
   - `ACCESS_TOKEN_EXPIRE_MINUTES=30`
   - `ALLOWED_ORIGINS=https://<domaine-du-front>,http://localhost:5173`
   - `ENVIRONMENT=production`
   - `SENTRY_DSN` (facultatif)
   - variables Twilio (facultatif)
4. Déployer depuis la branche principale.

Le projet contient déjà `api/index.py` et `vercel.json`. Les routes FastAPI sont servies à partir de `/` et `/api/v1/...`.

Point d'attention : les fichiers joints sont actuellement écrits dans `uploads/pieces_jointes`. Sur Vercel, le système de fichiers est temporaire et cette approche ne convient pas à la production. Utiliser Supabase Storage ou un autre stockage persistant avant d'activer les pièces jointes.

Pour le déploiement en production:

1. Générer une clé secrète forte pour `SECRET_KEY`
2. Configurer correctement les paramètres CORS dans `main.py`
3. Utiliser un serveur ASGI comme Uvicorn ou Hypercorn derrière un proxy comme Nginx
4. Configurer HTTPS pour sécuriser les communications

Exemple de déploiement avec Gunicorn et Uvicorn:

```bash
gunicorn main:app -w 4 -k uvicorn.workers.UvicornWorker
```

## Intégration avec le frontend

Le frontend React peut se connecter à cette API en utilisant les endpoints décrits ci-dessus. Assurez-vous de:

1. Stocker le token JWT de manière sécurisée (localStorage ou cookies HttpOnly)
2. Inclure le token dans chaque requête API
3. Gérer le rafraîchissement du token lorsqu'il expire

## Licence

Ce projet est sous licence MIT.
