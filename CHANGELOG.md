# Changelog - Phénix

Tous les changements notables de ce projet sont documentés dans ce fichier.

Le format est basé sur [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
et ce projet respecte le [Versioning Sémantique](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-03-05

### Ajouté
- ✨ Authentification complète (Email et Téléphone)
- ✨ Système de vérification OTP
- ✨ Gestion des profils utilisateur
- ✨ Système de publications (texte et images)
- ✨ Système de follow/unfollow
- ✨ Fil d'actualité personnalisé
- ✨ Messagerie privée en temps réel
- ✨ Interface Jetpack Compose moderne
- ✨ Intégration Firebase complète
- ✨ Palette de couleurs personnalisée
- 🔒 Règles de sécurité Firestore
- 📱 Support Android 6.0+ (API 24)
- 🧪 Structure de tests unitaires
- 📚 Documentation complète

### Infrastructure
- 🏗️ Architecture en couches (Presentation, Business, Data)
- 🔧 Configuration Gradle Kotlin DSL
- 🚀 GitHub Actions CI/CD
- 📦 Dépendances à jour

### Documentation
- 📖 README.md complet
- 📖 Guide BUILD_AND_DEPLOY.md
- 📖 Plan SECURITY.md
- 📖 Configuration DEPLOYMENT.md
- 📖 FAQ complet
- 📖 Guide CONTRIBUTING.md

---

## [Unreleased]

### Planifié
- [ ] Dark Mode
- [ ] Stories/Reels
- [ ] Video Messaging
- [ ] Live Streaming
- [ ] Group Chats
- [ ] Voice Notes
- [ ] End-to-End Encryption
- [ ] Multi-Language Support
- [ ] Offline Mode
- [ ] Push Notifications
- [ ] Analytics avancés

### Améliorations À Venir
- [ ] Performance optimization
- [ ] Image compression
- [ ] Pagination lazy loading
- [ ] Cache stratégique
- [ ] Synchronisation offline

---

## Directives de Contribution

Pour contribuer à ce projet, veuillez suivre le [CONTRIBUTING.md](CONTRIBUTING.md).

### Format de Commits
```
type(scope): subject

body

footer
```

### Types de Commits
- `feat` : Nouvelle fonctionnalité
- `fix` : Correction de bug
- `docs` : Documentation
- `style` : Format du code
- `refactor` : Refactorisation
- `test` : Tests
- `chore` : Configuration

---

## Notes de Version

### Version 1.0.0 (Release Initiale)
La première version stable de Phénix comprend :
- Authentification sécurisée
- Système social complet
- Messagerie temps réel
- Interface utilisateur moderne
- Support Firebase intégral

Cette version est prête pour :
✅ Le développement et le testing
✅ Le déploiement en APK
✅ La publication sur Google Play (avec configuration Firebase)
✅ La scalabilité avec Firebase

---

## Installation des Versions

### Depuis la Source
```bash
# Cloner une version spécifique
git clone -b v1.0.0 <repo-url>

# Ou checkout aprés clone
git checkout v1.0.0
```

### APKs Disponibles
- `app-debug.apk` : Pour développement et testing
- `app-release.apk` : Pour publication (nécessite signature)

---

## Changelog Détaillé

### 1.0.0 - [2026-03-05]

#### Ajouté
- Écran d'authentification dual (Email/Téléphone)
- Service d'authentification Firebase
- Service de gestion social (posts, follows)
- Service de messagerie
- Models de données (User, Post, Message, Conversation)
- Écrans Compose (Auth, Home, Profile, Messages, CreatePost)
- Palette de couleurs (Bleu/Blanc/Rose)
- Theme Material 3
- Navigation Bottom Tab
- Ressources strings françaises
- Dimensions et styles
- Extensions Kotlin utiles
- Constants et configuration globale
- PreferencesManager pour stockage local
- GitHub Actions Workflow
- Documentation complète
- Scripts de build (Shell et Batch)

#### Configuration
- Gradle Kotlin DSL
- Android SDK 34
- Jetpack Compose
- Firebase BOM synchronisé
- ProGuard/Minification
- Kotlin 1.9.0

#### Sécurité
- Validation des emails
- Validation des numéros de téléphone
- Validation des mots de passe
- Règles Firestore
- Permissions appropriées
- SharedPreferences options

#### Tests
- Structure pour tests unitaires
- Structure pour tests UI
- Test sample activity

---

## Support et Assistance

Pour des questions ou problèmes :
- Consultez [FAQ.md](FAQ.md)
- Créez une issue sur GitHub
- Consultez [SECURITY.md](SECURITY.md) pour les problèmes de sécurité
- Contactez le support : support@phenix-app.com

---

## Historique des Versions

| Version | Date | Notes |
|---------|------|-------|
| 1.0.0 | 2026-03-05 | Version initiale stable |

---

**Dernière mise à jour** : 2026-03-05
