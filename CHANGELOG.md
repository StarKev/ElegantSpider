# Changelog

## v1.2.1

**English** · [Français](#v121--français)

- Fixed: keyboard navigation (Tab) now looks like mouse hover (buttons, header icons, posters, login, "Skip intro")
- Fixed: with the theme pasted into Custom CSS (option 4) and the comics add-on on, "Start now" lost its lighter red on hover and the login buttons got a blue outline
- Scrollbars take the theme colours again (Jellyfin's dark theme greyed them), and the filter panel looks like the other menus
- Guides: the ElegantFin Media Bar add-on is for Jellyfin 12; on 10.11.11 with Media Bar 3.0.2 it cuts off the movie logo
- Guides: option 4 explained step by step; a pinned version only pins ElegantSpider
- ElegantFin check watches more classes; jsDelivr purge retries on failure
- What to check after an upgrade, in CONTRIBUTING.md

### v1.2.1 — Français

- Corrigé : la navigation au clavier (Tab) a maintenant le même rendu que le survol à la souris (boutons, icônes du haut, affiches, connexion, « Passer l'intro »)
- Corrigé : avec le thème collé dans le CSS personnalisé (option 4) et l'extension BD activée, « Commencer maintenant » perdait son rouge clair au survol et les boutons de connexion prenaient un contour bleu
- Les barres de défilement reprennent les couleurs du thème (le thème sombre de Jellyfin les grisait), et le panneau des filtres ressemble aux autres menus
- Guides : l'extension Media Bar d'ElegantFin est réservée à Jellyfin 12 ; sur 10.11.11 avec Media Bar 3.0.2, elle coupe le logo du film
- Guides : option 4 expliquée pas à pas ; une version figée ne fige qu'ElegantSpider
- Le contrôle ElegantFin surveille plus de classes ; la purge jsDelivr réessaie en cas d'échec
- Ce qu'il faut vérifier après une mise à jour, dans CONTRIBUTING.md

## v1.2.0

**English** · [Français](#v120--français)

### Theme
- Fixed: "Skip intro" turned white on white when hovered or pressed
- Fixed: "Start now" button of the next-episode popup did not react to hover
- Login page buttons now react to hover
- Fixed: doubled outline on hovered cards (ElegantFin already draws one)
- Red glow on hovered cards is now short, rounded on all four corners and only shown on hover: it no longer stays on a clicked or focused card (login avatar)
- Login box and backdrop veil recolored in midnight blue
- Web watermarks kept over backdrop images and on plain-background pages, and smaller on narrow screens
- Blue glow now follows `--es-blue-rgb`

### Comics add-on
- Fixed: white outline missing on the active tab and on submit buttons
- Fixed: section title size ignored; show and episode titles not in Bangers
- Fixed: mini play button hover; red-to-blue gradient now also on mobile
- Fixed: Media Bar play icon could turn into text; square cards missed the focus shadow
- Fixed: Jellyfin 12 settings "Save" button not in comic style; server name squashed; original title unreadable; Media Bar Play button clipped on hover
- "Skip intro" button and login title in comic style
- Posters and square cards now have a thin blue shadow at rest; more room above card titles so accents no longer touch the shadow
- Bangers titles also under horizontal and square cards (Continue Watching, Next Up, recently added)

### Project
- Separate English and French READMEs, installation guide, contributing guide, color swatches
- Font licenses and copyright notices
- New screenshots (1.2.0) and updated film credits
- ElegantFin check: reads from GitHub with retries, no false alert on a failed download, also watches CSS classes
- jsDelivr cache purged for the add-on too; `actions/checkout@v7`
- awesome-jellyfin entry: `versions` (10.11 and 12), blue color setting
- Tested on Jellyfin 10.11.11 (without the jf12 companion) and 12.4
- Removed `Theme/ElegantSpider-v1.0.0.css`: pin a version with a tag instead. If you import it through `@main`, use `@v1.0.0/Theme/ElegantSpider-latest.css` (same content)

### v1.2.0 — Français

**Thème**
- Corrigé : « Passer l'intro » devenait blanc sur blanc au survol et à l'appui
- Corrigé : le bouton « Commencer maintenant » de l'épisode suivant ne réagissait pas au survol
- Les boutons de la page de connexion réagissent au survol
- Corrigé : contour doublé au survol des cartes (ElegantFin en dessine déjà un)
- Lueur rouge des cartes courte, arrondie sur les quatre coins et visible seulement au survol : elle ne reste plus sur une carte cliquée ou sélectionnée (avatar de connexion)
- Cadre de connexion et voile de l'image de fond recolorés en bleu nuit
- Toiles conservées par-dessus les images de fond et sur les pages à fond uni, réduites sur les écrans étroits
- La lueur bleue suit `--es-blue-rgb`

**Extension BD**
- Corrigé : contour blanc absent sur l'onglet actif et les boutons de validation
- Corrigé : taille des titres de sections ignorée ; titres de séries et d'épisodes pas en Bangers
- Corrigé : survol du mini bouton lecture ; dégradé rouge vers bleu aussi sur mobile
- Corrigé : l'icône lecture de Media Bar pouvait s'afficher en texte ; ombre de sélection manquante sur les cartes carrées
- Corrigé : bouton « Sauvegarder » des réglages Jellyfin 12 hors style BD ; nom du serveur écrasé ; titre original illisible ; bouton Lecture de Media Bar coupé au survol
- Bouton « Passer l'intro » et titre de connexion en style BD
- Ombre bleue fine au repos sur les affiches et cartes carrées ; plus d'espace au-dessus des titres pour que les accents ne touchent plus l'ombre
- Titres en Bangers aussi sous les cartes horizontales et carrées (Continuer à regarder, À suivre, ajouts récents)

**Projet**
- README anglais et français séparés, guide d'installation, guide de contribution, pastilles de couleur
- Licences et mentions de copyright des polices
- Nouvelles captures (1.2.0) et crédits des films mis à jour
- Contrôle ElegantFin : lecture sur GitHub avec nouvelles tentatives, pas de fausse alerte si le téléchargement échoue, classes CSS surveillées
- Cache jsDelivr vidé aussi pour l'extension ; `actions/checkout@v7`
- Fiche awesome-jellyfin : `versions` (10.11 et 12), réglage de la couleur bleue
- Testé sur Jellyfin 10.11.11 (sans le compagnon jf12) et 12.4
- Suppression de `Theme/ElegantSpider-v1.0.0.css` : figez une version avec un tag. Si vous l'importez via `@main`, utilisez `@v1.0.0/Theme/ElegantSpider-latest.css` (même contenu)

## v1.1.0

- Bigger web watermark and a second one in the bottom-left corner / Toile agrandie et seconde toile en bas à gauche
- Optional comics add-on `ElegantSpider-comics.css` / Extension BD optionnelle

## v1.0.0

- First public release / Première version publique
