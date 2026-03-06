# Quick Start Guide - Phénix

Un guide rapide pour démarrer le développement sur Phénix en 5 minutes.

## 🚀 Démarrage Rapide

### 1. Prérequis (5 minutes)
```bash
# Vérifiez que vous avez installé :
- Android Studio (dernière version)
- JDK 11+
- Git
```

### 2. Clonage et Configuration (2 minutes)
```bash
# Clonez le projet
git clone <repository>
cd Phenix

# Synchronisez Gradle
./gradlew clean build
```

### 3. Configuration Firebase (5 minutes)
```bash
# 1. Allez sur https://console.firebase.google.com
# 2. Créez un nouveau projet (phenix-app)
# 3. Téléchargez google-services.json
# 4. Placez le fichier dans le dossier app/
```

### 4. Lancer l'App (2 minutes)
```bash
# Option 1 : Via Android Studio
# File > Open > sélectionnez le dossier Phenix
# Run > Run 'app' (ou Shift+F10)

# Option 2 : Via Terminal
./gradlew installDebug
adb shell am start -n com.phenix.app/.MainActivity
```

### 5. Générer l'APK (1 minute)
```bash
# Debug APK
./gradlew assembleDebug

# Release APK
./gradlew assembleRelease
```

---

## 📁 Structure de Base à Connaître

```
com.phenix/
├── app/        → MainActivity et configuration
├── ui/         → Écrans Compose
├── model/      → Modèles de données
├── data/       → Services Firebase
└── utils/      → Extensions et utilitaires
```

---

## 🔑 Fichiers Importants

| Fichier | Description |
|---------|-------------|
| `AndroidManifest.xml` | Configuration de l'app |
| `build.gradle.kts` | Dépendances et configuration |
| `colors.xml` | Palette de couleurs |
| `strings.xml` | Textes (français) |
| `AuthService.kt` | Authentification Firebase |
| `MainActivity.kt` | Point d'entrée |

---

## 🛠️ Commandes Utiles

```bash
# Build et déploiement
./gradlew build              # Compile le projet
./gradlew clean              # Nettoie les builds
./gradlew assembleDebug      # Génère APK debug
./gradlew assembleRelease    # Génère APK release

# Tests et lint
./gradlew test               # Exécute les tests
./gradlew lint               # Vérifie le code

# Installation et lancement
./gradlew installDebug       # Installe l'APK
adb shell am start -n com.phenix.app/.MainActivity  # Lance l'app

# Logs
adb logcat | grep com.phenix # Affiche les logs

# Nettoyage
./gradlew clean build        # Nettoyage complet
```

---

## 🎯 Workflow de Développement Typique

### 1. Créer une Nouvelle Feature
```bash
git checkout -b feature/my-feature
```

### 2. Modifier le Code
```kotlin
// Exemple : Ajouter une fonction dans uma existant
fun myNewFunction() {
    // Code here
}
```

### 3. Builder et Tester
```bash
./gradlew build
./gradlew installDebug
# Tester manuellement on device
```

### 4. Commit et Push
```bash
git add .
git commit -m "feat: description of my feature"
git push origin feature/my-feature
```

### 5. Créer une Pull Request sur GitHub

---

## 🐛 Dépannage Rapide

### L'app plante au démarrage
```bash
# Nettoyer et rebuilder
./gradlew clean build
./gradlew installDebug

# Vérifier les logs
adb logcat | grep com.phenix
```

### Les dépendances não se téléchargent
```bash
# Effacer le cache Gradle
rm -rf ~/.gradle/caches
./gradlew clean build
```

### APK not installing
```bash
# Désinstaller l'ancienne version
adb uninstall com.phenix.app

# Réinstaller
./gradlew installDebug
```

---

## 📚 Ressources

- **Documentation Principale** : [README.md](README.md)
- **Guide de Build** : [BUILD_AND_DEPLOY.md](BUILD_AND_DEPLOY.md)
- **FAQ** : [FAQ.md](FAQ.md)
- **Sécurité** : [SECURITY.md](SECURITY.md)
- **Contribution** : [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 💡 Tips & Tricks

### Accélérer les Builds
```gradle
// Dans build.gradle.kts
android {
    compileOptions {
        // Activation de la compilation parallèle
        incremental = true
    }
}
```

### Debug en Temps Réel
```kotlin
// Logs utiles
Log.d("TAG", "Message de debug")
Log.e("TAG", "Erreur : ${exception.message}")
```

### Emulator Plus Rapide
```bash
# Utiliser l'accélération GPU
emulator -avd YourAVD -gpu host-gpu
```

---

## ⚡ Raccourcis Android Studio

| Action | Raccourci |
|--------|-----------|
| Build | Ctrl+F9 |
| Run | Shift+F10 |
| Debug | Shift+F9 |
| Lint | Ctrl+Alt+Shift+L |
| Reformat Code | Ctrl+Alt+L |
| Organize Imports | Ctrl+Alt+O |
| Find | Ctrl+F |

---

## 🎓 Prochains Pas

1. **Lire** [README.md](README.md) complet
2. **Comprendre** la structure dans [.github/copilot-instructions.md](.github/copilot-instructions.md)
3. **Explorer** le code existant
4. **Implémenter** votre première feature
5. **Tester** sur un device réel

---

## 📞 Aide et Support

- **Problème de Build** → Consultez [BUILD_AND_DEPLOY.md](BUILD_AND_DEPLOY.md)
- **Problème de Sécurité** → Consultez [SECURITY.md](SECURITY.md)
- **Question au Question** → Consultez [FAQ.md](FAQ.md)
- **Signaler un Bug** → Créez une issue GitHub

---

**Bon développement ! 🚀**

*Version* : 1.0.0 | *Date* : 2026-03-05
