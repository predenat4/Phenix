@echo off
REM Script de Build et Déploiement pour Phénix (Windows)
REM Usage: build.bat [debug|release|test|clean]

setlocal enabledelayedexpansion

set PROJECT_NAME=Phénix
set APP_NAME=com.phenix.app
set VERSION=1.0.0

REM Vérifier si un argument est fourni
if "%1"=="" (
    call :show_help
    exit /b 0
)

REM Vérifications préalables
call :check_requirements

REM Traiter la commande
if "%1"=="debug" (
    call :build_debug
) else if "%1"=="release" (
    call :build_release
) else if "%1"=="test" (
    call :run_tests
) else if "%1"=="clean" (
    call :clean_build
) else if "%1"=="run" (
    call :run_app
) else if "%1"=="logs" (
    call :show_logs
) else if "%1"=="lint" (
    call :run_lint
) else if "%1"=="help" (
    call :show_help
) else (
    echo Commande inconnue : %1
    call :show_help
    exit /b 1
)

exit /b 0

REM ============ Fonctions ============

:show_help
echo Usage: build.bat [command]
echo.
echo Commands:
echo   debug       - Construire l'APK debug
echo   release     - Construire l'APK release
echo   test        - Exécuter les tests unitaires
echo   clean       - Nettoyer les builds précédents
echo   run         - Installer et lancer l'app (debug)
echo   logs        - Afficher les logs en temps réel
echo   lint        - Exécuter le lint
echo   help        - Afficher cette aide
echo.
exit /b 0

:check_requirements
echo [*] Vérification des prérequis...
where gradle >nul 2>nul
if %errorlevel% neq 0 (
    echo [X] gradle not found - install Gradle globally or use Android Studio
    exit /b 1
)
echo [+] Prérequis vérifiés
exit /b 0

:build_debug
echo.
echo ================================
echo Build Debug APK
echo ================================
echo.
call gradle assembleDebug
if %errorlevel% equ 0 (
    echo.
    echo [+] Build Debug réussi
    echo [+] APK généré : app\build\outputs\apk\debug\app-debug. apk
) else (
    echo [X] Build Debug échoué
    exit /b 1
)
exit /b 0

:build_release
echo.
echo ================================
echo Build Release APK
echo ================================
echo.
call gradle assembleRelease
if %errorlevel% equ 0 (
    echo.
    echo [+] Build Release réussi
    echo [+] APK généré : app\build\outputs\apk\release\app-release.apk
) else (
    echo [X] Build Release échoué
    exit /b 1
)
exit /b 0

:run_tests
echo.
echo ================================
echo Exécution des tests unitaires
echo ================================
echo.
call gradle test
if %errorlevel% equ 0 (
    echo [+] Tests réussis
) else (
    echo [!] Certains tests ont échoué
)
exit /b 0

:clean_build
echo.
echo ================================
echo Nettoyage des builds précédents
echo ================================
echo.
call gradle clean
if %errorlevel% equ 0 (
    echo [+] Nettoyage réussi
) else (
    echo [X] Nettoyage échoué
    exit /b 1
)
exit /b 0

:run_app
echo.
echo ================================
echo Installation et lancement de l'app
echo ================================
echo.
call gradle installDebug
if %errorlevel% equ 0 (
    echo [+] App installée
    echo [*] Lancement de l'app...
    adb shell am start -n %APP_NAME%/.MainActivity
    if %errorlevel% equ 0 (
        echo [+] App lancée
    ) else (
        echo [!] adb non trouvé, lancez l'app manuellement
    )
) else (
    echo [X] Installation échouée
    exit /b 1
)
exit /b 0

:show_logs
echo.
echo ================================
echo Affichage des logs en temps réel
echo ================================
echo [!] Appuyez sur Ctrl+C pour arrêter
echo.
adb logcat | find "com.phenix"
exit /b 0

:run_lint
echo.
echo ================================
echo Exécution du Lint
echo ================================
echo.
call gradlew.bat lint
if %errorlevel% equ 0 (
    echo [+] Lint réussi
) else (
    echo [!] Certains avertissements Lint trouvés
)
exit /b 0
