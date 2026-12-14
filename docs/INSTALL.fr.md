# ElegantSpider — Guide d'installation

[English](INSTALL.md) · **Français**

## Prérequis

| Composant | Versions prises en charge |
|---|---|
| Jellyfin | 10.11 et 12, affichages Moderne et Legacy (testé sur 10.11.11 et 12.4) |
| ElegantFin | v26.09.05 ou plus récent |
| Clients | Navigateurs web, application Android Jellyfin, application webOS |
| Mode du thème | `Sombre` (Paramètres → Affichage → Thème) |

## Installation & utilisation

### Option 1 — Pour tout le serveur (recommandé)

1. Ouvrez **Tableau de bord → Général → Personnalisation**.
2. Collez ceci dans la case **CSS personnalisé** :

```css
/* ElegantFin */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css");

/* Extension Media Bar d'ElegantFin : uniquement Jellyfin 12 avec le plugin Media Bar
   (sur 10.11, elle coupe le logo du film) */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/assets/add-ons/media-bar-plugin-support-latest-min.css");

/* Compagnon Jellyfin 12 d'ElegantFin (Jellyfin 12 uniquement) */
@import url("https://cdn.jsdelivr.net/gh/mihaif7/elegantfin-jf12@main/Theme/ElegantFin-jf12-modern-latest.css");

/* ElegantSpider */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@main/Theme/ElegantSpider-latest.css");

/* Extension BD d'ElegantSpider (optionnelle) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@main/Theme/ElegantSpider-comics.css");
```

3. Cliquez sur **Enregistrer**, puis rafraîchissez de force la page (**Ctrl + F5**).

### Option 2 — Pour votre compte uniquement

Collez le même code dans **Paramètres → Affichage → CSS personnalisé**.

### Option 3 — Version figée

Pour figer la version d'ElegantSpider (ElegantFin et ses compagnons continuent, eux, d'évoluer), remplacez `@main` par un tag :

```css
/* ElegantSpider */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.1/Theme/ElegantSpider-latest.css");

/* Extension BD (optionnelle) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.1/Theme/ElegantSpider-comics.css");
```

L'extension BD existe à partir de `v1.1.0`.

### Option 4 — Sans import par URL

Au lieu de charger ElegantSpider depuis internet à chaque visite, vous copiez son code directement dans Jellyfin. Utile si vous voulez modifier le CSS à la main, ou garder une copie d'ElegantSpider qui ne change jamais toute seule (ElegantFin, lui, continue d'évoluer). **En contrepartie, les mises à jour ne sont plus automatiques :** il faut recopier le fichier à chaque nouvelle version.

1. Ouvrez [`ElegantSpider-latest.css`](../Theme/ElegantSpider-latest.css) et cliquez sur l'icône **Copy raw file**, en haut à droite du code.
2. Dans la case **CSS personnalisé**, gardez les lignes `@import` d'ElegantFin (et du compagnon jf12 sur Jellyfin 12), mais **retirez la ligne `@import` d'`ElegantSpider-latest.css`**.
3. Collez le code **sous la dernière ligne `@import`** : CSS ignore un `@import` placé après une règle.
4. Enregistrez, puis rechargez la page avec Ctrl+F5.

```css
/* 1. Tous les @import en premier */
@import url("…ElegantFin…");
@import url("…compagnon jf12… (Jellyfin 12 uniquement)");
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@main/Theme/ElegantSpider-comics.css"); /* si vous voulez l'extension BD */

/* 2. Puis le code copié d'ElegantSpider-latest.css */
:root {
    --es-red: hsl(354, 82%, 50%);
    /* … la suite du fichier … */
```

L'extension BD reste en `@import`, car elle charge ses polices depuis le dépôt.

## Extension BD

`ElegantSpider-comics.css` donne à Jellyfin l'allure d'une bande dessinée :

- **Bangers** pour les titres et les boutons, **Outfit** pour le reste du texte
- boutons Lecture et de validation rouges, cerclés de blanc avec une ombre bleue franche
- boutons secondaires bleus, onglet actif rouge
- ombre bleue franche sur les cartes, barres de progression et mini boutons lecture du rouge au bleu
- bouton « Passer l'intro », titre de connexion et boutons Media Bar dans le même style

> **Titre de connexion :** ElegantFin l'écrit toujours en anglais. Pour le changer, ajoutez `:root { --loginPageText: "Votre texte"; }` après tous les `@import`.

Les polices sont servies depuis `assets/fonts/` par des chemins relatifs : rien d'autre à installer. Les deux sont sous licence SIL OFL 1.1.

## Personnalisation

Redéfinissez les variables après les imports. Une couleur et ses canaux `R G B` vont ensemble, sinon les lueurs gardent l'ancienne couleur :

```css
:root {
    --es-red: #e8172c;
    --es-red-rgb: 232 23 44;
    --es-blue: #1d4fd7;
    --es-blue-rgb: 29 79 215;
}
```

| Variable | Défaut | Rôle |
|---|---|---|
| `--es-red` | `hsl(354, 82%, 50%)` | Couleur d'accent principale |
| `--es-red-hover` | `hsl(354, 90%, 60%)` | Accent au survol |
| `--es-red-dark` | `hsl(354, 75%, 32%)` | Boutons de validation et barres de défilement |
| `--es-blue` | `hsl(224, 76%, 48%)` | Contour de sélection et ombres BD |
| `--es-blue-dark` | `hsl(226, 60%, 14%)` | Fond des cartes |
| `--es-navy` | `#070b18` | Point le plus sombre du fond |
| `--es-navy-2` | `#101a36` | Point le plus clair du fond |
| `--es-web` | SVG | Motif de toile ; `none` retire les deux toiles |
| `--es-webs` | SVG | Position et taille des deux toiles |

`--es-red-hover` et `--es-red-dark` sont des couleurs à part : changez-les aussi. Les teintes de fond de l'affichage Moderne de Jellyfin 12 sont les variables `--jf-palette-*` du fichier du thème.

| Variable BD | Défaut | Rôle |
|---|---|---|
| `--es-comic` | `"Bangers", "Impact", "Arial Black", sans-serif` | Police des titres et des boutons |
| `--es-hard-shadow` | `3px 3px 0 var(--es-blue)` | Ombre des boutons |
| `--es-hard-shadow-big` | `6px 6px 0 var(--es-blue)` | Ombre au survol |

Toutes les options d'ElegantFin fonctionnent toujours.

## Suivre les mises à jour d'ElegantFin

ElegantSpider ne copie jamais le code d'ElegantFin : on l'importe depuis son URL `@main`. Le risque est qu'ElegantFin renomme une variable ou une classe, et une GitHub Action le surveille :

| Quand | Ce qu'elle fait |
|---|---|
| Chaque lundi | Télécharge la dernière version d'ElegantFin, du compagnon jf12 et de l'extension Media Bar, puis vérifie les variables redéfinies et les classes surveillées |
| Élément manquant | Ouvre une issue avec la liste (pas si seul le téléchargement a échoué) |
| Après un push dans `Theme/` | Lance la vérification et vide le cache jsDelivr des deux fichiers |

Pour la lancer en local : `bash scripts/check-elegantfin.sh`.

## Dépannage

<details>
<summary><b>Les couleurs restent indigo</b></summary>

> - ElegantSpider est chargé avant ElegantFin : placez sa ligne `@import` en dessous.
> - Votre thème est sur **Clair** : passez-le sur **Sombre**.

</details>

<details>
<summary><b>Je vois encore l'ancienne version</b></summary>

> - jsDelivr et votre navigateur peuvent garder `@main` en cache jusqu'à une semaine.
> - Sur le web, faites **Ctrl + F5**. Dans les applications, déconnectez-vous puis reconnectez-vous.

</details>

<details>
<summary><b>Les icônes sont cassées sur ma TV LG</b></summary>

> Ajoutez ceci à la fin de la case CSS personnalisé :
>
> ```css
> :root {
>     --iconPack: 'Material Icons';
> }
> ```

</details>

<details>
<summary><b>Android TV ou Jellyfin Media Player ?</b></summary>

> - L'application officielle Android TV ne prend pas en charge le CSS personnalisé.
> - Jellyfin Media Player (Qt 5) n'est pas pris en charge par ElegantFin, donc pas par ElegantSpider.

</details>

## Structure du projet

```text
ElegantSpider/
├── .github/workflows/elegantfin-watch.yml   # vérification hebdomadaire avec ElegantFin
├── assets/
│   ├── colors/                              # pastilles de couleur du README
│   ├── fonts/                               # Bangers et Outfit, avec leurs licences
│   ├── logo.png
│   └── screenshots/
├── docs/
│   ├── INSTALL.md
│   └── INSTALL.fr.md
├── scripts/check-elegantfin.sh
├── Theme/
│   ├── ElegantSpider-comics.css             # extension optionnelle
│   └── ElegantSpider-latest.css             # le thème
├── CHANGELOG.md
├── CONTRIBUTING.md
├── elegantspider.yaml                       # fiche awesome-jellyfin
├── LICENSE
├── README.md
└── README.fr.md
```
