<div align="center">

<h1 align="center">
<br>
<a href="https://github.com/StarKev"><img src="./assets/logo.png" alt="Icône ElegantSpider" width="140"></a>
<br>
<b>ElegantSpider</b>
<br>
</h1>

*Habille ton Jellyfin avec élégance, aux couleurs de l'araignée.*

[English](./README.md) · **Français**

[![Version](https://img.shields.io/badge/version-1.2.1-E8172C.svg)](https://github.com/StarKev/ElegantSpider/releases)
[![Jellyfin](https://img.shields.io/badge/Jellyfin-10.11%20%7C%2012-00A4DC.svg)](https://jellyfin.org/)
[![ElegantFin](https://img.shields.io/badge/ElegantFin-v26.09.05%2B-1D4FD7.svg)](https://github.com/lscambo13/ElegantFin)
[![jsDelivr](https://img.shields.io/jsdelivr/gh/hm/StarKev/ElegantSpider?label=jsDelivr%20hits&color=E8172C)](https://www.jsdelivr.com/package/gh/StarKev/ElegantSpider)
[![Licence](https://img.shields.io/badge/licence-GPL--2.0-lightgrey.svg)](./LICENSE)

[**Installer**](#installation--utilisation) · [**Fonctionnalités**](#fonctionnalités) · [**Couleurs**](#couleurs) · [**Documentation**](#documentation) · [**Changelog**](./CHANGELOG.md)

</div>

---

## Description

**ElegantSpider** est un thème de couleurs rouge et bleu nuit pour **Jellyfin**, inspiré des couleurs de Spider-Man et construit comme une couche par-dessus **[ElegantFin](https://github.com/lscambo13/ElegantFin)**.

Il ne copie ni ne remplace ElegantFin : il redéfinit ses variables de couleur et corrige les quelques couleurs qu'ElegantFin écrit en dur. La mise en page, les animations et les correctifs viennent toujours d'ElegantFin, donc ses mises à jour continuent d'arriver automatiquement. ElegantSpider est un thème de fan et ne contient aucun logo ni visuel officiel.

## Fonctionnement

1. **ElegantFin** donne à Jellyfin sa mise en page moderne.
2. Le **[compagnon jf12](https://github.com/mihaif7/elegantfin-jf12)** l'adapte à l'affichage Moderne de Jellyfin 12.
3. **ElegantSpider**, chargé en dernier, recolore tout en rouge et bleu nuit et ajoute deux toiles en filigrane. L'**extension BD** optionnelle va plus loin avec des polices, des boutons et des ombres de bande dessinée.

## Fonctionnalités

| # | Fonctionnalité | Description |
|---|----------------|-------------|
| 1 | Fond bleu nuit | Dégradé marine avec une lueur rouge (en haut à droite) et une lueur bleue (en bas à gauche) |
| 2 | Toiles en filigrane | Deux toiles (en haut à droite et en bas à gauche) dessinées en SVG, réduites sur les écrans étroits, conservées par-dessus les images de fond |
| 3 | Accent rouge | Boutons Lecture, onglets actifs et cases à cocher en rouge vif |
| 4 | Progression rouge | Barres de reprise et barre de lecture du lecteur |
| 5 | Survol des cartes | Contour rouge et lueur douce sur les affiches (desktop) |
| 6 | Surfaces assorties | En-tête, menu latéral, menus, cadre de connexion, bordures et tableaux teintés bleu nuit |
| 7 | Extension BD | Titres en Bangers, texte en Outfit, boutons BD, ombres bleues franches, progression du rouge au bleu |
| 8 | Personnalisation | Quelques variables `--es-*` recolorent le thème |
| 9 | Léger | Aucune image à télécharger, aucun JavaScript |

## Couleurs

| Aperçu | Couleur | Code | Variable | Utilisation |
|:---:|---|---|---|---|
| <img src="./assets/colors/red.svg" alt="Rouge" width="96"> | Rouge | `#e8172c` | `--es-red` | Accent principal : boutons Lecture, onglets actifs, progression |
| <img src="./assets/colors/red-hover.svg" alt="Rouge survol" width="96"> | Rouge survol | `#f53d50` | `--es-red-hover` | Accent au survol |
| <img src="./assets/colors/red-dark.svg" alt="Rouge sombre" width="96"> | Rouge sombre | `#8f1421` | `--es-red-dark` | Boutons de validation et barres de défilement |
| <img src="./assets/colors/blue.svg" alt="Bleu" width="96"> | Bleu | `#1d4fd7` | `--es-blue` | Contour de sélection, lueur bleue, ombres BD |
| <img src="./assets/colors/blue-dark.svg" alt="Bleu sombre" width="96"> | Bleu sombre | `#0e1839` | `--es-blue-dark` | Fond des cartes |
| <img src="./assets/colors/navy.svg" alt="Bleu nuit" width="96"> | Bleu nuit | `#070b18` | `--es-navy` | Point le plus sombre du fond |
| <img src="./assets/colors/navy-2.svg" alt="Bleu nuit clair" width="96"> | Bleu nuit clair | `#101a36` | `--es-navy-2` | Point le plus clair du fond |

Pour les changer, voyez la [personnalisation](./docs/INSTALL.fr.md#personnalisation).

## Aperçu

Capturé avec ElegantSpider 1.2.0 dans l'[aperçu des thèmes d'awesome-jellyfin](https://awesome-jellyfin.github.io/themes/) (Jellyfin 12.4, affichage Moderne), avec ElegantFin v26.09.05 et le compagnon jf12.

| Ordinateur | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/comics-home-desktop.webp" alt="Accueil — ordinateur" width="600"><br><strong>Accueil, avec l'extension BD</strong></div> | <div align="center"><img src="./assets/screenshots/comics-home-mobile.webp" alt="Accueil — mobile" width="175"></div> |

<details>
<summary><b>💻📱 Sans l'extension BD (thème de base)</b></summary>
<br>

| Ordinateur | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/login-desktop.webp" alt="Page de connexion — ordinateur" width="600"><br><strong>Page de connexion</strong></div> | <div align="center"><img src="./assets/screenshots/login-mobile.webp" alt="Page de connexion — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/home-desktop.webp" alt="Accueil — ordinateur" width="600"><br><strong>Accueil</strong></div> | <div align="center"><img src="./assets/screenshots/home-mobile.webp" alt="Accueil — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movies-desktop.webp" alt="Bibliothèque de films — ordinateur" width="600"><br><strong>Bibliothèque de films</strong></div> | <div align="center"><img src="./assets/screenshots/movies-mobile.webp" alt="Bibliothèque de films — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movie-desktop.webp" alt="Fiche d'un film — ordinateur" width="600"><br><strong>Fiche d'un film</strong></div> | <div align="center"><img src="./assets/screenshots/movie-mobile.webp" alt="Fiche d'un film — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/series-desktop.webp" alt="Fiche d'une série — ordinateur" width="600"><br><strong>Fiche d'une série</strong></div> | <div align="center"><img src="./assets/screenshots/series-mobile.webp" alt="Fiche d'une série — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/guide-desktop.webp" alt="Guide TV — ordinateur" width="600"><br><strong>Guide TV</strong></div> | <div align="center"><img src="./assets/screenshots/guide-mobile.webp" alt="Guide TV — mobile" width="175"></div> |

</details>

<details>
<summary><b>💻📱 Avec l'extension BD</b></summary>
<br>

| Ordinateur | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/comics-login-desktop.webp" alt="Page de connexion — ordinateur" width="600"><br><strong>Page de connexion</strong></div> | <div align="center"><img src="./assets/screenshots/comics-login-mobile.webp" alt="Page de connexion — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-home-desktop.webp" alt="Accueil — ordinateur" width="600"><br><strong>Accueil</strong></div> | <div align="center"><img src="./assets/screenshots/comics-home-mobile.webp" alt="Accueil — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-movies-desktop.webp" alt="Bibliothèque de films — ordinateur" width="600"><br><strong>Bibliothèque de films</strong></div> | <div align="center"><img src="./assets/screenshots/comics-movies-mobile.webp" alt="Bibliothèque de films — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-movie-desktop.webp" alt="Fiche d'un film — ordinateur" width="600"><br><strong>Fiche d'un film</strong></div> | <div align="center"><img src="./assets/screenshots/comics-movie-mobile.webp" alt="Fiche d'un film — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-series-desktop.webp" alt="Fiche d'une série — ordinateur" width="600"><br><strong>Fiche d'une série</strong></div> | <div align="center"><img src="./assets/screenshots/comics-series-mobile.webp" alt="Fiche d'une série — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-guide-desktop.webp" alt="Guide TV — ordinateur" width="600"><br><strong>Guide TV</strong></div> | <div align="center"><img src="./assets/screenshots/comics-guide-mobile.webp" alt="Guide TV — mobile" width="175"></div> |

</details>

## Installation & utilisation

### Option 1 — Pour tout le serveur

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

Pour figer la version d'ElegantSpider (ElegantFin et ses compagnons continuent, eux, d'évoluer), remplacez les lignes d'ElegantSpider par celles-ci (retirez les lignes de l'extension si vous ne l'utilisez pas) :

```css
/* ElegantSpider */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.1/Theme/ElegantSpider-latest.css");

/* Extension BD (optionnelle) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.1/Theme/ElegantSpider-comics.css");
```

### Option 4 — Sans import par URL

Au lieu de charger ElegantSpider depuis internet à chaque visite, vous copiez son code directement dans Jellyfin. Utile si vous voulez modifier le CSS à la main, ou garder une copie d'ElegantSpider qui ne change jamais toute seule (ElegantFin, lui, continue d'évoluer). **En contrepartie, les mises à jour ne sont plus automatiques :** il faut recopier le fichier à chaque nouvelle version.

1. Ouvrez [`ElegantSpider-latest.css`](./Theme/ElegantSpider-latest.css) et cliquez sur l'icône **Copy raw file**, en haut à droite du code.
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

> **Important :** ElegantSpider doit toujours être chargé **après** ElegantFin et le compagnon jf12, et l'extension BD après ElegantSpider. Si les couleurs restent indigo, vérifiez l'ordre des imports. Gardez le thème sur **Sombre** dans Paramètres → Affichage.

Toutes les variables, le détail de l'extension BD et le dépannage sont dans le [guide d'installation](./docs/INSTALL.fr.md).

## Documentation

- [Guide d'installation](./docs/INSTALL.fr.md) — toutes les options d'installation, extension BD, variables, suivi des mises à jour d'ElegantFin, dépannage, structure du projet
- [Changelog](./CHANGELOG.md)
- [Contribuer](./CONTRIBUTING.md)

## Soutenir le projet

Si ElegantSpider vous plaît, pensez à mettre une étoile au dépôt GitHub, et à soutenir aussi **[ElegantFin](https://github.com/lscambo13/ElegantFin)** : tout le travail de design vient de lui.

## Crédits

- **[ElegantFin](https://github.com/lscambo13/ElegantFin)** par [lscambo13](https://github.com/lscambo13) : le thème de base
- **[ElegantFin for Jellyfin 12](https://github.com/mihaif7/elegantfin-jf12)** par [mihaif7](https://github.com/mihaif7) : la prise en charge de l'affichage Moderne
- **Bangers** des auteurs du projet Bangers et **Outfit** des auteurs du projet Outfit : polices de l'extension BD, [SIL OFL 1.1](./assets/fonts/README.md)
- Les **captures** montrent une bibliothèque de démonstration : des films libres de [Blender Studio](https://studio.blender.org/films/) (*Agent 327*, *Big Buck Bunny*, *Caminandes*, *Charge*, *Coffee Run*, *Cosmos Laundromat*, *The Daily Dweebs*, *Elephants Dream*, *Glass Half*, *Sintel*, *Spring*, *Sprite Fright*, *Tears of Steel*, *Wing It!*), d'autres films sous licence libre (*The Cosmonaut*, *Nasty Old People*, *Sita Sings the Blues*, *Star Wreck: In the Pirkinning*, *Valkaama*) et la série *Pioneer One*. Les affiches et visuels appartiennent à leurs auteurs respectifs

## Auteur

| [StarKev](https://github.com/StarKev) |
|---------------------------------------|
| [![StarKev](https://avatars.githubusercontent.com/u/122538129?s=80&v=4)](https://github.com/StarKev) |

## Licence

Distribué sous **GNU General Public License v2.0** (GPL-2.0), comme ElegantFin. Voir le fichier [LICENSE](./LICENSE).

ElegantSpider est un thème de couleurs créé par un fan. Il n'est ni affilié ni approuvé par Marvel, Sony, Disney, Jellyfin ou les auteurs d'ElegantFin.
