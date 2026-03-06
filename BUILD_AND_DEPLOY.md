# Guide de Génération et Installation de l'APK Phénix

Ce guide explique comment générer et installer l'APK de l'application Phénix sur votre appareil Android.

## Prérequis

- Android Studio installé
- JDK 11 ou plus
- SDK Android 34 ou plus
- Un appareil Android ou émulateur
- Permission de déployer sur l'appareil

## Étapes pour Générer l'APK

### 1. Préparation de l'Environnement

```bash
# Accédez au répertoire du projet
cd c:\Users\Mag Clerveaux\sinus

# Assurez-vous que Gradle a les bonnes permissions
chmod +x gradlew  # Linux/Mac uniquement
```

### 2. Nettoyer le Build Précédent

```bash
./gradlew clean
```

### 3. Générer l'APK de Débogage

Pour développement et tests :

```bash
./gradlew assembleDebug
```

L'APK sera généré à : `app/build/outputs/apk/debug/app-debug.apk`

### 4. Générer l'APK de Publication (Release)

Pour déployer sur Google Play :

```bash
./gradlew assembleRelease
```

L'APK sera généré à : `app/build/outputs/apk/release/app-release.apk`

## Installation sur un Appareil

### Via Android Studio

1. Ouvrez le projet dans Android Studio
2. Cliquez sur `Run > Run 'app'` (ou appuyez sur `Shift + F10`)
3. Sélectionnez votre appareil/émulateur
4. L'app s'installera et lancera automatiquement

### Via Ligne de Commande

```bash
# Installer l'APK de débogage
adb install app/build/outputs/apk/debug/app-debug.apk

# Ou forcer une réinstallation
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

### Installer un APK Existant

```bash
adb install chemin/vers/app.apk
```

## Configuration pour une Release Complète

### 1. Générer une Clé de Signature

```bash
keytool -genkey -v -keystore phenix-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias phenix
```

Répondez aux prompts avec vos informations.

### 2. Mettre à Jour build.gradle.kts

Ajoutez à la section `android { ... }` :

```kotlin
signingConfigs {
    create("release") {
        storeFile = file("../phenix-key.jks")
        storePassword = "votre_mot_de_passe"
        keyAlias = "phenix"
        keyPassword = "votre_mot_de_passe"
    }
}

buildTypes {
    release {
        signingConfig = signingConfigs.getByName("release")
        isMinifyEnabled = true
        proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
    }
}
```

### 3. Générer l'APK Signé

```bash
./gradlew assembleRelease
```

## Vérification de l'Installation

### Vérifier que l'App est Installée

```bash
adb shell pm list packages | grep com.phenix
```

### Lancer l'App via ADB

```bash
adb shell am start -n com.phenix.app/.MainActivity
```

### Voir les Logs en Temps Réel

```bash
adb logcat | grep com.phenix
```

## Tailles des APKs

- **Debug APK** : ~30-40 MB
- **Release APK (minified)** : ~15-25 MB

## Dépannage

### "Build Failed"

1. Nettoyez le cache : `./gradlew clean`
2. Vérifiez la configuration Firebase dans `google-services.json`
3. Assurez-vous que les dépendances sont téléchargées correctement

### "Installation Failed"

- Vérifiez si une ancienne version est installée : `adb uninstall com.phenix.app`
- Assurez-vous que l'appareil a assez d'espace (au moins 100 MB)
- Activez le débogage USB sur l'appareil

### "Signature Error"

- Assurez-vous que le fichier `google-services.json` est correct
- Régénérez le keystore si nécessaire

## Upload sur Google Play

1. Allez sur [Google Play Console](https://play.google.com/console)
2. Créez une nouvelle app
3. Suivez les étapes de configuration
4. Uploadez l'APK release signé
5. Remplissez les détails de l'app
6. Soumettez pour révision

## Configuration des Permissions

Tous les permissions requises sont déjà définies dans `AndroidManifest.xml` :
- INTERNET - Pour la connexion Firebase
- CAMERA - Pour la capture d'images
- READ/WRITE_EXTERNAL_STORAGE - Pour les images
- POST_NOTIFICATIONS - Pour les notifications

## Conseils de Performance

Pour réduire la taille de l'APK :

1. Activez le minification dans build.gradle.kts
2. Utilisez des ressources vecteur au lieu de bitmaps
3. Compressez les images
4. Supprimez les ressources non utilisées

## Support et Aide

Si vous rencontrez des problèmes :

1. Consultez le README.md
2. Vérifiez les logs avec `adb logcat`
3. Ouvrez une issue sur GitHub
4. Contactez le support

---

**Version** : 1.0.0  
**Date de Mise à Jour** : 2026
