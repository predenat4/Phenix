# Configuration de Déploiement pour Phénix

## Vue d'Ensemble

Ce fichier configure les paramètres de déploiement et l'environnement pour l'application Phénix.

## Variables d'Environnement

```bash
# Exportez avant de déployer
export ANDROID_SDK_ROOT="/path/to/android/sdk"
export ANDROID_HOME="/path/to/android/sdk"
export JAVA_HOME="/path/to/java/jdk11"
export PATH="$PATH:$ANDROID_SDK_ROOT/tools:$ANDROID_SDK_ROOT/platform-tools"
```

## Configuration Firebase

### Development (Staging)
```
Project ID: phenix-app-staging
Database URL: https://phenix-app-staging.firebaseio.com
Storage Bucket: phenix-app-staging.appspot.com
```

### Production
```
Project ID: phenix-app-project
Database URL: https://phenix-app-project.firebaseio.com
Storage Bucket: phenix-app-project.appspot.com
```

## Versioning

### Format de Version
```
MAJOR.MINOR.PATCH (-SUFFIX)

Exemple: 1.2.3-beta
```

### Incrémentation
- **MAJOR**: Changements incompatibles
- **MINOR**: Nouvelles fonctionnalités
- **PATCH**: Corrections de bugs

## Build Variants

### Debug
```gradle
buildTypes {
    debug {
        applicationIdSuffix = ".debug"
        versionNameSuffix = "-DEBUG"
        debuggable = true
    }
}
```

### Staging
```gradle
buildTypes {
    staging {
        applicationIdSuffix = ".staging"
        versionNameSuffix = "-STAGING"
        debuggable = false
        proguardFiles(...)
    }
}
```

### Release
```gradle
buildTypes {
    release {
        minifyEnabled = true
        shrinkResources = true
        proguardFiles(...)
        signingConfig = signingConfigs.release
    }
}
```

## Règles de Déploiement

### Avant chaque déploiement
- [ ] Mettre à jour `build.gradle.kts` (version)
- [ ] Exécuter tous les tests
- [ ] Vérifier la couverture de code
- [ ] Analyser les lint warnings
- [ ] Vérifier les ressources manquantes

### Checklist de Publication

#### Pre-Deployment
- [ ] Code review approuvée
- [ ] Tous les tests passent
- [ ] Légende de version écrite
- [ ] Documentation mise à jour
- [ ] Fichier `google-services.json` configuré

#### Testing
- [ ] Test sur API 24 minimum
- [ ] Test sur API 34 maximum
- [ ] Test sur différentes résolutions d'écran
- [ ] Test des fonctionnalités principales
- [ ] Test offline/online

#### Deployment
- [ ] Version augmentée dans build.gradle.kts
- [ ] Keystore signé généré
- [ ] APK release généré et testé
- [ ] GitHub releases créée
- [ ] Changelog publié

## Monitorage Post-Deployment

### Logging
```
Fichiers log : app/logs/
Format de log : [TIMESTAMP] [LEVEL] [TAG]: Message
```

### Crash Reporting
- Firebase Crashlytics intégré
- Accidents en temps réel
- Stack traces détaillés

### Performance Monitoring
- Firebase Performance Monitoring
- Temps de chargement des écrans
- Temps de réponse réseau

## Rollback Procedure

En cas de problème après déploiement :

```bash
# Identifier la version stable précédente
git log --oneline | head -10

# Créer une branche hotfix
git checkout -b hotfix/issue-description

# Apporter les corrections
# Tester localement
# Générer un nouveau build
./gradlew assembleRelease

# Tester et déployer
```

## CI/CD Pipeline

### Déclencheurs
- Push sur `main` → Build Release
- Push sur `develop` → Build Staging
- Pull Request → Build & Tests

### Étapes
1. Checkout code
2. Build APK
3. Exécuter tests unitaires
4. Exécuter lint
5. Upload artifacts
6. Notification de succès/échec

## Secrets et Credentials

### Store Securely
- Firebase credentials dans `.env` (jamais commiter)
- Keystore passwords dans CI/CD secrets
- API keys dans environment variables

### GitHub Secrets Configuration
```
FIREBASE_CONFIG -> google-services.json
KEYSTORE_PASSWORD -> mot_de_passe_keystore
KEY_PASSWORD -> mot_de_passe_key
```

## Performance Budgets

### Taille APK
- Debug: < 50 MB
- Release: < 25 MB

### Temps de Démarrage
- Froid: < 3 secondes
- Chaud: < 1 seconde

### Latence Réseau
- Authentification: < 2 secondes
- Chargement du feed: < 2 secondes
- Envoi de message: < 1 secondes

## Maintenance

### Planification
- Mises à jour des dépendances : mensuellement
- Mises à jour Android SDK : trimestriellement
- Nettoyage du code : à chaque sprint

### Retiring Versions
- Support minimum: N-2 réversions Android
- Avis de dépréciation: 3 mois avant
- Migration forcée: lors du update suivant

---

**Dernière mise à jour** : 2026-03-05
