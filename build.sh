#!/bin/bash
# Script de Build et Déploiement pour Phénix
# Usage: ./build.sh [debug|release|test|clean]

set -e

PROJECT_NAME="Phénix"
APP_NAME="com.phenix.app"
VERSION="1.0.0"

# Couleurs pour l'affichage
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Fonctions d'affichage
print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}================================${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Vérifier les prérequis
check_requirements() {
    print_header "Vérification des prérequis"
    
    if ! command -v gradle &> /dev/null && [ ! -f "gradlew" ]; then
        print_error "Gradle non trouvé"
        exit 1
    fi
    
    if ! command -v java &> /dev/null; then
        print_error "Java non trouvé"
        exit 1
    fi
    
    print_success "Prérequis vérifiés"
}

# Afficher l'aide
show_help() {
    echo "Usage: ./build.sh [command]"
    echo ""
    echo "Commands:"
    echo "  debug       - Construire l'APK debug"
    echo "  release     - Construire l'APK release"
    echo "  test        - Exécuter les tests univers"
    echo "  clean       - Nettoyer les builds précédents"
    echo "  run         - Installer et lancer l'app (debug)"
    echo "  logs        - Afficher les logs en temps réel"
    echo "  help        - Afficher cette aide"
    echo ""
}

# Build Debug
build_debug() {
    print_header "Build Debug APK"
    
    ./gradlew assembleDebug
    
    if [ $? -eq 0 ]; then
        print_success "Build Debug réussi"
        echo -e "${GREEN}APK généré : app/build/outputs/apk/debug/app-debug.apk${NC}"
    else
        print_error "Build Debug échoué"
        exit 1
    fi
}

# Build Release
build_release() {
    print_header "Build Release APK"
    
    ./gradlew assembleRelease
    
    if [ $? -eq 0 ]; then
        print_success "Build Release réussi"
        echo -e "${GREEN}APK généré : app/build/outputs/apk/release/app-release.apk${NC}"
    else
        print_error "Build Release échoué"
        exit 1
    fi
}

# Tests unitaires
run_tests() {
    print_header "Exécution des tests unitaires"
    
    ./gradlew test
    
    if [ $? -eq 0 ]; then
        print_success "Tests réussis"
    else
        print_warning "Certains tests ont échoué"
    fi
}

# Nettoyer
clean_build() {
    print_header "Nettoyage des builds précédents"
    
    ./gradlew clean
    
    if [ $? -eq 0 ]; then
        print_success "Nettoyage réussi"
    else
        print_error "Nettoyage échoué"
        exit 1
    fi
}

# Lancer l'app
run_app() {
    print_header "Installation et lancement de l'app"
    
    ./gradlew installDebug
    
    if [ $? -eq 0 ]; then
        print_success "App installée"
        
        # Vérifier si adb est disponible
        if command -v adb &> /dev/null; then
            print_header "Lancement de l'app"
            adb shell am start -n $APP_NAME/.MainActivity
            print_success "App lancée"
        else
            print_warning "adb non trouvé, lancez l'app manuellement"
        fi
    else
        print_error "Installation échouée"
        exit 1
    fi
}

# Afficher les logs
show_logs() {
    print_header "Affichage des logs en temps réel"
    print_warning "Appuyez sur Ctrl+C pour arrêter"
    
    adb logcat | grep com.phenix
}

# Lint
run_lint() {
    print_header "Exécution du Lint"
    
    ./gradlew lint
    
    if [ $? -eq 0 ]; then
        print_success "Lint réussi"
    else
        print_warning "Certains avertissements Lint trouvés"
    fi
}

# Vérifier l'espace disque
check_disk_space() {
    print_header "Vérification de l'espace disque"
    
    available=$(df . | awk 'NR==2 {print $4}')
    
    if [ $available -lt 500000 ]; then
        print_error "Espace disque insuffisant (< 500 MB)"
        return 1
    else
        print_success "Espace disque suffisant"
        return 0
    fi
}

# Afficher les informations du projet
show_info() {
    print_header "Informations du Projet"
    echo "Nom : $PROJECT_NAME"
    echo "Package : $APP_NAME"
    echo "Version : $VERSION"
    echo "Répertoire : $(pwd)"
    echo ""
}

# Menu principal
main() {
    clear
    
    show_info
    
    if [ $# -eq 0 ]; then
        show_help
        exit 0
    fi
    
    check_requirements
    check_disk_space
    
    case "$1" in
        debug)
            build_debug
            ;;
        release)
            build_release
            ;;
        test)
            run_tests
            ;;
        clean)
            clean_build
            ;;
        run)
            run_app
            ;;
        logs)
            show_logs
            ;;
        lint)
            run_lint
            ;;
        help)
            show_help
            ;;
        *)
            print_error "Commande inconnue : $1"
            show_help
            exit 1
            ;;
    esac
}

# Exécuter
main "$@"
