#!/usr/bin/env bash
# ======================== CONFIGURATION ========================
set -euo pipefail

# Lus directement sur GitHub : jsDelivr refuse parfois (403) les serveurs de GitHub Actions
UPSTREAM_URLS=(
    "https://raw.githubusercontent.com/lscambo13/ElegantFin/main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css"
    "https://raw.githubusercontent.com/mihaif7/elegantfin-jf12/main/Theme/ElegantFin-jf12-modern-latest.css"
    "https://raw.githubusercontent.com/lscambo13/ElegantFin/main/Theme/assets/add-ons/media-bar-plugin-support-latest-min.css"
)
# Classes d'ElegantFin / jf12 / Media Bar sur lesquelles le thème et l'extension BD s'appuient
UPSTREAM_CLASSES=(
    backgroundContainer withBackdrop withSectionTabs loginPage manualLoginForm visualLoginForm
    detailRibbon skip-button sectionTitle nameContainer parentName itemName
    cardScalable visualCardBox card-hoverable itemProgressBarForeground cardOverlayFab-primary cardOverlayButton-br
    detailButton btnPlay button-submit raised MuiAppBar-root MuiButton-colorPrimary
    button-container play-button detail-button favorite-button
    upNextContainer btnStartNow cardText-first overflowBackdropCard squareCard
    withTabs padded-bottom-page MuiButton-contained MuiButton-text portraitCard backdropCard originalTitle
)
THEME_FILE="${1:-Theme/ElegantSpider-latest.css}"
shift || true
UPSTREAM_FILES=("$@")
# =================================================


# ======================== FONCTIONS ========================
# --------------------- Récupération du CSS d'ElegantFin et du compagnon jf12 ---------------------
fetch_upstream() {
    if (( ${#UPSTREAM_FILES[@]} )); then
        cat "${UPSTREAM_FILES[@]}"
    else
        for url in "${UPSTREAM_URLS[@]}"; do
            # --retry-all-errors : une coupure passagère ne doit pas faire échouer le contrôle
            if ! curl -fsSL --retry 5 --retry-delay 5 --retry-all-errors "$url"; then
                echo "Téléchargement impossible : $url" >&2
                return 1 # sans ça, un échec passerait inaperçu dans la boucle
            fi
            echo
        done
    fi
}

# --------------------- Variables redéfinies par ElegantSpider (hors --es-*) ---------------------
theme_variables() {
    grep -oE '^\s*--[A-Za-z0-9-]+:' "$THEME_FILE" | tr -d ' :' | grep -v '^--es-' | sort -u
}
# =================================================


# ======================== VÉRIFICATION ========================
upstream_css="$(fetch_upstream)"
version="$(grep -oE 'ElegantFin v[0-9]+\.[0-9]+\.[0-9]+' <<< "$upstream_css" | head -n 1 || true)"
echo "Version d'ElegantFin : ${version:-inconnue}"
echo "version=${version:-inconnue}" >> "${GITHUB_OUTPUT:-/dev/null}"

missing=()
while read -r var; do
    # Une variable absente des deux fichiers veut dire qu'elle a été renommée ou supprimée
    grep -qE -- "${var}:" <<< "$upstream_css" || missing+=("$var")
done < <(theme_variables)

for class in "${UPSTREAM_CLASSES[@]}"; do
    grep -qE -- "[.#]${class}([^A-Za-z0-9_-]|$)" <<< "$upstream_css" || missing+=("classe ${class}")
done

if (( ${#missing[@]} )); then
    echo "Variables ou classes introuvables chez ElegantFin / jf12 :"
    printf '  %s\n' "${missing[@]}"
    printf '%s\n' "${missing[@]}" > missing-variables.txt
    exit 1
fi

echo "Toutes les variables et classes surveillées existent toujours."
# =================================================
