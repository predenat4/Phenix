# Plan de Sécurité - Application Phénix

## Vue d'Ensemble de la Sécurité

L'application Phénix suit les meilleures pratiques de sécurité Android et les directives OWASP.

## Authentification et Autorisation

### Firebase Authentication
- Email et authentification par téléphone
- Vérification OTP par email/SMS
- Tokens JWT automatiquement gérés
- Sessions sécurisées persistantes

### Contrôle d'Accès
```
- GET /users/{id} → Authentifié
- POST /posts → Authentifié
- DELETE /posts/{id} → Propriétaire ou Admin
- GET /messages → Authentifié
```

## Chiffrement des Données

### En Transit
- TLS 1.2+ pour toutes les connexions réseau
- Certificates pinging validé
- Perfect forward secrecy activé

### Au Repos
- SharedPreferences chiffrées
- Firebase Firestore avec règles de sécurité
- Stockage des images sécurisé via Firebase Storage
- Aucun mot de passe stocké localement

## Données Personnelles

### PII Handling
- Minimisation de la collecte de données
- Consentement explicite pour la collecte
- Droit à l'oubli configurable
- Conformité RGPD

### Données Sensibles
```
- Email → Nécessaire pour l'authentification
- Téléphone → Optionnel, pour la vérification
- Localisation → Non collectée
- Historique complet → Chiffré et sécurisé
```

## Validation et Sanitization

### Entrées Utilisateur
```kotlin
// Validation stricte
fun validateEmail(email: String): Boolean = email.isValidEmail()
fun validatePhone(phone: String): Boolean = phone.isValidPhoneNumber()
fun validatePassword(password: String): Boolean = password.isStrongPassword()
```

### Protection XSS
- Pas de contenu web direct
- Tous les textes échappés dans Compose
- HTML/JavaScript désactivé

### Injection SQL
- Utilisation de Firestore (pas de SQL)
- Requêtes paramétrées
- ORM avec Firestore security rules

## Règles de Sécurité Firestore

```firebase-security-rule
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users: Accessible à l'utilisateur et admins
    match /users/{userId} {
      allow read: if request.auth.uid == userId || 
                     get(/databases/$(database)/documents/users/$(request.auth.uid)).data.isAdmin == true;
      allow write: if request.auth.uid == userId;
      allow delete: if request.auth.uid == userId;
    }
    
    // Posts: Publics (read), privés (write/delete)
    match /posts/{postId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.userId;
    }
    
    // Messages: Privés
    match /conversations/{conversationId}/messages/{messageId} {
      allow read: if request.auth.uid in resource.data.participants;
      allow create: if request.auth.uid in request.resource.data.participants;
      allow delete: if request.auth.uid == resource.data.senderId;
    }
    
    // Conversations: Accès limité
    match /conversations/{conversationId} {
      allow read: if request.auth.uid in resource.data.participants;
      allow write: if request.auth.uid in resource.data.participants;
    }
  }
}
```

## Permissions Android

### Demandées
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

### Justification
- **INTERNET** : Connexion à Firebase
- **CAMERA** : Prise de photos de profil/posts
- **STORAGE** : Sélection d'images de la galerie
- **NOTIFICATIONS** : Notifications de messages

### Runtime Permissions
```kotlin
- Demandées au runtime pour Android 6.0+
- Stockage en ResultContract
- Gestion gracieuse si refusées
```

## Prévention des Attaques

### OWASP Top 10

1. **Broken Access Control**
   - Vérification UID sur chaque opération
   - Firestore rules appliquées

2. **Cryptographic Failures**
   - TLS 1.2+ obligatoire
   - Pas de hardcoded secrets

3. **Injection**
   - Pas de SQL (utilise Firestore)
   - Validation de toutes les entrées

4. **Insecure Design**
   - Architecture en couches
   - Principes de moindre privilège

5. **Security Misconfiguration**
   - Configurations sécurisées par défaut
   - Secrets dans variables d'env

6. **Vulnerable Components**
   - Dépendances à jour régulièrement
   - Scanning des vulnérabilités

7. **Authentication Failures**
   - Firebase Auth gère les sessions
   - 2FA possible avec SMS

8. **Software & Data Integrity**
   - APK signé avec clé privée
   - Validation des checksums

9. **Logging & Monitoring**
   - Firebase Crashlytics
   - Analytics de sécurité

10. **SSRF**
    - Validation des URLs
    - Whitelist de domaines

## Incident Response

### Procédure
1. Identifier et isoler le problème
2. Documenter les détails
3. Notifier les utilisateurs affectés
4. Corriger la vulnérabilité
5. Déployer la correction
6. Effectuer une analyse post-incident

### Escalade
- Niveau 1 : Bug de sécurité mineur
- Niveau 2 : Fuite de données personnelles
- Niveau 3 : Perte de service
- Niveau 4 : Compromission critique

## Audits de Sécurité

### Mensuels
- Analyse des logs de sécurité
- Scan de dépendances
- Vérification des règles Firestore

### Trimestriels
- Audit de code complet
- Test de pénétration interne
- Analyse de risque

### Annuels
- Audit de sécurité externe
- Test de pénétration complet
- Conformité réglementaire

## Bonnes Pratiques pour les Développeurs

### Code Secure par Défaut
```kotlin
// Toujours valider
if (!email.isValidEmail()) return Error("Invalid email")

// Jamais de secrets en dur
private val apiKey = BuildConfig.API_KEY

// Utiliser les APIs sécurisées
// val securePrefs = encryptedSharedPreferences
```

### Commits de Sécurité
- Jamais commiter de secrets
- Code review obligatoire
- Tests de sécurité avant merge

## Ressources

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Android Security & Privacy Guide](https://developer.android.com/privacy)
- [Firebase Security Rules](https://firebase.google.com/docs/rules)
- [Firebase Authentication](https://firebase.google.com/docs/auth)

---

**Dernière Mise à Jour** : 2026-03-05  
**Responsable** : Security Team  
**Révision Suivante** : 2026-06-05
