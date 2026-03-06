# FAQ - Phénix Réseau Social

## Questions Fréquemment Posées

### Installation et Configuration

**Q: Quels sont les prérequis pour installer Phénix?**
A: Vous avez besoin d'Android 6.0+ (API 24), Android Studio Flamingo ou plus récent, et un compte Firebase configuré.

**Q: Comment configurer Firebase?**
A: 
1. Visitez [Firebase Console](https://console.firebase.google.com)
2. Créez un nouveau projet
3. Téléchargez `google-services.json`
4. Placez le fichier dans le dossier `app/`

**Q: Comment générer un APK pour tester?**
A: 
```bash
./gradlew assembleDebug
```
L'APK se situe dans `app/build/outputs/apk/debug/app-debug.apk`

### Fonctionnalités

**Q: Comment s'inscrire dans Phénix?**
A: Lancez l'app, cliquez sur "S'inscrire", entrez votre email ou téléphone, puis vérifiez le code envoyé.

**Q: Puis-je changer mon nom d'utilisateur?**
A: Oui, mais seulement après 20 jours suivant votre inscription ou votre dernier changement.

**Q: Comment supprimer un compte?**
A: Allez dans Paramètres > Compte > Supprimer le compte. Cette action est irréversible.

**Q: Comment bloquer un utilisateur?**
A: Visitez le profil de l'utilisateur, cliquez sur les trois points, et sélectionnez "Bloquer".

**Q: Comment activer les notifications?**
A: Allez dans Paramètres > Notifications et activez les notifications souhaitées.

### Messagerie

**Q: Les messages sont-ils chiffrés?**
A: Oui, tous les messages sont transmis de manière sécurisée via Firebase.

**Q: Puis-je supprimer un message envoyé?**
A: Actuellement, la suppression des messages n'est pas supportée.

**Q: Comment quitter une conversation?**
A: Glissez la conversation vers la gauche et cliquez sur "Supprimer".

### Sauvegardes et Données

**Q: Mes données sont-elles sauvegardées?**
A: Oui, toutes vos données sont stockées sécurisément sur Firebase Cloud.

**Q: Comment exporter mes données?**
A: Cette fonctionnalité n'est pas encore disponible. Un ajout futur est prévu.

### Dépannage

**Q: L'app plante au démarrage**
A: 
- Assurez-vous que Firebase est correctement configuré
- Vérifiez que `google-services.json` est dans le dossier `app/`
- Nettoyez le build : `./gradlew clean build`

**Q: Je ne reçois pas les codes de vérification**
A: 
- Vérifiez que votre numéro/email est correct
- Regardez dans le dossier spam
- Attendez quelques secondes avant de réessayer

**Q: Les images ne se chargent pas**
A: 
- Vérifiez votre connexion Internet
- Assurez-vous que Firebase Storage est activé
- Effacez le cache de l'app

**Q: Le fil d'actualité est vide**
A: 
- Vous n'avez pas encore suivi d'utilisateurs. Cherchez et suivez d'autres utilisateurs.
- Attendez que les utilisateurs que vous suivez publient du contenu

### Performance

**Q: Pourquoi l'app est-elle lente?**
A: 
- Assurez-vous d'avoir une bonne connexion Internet
- Fermer les autres applications
- Redémarrer votre téléphone
- Mettre à jour l'app vers la dernière version

**Q: Combien d'espace disque faut-il?**
A: L'app nécessite environ 50 MB d'espace libre minimal.

### Sécurité

**Q: Mes informations personnelles sont-elles sûres?**
A: Oui, Phénix respecte les standards de sécurité OWASP et utilise le chiffrement HTTPS.

**Q: Qui peut voir mon profil?**
A: Par défaut, votre profil est public. Vous pouvez modifier cela dans Paramètres > Confidentialité.

**Q: Comment réinitialiser mon mot de passe?**
A: Sur l'écran de connexion, cliquez sur "Mot de passe oublié" et suivez les instructions.

### Développement

**Q: Comment contribuer au projet?**
A: Lisez [CONTRIBUTING.md](CONTRIBUTING.md) pour les directives de contribution.

**Q: Où puis-je signaler un bug?**
A: Créez une issue sur GitHub avec les détails du problème.

**Q: Comment proposer une nouvelle fonctionnalité?**
A: Créez une issue GitHub avec la description et les cas d'utilisation.

**Q: Quels outils sont utilisés?**
A: 
- Android Studio
- Kotlin
- Jetpack Compose
- Firebase
- Gradle

### Support

**Q: Où trouver de l'aide?**
A: 
- Consultez cette FAQ
- Créez une issue GitHub
- Contactez l'équipe de support

**Q: Comment mettre à jour l'app?**
A: 
- Sur Google Play : Appuyez sur le bouton de mise à jour
- Depuis source : `git pull && ./gradlew build`

---

Vous n'avez pas trouvé la réponse? [Créez une issue](https://github.com/phenix/issues) ou contactez le support.
