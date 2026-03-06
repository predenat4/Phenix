# Phénix App Development Instructions

This Android application project follows specific conventions for development and maintenance.

## Project Structure
- **Package**: `com.phenix.app`
- **Min SDK**: 24
- **Target SDK**: 34
- **Build System**: Gradle (Kotlin DSL)
- **UI Framework**: Jetpack Compose

## Code Style & Conventions

### Kotlin Conventions
- Use camelCase for variables and functions
- PascalCase for classes and interfaces
- Use data classes for model objects
- Explicit type annotations for public APIs
- No wildcard imports

### Compose Guidelines
- One Composable per file (unless closely related)
- File names should match the Composable name (HomeScreen.kt)
- Include kdoc comments for all public Composables
- Use preview annotations for composables

### File Organization
```
com.phenix.app    - Main application class
com.phenix.ui     - All Compose screens and UI components
com.phenix.model  - Data classes and models
com.phenix.data   - Firebase services and data repositories
com.phenix.utils  - Helper functions and extensions
```

## Firebase Configuration

### Required Services
- Firebase Authentication (Email & Phone)
- Cloud Firestore (User profiles, Posts, Messages)
- Realtime Database (Optional - for real-time features)
- Storage (Profile images, Post images)

### Firestore Collections
- `users` - User profiles and account data
- `posts` - Posts with content and metadata
- `conversations` - Conversation metadata
- `conversations/{conversationId}/messages` - Individual messages

## Development Guidelines

### Adding New Features
1. Create models in `model/`
2. Implement service logic in `data/`
3. Create UI screens in `ui/`
4. Update navigation in `MainActivity`
5. Add proper error handling and logging

### Debugging
- Use Logcat with `com.phenix` filter
- Set breakpoints in Android Studio debugger
- Test on emulator and real devices

### Testing
- Write unit tests in `src/test/`
- Write UI tests in `src/androidTest/`
- Use Compose testing library for UI tests

## Required Dependencies Updates

Before building, ensure:
1. Google Play Services is up to date
2. Firebase libraries are aligned in versions
3. Compose BOM is synchronized

## Build Commands

```bash
# Debug build
./gradlew assembleDebug

# Release build (requires signing configuration)
./gradlew assembleRelease

# Run tests
./gradlew test

# Generate APK
./gradlew build

# Clean build
./gradlew clean
```

## Important Notes

- Firebase credentials should be kept in `google-services.json`
- Never commit sensitive keys to version control
- Color palette and theme should use resources in `values/colors.xml`
- String resources should be in `values/strings.xml`
- Always use `colorResource()` and `stringResource()` in Compose

## Deployment Checklist

- [ ] Update version in `build.gradle.kts`
- [ ] Test on Android 6.0+ (API 24)
- [ ] Verify Firebase configuration
- [ ] Create signed APK for release
- [ ] Test on physical devices
- [ ] Verify permissions in AndroidManifest.xml
