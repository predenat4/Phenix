# Guide de Contribution au Projet Phénix

Merci de votre intérêt pour contribuer au projet Phénix ! Veuillez suivre les directives ci-dessous.

## Code de Conduite

Soyez respectueux et professionnel dans toutes les interactions avec l'équipe et les contributeurs.

## Comment Contribuer

### 1. Forker le Dépôt
```bash
git clone <your-fork-url>
cd Phenix
```

### 2. Créer une Branche
```bash
git checkout -b feature/nom-de-la-fonctionnalite
```

### 3. Faire vos Modifications
- Suivez les conventions de code du projet
- Écrivez du code lisible et bien commenté
- Testez vos modifications

### 4. Commiter vos Changements
```bash
git add .
git commit -m "Description claire du changement"
```

### 5. Pousser vers GitHub
```bash
git push origin feature/nom-de-la-fonctionnalite
```

### 6. Créer une Pull Request
- Décrivez clairement les changements apportés
- Listez les issues fermées
- Demandez une révision de code

## Conventions de Code

### Kotlin
- Utilisez camelCase pour les variables et fonctions
- Utilisez PascalCase pour les classes
- Commentez le code complexe
- Utilisez des data classes pour les modèles
- [Suivez la guide Kotlin](https://kotlinlang.org/docs/coding-conventions.html)

### Commits
Utilisez le format conventional commits :
```
type(scope): subject

body

footer
```

Exemples de types :
- `feat`: Nouvelle fonctionnalité
- `fix`: Correction de bug
- `docs`: Documentation
- `style`: Format du code
- `refactor`: Refactorisation
- `test`: Tests
- `chore`: Configuration

## Processus de Révision de Code

1. Au moins un mainteneur doit réviser votre PR
2. Les tests doivent passer
3. Le code doit suivre les conventions du projet
4. Les commentaires de révision doivent être adressés

## Signaler des Bugs

Utilisez GitHub Issues avec :
- Titre descriptif
- Description claire du problème
- Étapes pour reproduire
- Comportement attendu vs actuel
- Screenshots si applicable
- Environnement (Android version, emulator/device)

## Proposer des Fonctionnalités

Utilisez GitHub Issues avec :
- Description de la fonctionnalité
- Cas d'utilisation
- Implémentation suggérée (si possible)
- Alternatives considérées

## Questions ?

Si vous avez des questions, ouvrez une issue ou contactez l'équipe de développement.

---

Merci de contribuer à Phénix !
