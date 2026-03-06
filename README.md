# Phénix - Application Mobile Android

Une application de réseau social moderne et intuitive conçue pour connecter les utilisateurs à travers un partage de contenu, un système de suivis et une messagerie en temps réel.

## Caractéristiques Principales

### 1. **Authentification**
- Inscription et connexion avec email ou numéro de téléphone
- Envoi de codes de vérification par email/SMS
- Espace personnel sécurisé après authentification

### 2. **Gestion du Profil**
- Photo de profil personnalisée
- Bio et nom d'utilisateur
- Modification du nom d'utilisateur seulement après 20 jours
- Affichage des statistiques (abonnés/abonnements)

### 3. **Réseau Social**
- **Publications** : Partage de textes et d'images
- **Système de Following** : Suivez vos utilisateurs préférés
- **Fil d'Actualité** : Visualisez les publications de vos abonnements
- **Interactions** : Like, commentaires et partage

### 4. **Messagerie Privée**
- Chat en temps réel entre utilisateurs
- Interface conviviale et fluide
- Historique des conversations

### 5. **Design & Interface**
- **Palette de Couleurs** :
  - Bleu pâle (#87CEEB)
  - Blanc (#FFFFFF)
  - Touches de rose (#E75480)
  
- Navigation fluide via barre de navigation inférieure
- Interface responsive et intuitive
- Logo personnalisé "Phénix"

## Structure du Projet

```
Phénix/
├── app/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/phenix/
│   │   │   │   ├── app/           # Activités principales
│   │   │   │   ├── ui/            # Écrans Compose
│   │   │   │   ├── model/         # Modèles de données
│   │   │   │   ├── data/          # Services Firebase
│   │   │   │   └── utils/         # Utilitaires
│   │   │   ├── res/
│   │   │   │   ├── values/        # Couleurs, chaînes, styles
│   │   │   │   └── drawable/      # Assets et icônes
│   │   │   └── AndroidManifest.xml
│   │   └── google-services.json
│   ├── build.gradle.kts
│   └── proguard-rules.pro
├── build.gradle.kts
├── settings.gradle.kts
├── gradle.properties
└── README.md
```

## Dépendances Principales

- **Android Core** : AndroidX Core, Lifecycle
- **UI** : Jetpack Compose 2023.10.00
- **Navigation** : Jetpack Navigation Compose
- **Backend** : Firebase (Auth, Firestore, Realtime Database, Storage)
- **Réseau** : Retrofit 2.10.0
- **Sérialisation** : Gson
- **DI** : Hilt 2.48
- **Coroutines** : Kotlinx Coroutines 1.7.3
- **Images** : Coil Compose 2.5.0

## Installation et Configuration

### Prérequis
- Android Studio Flamingo ou plus récent
- SDK Android 34
- Java 8+

### Étapes d'Installation

1. **Cloner le Dépôt**
   ```bash
   git clone <repository-url>
   cd Phenix
   ```

2. **Configuration Firebase**
   - Créer un projet Firebase sur [Firebase Console](https://console.firebase.google.com)
   - Télécharger le fichier `google-services.json`
   - Placer le fichier dans `app/`

3. **Synchroniser Gradle**
   - Dans Android Studio : `File > Sync Now`

4. **Compiler et Exécuter**
   ```bash
   ./gradlew build
   ./gradlew installDebug
   ```

## Génération de l'APK

### APK de Débogage
```bash
./gradlew assembleDebug
```
Le fichier APK se trouvera dans `app/build/outputs/apk/debug/app-debug.apk`

### APK de Publication (Release)
```bash
./gradlew assembleRelease
```
Le fichier APK se trouvera dans `app/build/outputs/apk/release/app-release.apk`

## Architecture et Modèle de Données

### Modèles Principaux
- **User** : Profil utilisateur avec bio, photos, abonnés/abonnements
- **Post** : Publication avec contenu, images, likes et commentaires
- **Message** : Message privé entre utilisateurs
- **Conversation** : Conversation entre deux utilisateurs
- **Comment** : Commentaire sur une publication

### Services
- **AuthService** : Gestion de l'authentification Firebase
- **SocialService** : Gestion des publications et du follow
- **MessagingService** : Gestion des messages et conversations

## Navigation de l'Application

```
Auth
├── Home (Feed)
├── Messages
├── Create Post
├── Profile
└── Settings
```

## Flux de Travail Principal

### Authentification
1. Utilisateur s'inscrit avec email/téléphone
2. Vérification du code envoyé
3. Création du profil utilisateur

### Publication
1. Utilisateur clique sur "Publier"
2. Entre le contenu et ajoute des images
3. Publication instantanée

### Messagerie
1. Utilisateur accède à "Messages"
2. Sélectionne une conversation
3. Chat en temps réel

## Recommandations pour le Déploiement

1. **Configuration Firebase** : S'assurer que toutes les règles Firestore sont configurées correctement
2. **Signature APK** : Générer un keystore pour signer les APKs de publication
3. **Tester sur Device** : Tester sur différents appareils et versions Android
4. **Optimisation** : Activer la minification ProGuard pour les builds release

## Limitations Actuelles et Améliorations Futures

### À Implémenter
- Notifications push
- Recherche avancée d'utilisateurs
- Partage de contenus multimédia (vidéos, stories)
- Modération et signalement de contenu
- Système de recommandation
- Mode sombre

### Améliorations Prévues
- Optimisation des performances
- Compression d'images
- Pagination du feed
- Sauvegarde locale des brouillons

## Soutien et Support

Pour toute question ou problème, veuillez consulter la documentation du projet ou contacter le support.

## Licence

Ce projet est fourni à titre d'exemple éducatif.

---

**Version** : 1.0.0  
**Date** : 2026  
**Développeur** : Phénix Development Team
