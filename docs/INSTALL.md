# ElegantSpider — Installation guide

**English** · [Français](INSTALL.fr.md)

## Requirements

| Component | Supported versions |
|---|---|
| Jellyfin | 10.11, 12.0 (Modern and Legacy layouts) |
| ElegantFin | v26.09.05 or later |
| Clients | Web browsers, Jellyfin Android app, webOS app |
| Theme mode | `Dark` (Settings → Display → Theme) |

## Installation & usage

### Option 1 — Server-wide (recommended)

1. Open **Dashboard → General → Branding**.
2. Paste this into the **Custom CSS** box:

```css
/* ElegantFin */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css");

/* ElegantFin Media Bar add-on (only if you use the Media Bar plugin) */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/assets/add-ons/media-bar-plugin-support-latest-min.css");

/* ElegantFin Jellyfin 12 companion (Jellyfin 12 only) */
@import url("https://cdn.jsdelivr.net/gh/mihaif7/elegantfin-jf12@main/Theme/ElegantFin-jf12-modern-latest.css");

/* ElegantSpider */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@main/Theme/ElegantSpider-latest.css");

/* ElegantSpider comics add-on (optional) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@main/Theme/ElegantSpider-comics.css");
```

3. Click **Save**, then hard-refresh the page (**Ctrl + F5**).

### Option 2 — Just for you

Paste the same code into **Settings → Display → Custom CSS**.

### Option 3 — Pinned version

To lock a version that will not change, replace `@main` with a tag:

```css
/* ElegantSpider */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.0/Theme/ElegantSpider-latest.css");

/* Comics add-on (optional) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.0/Theme/ElegantSpider-comics.css");
```

The comics add-on exists from `v1.1.0`.

### Option 4 — Without a URL import

Paste the contents of [`ElegantSpider-latest.css`](../Theme/ElegantSpider-latest.css) **below all the `@import` lines** (CSS ignores an `@import` placed after a rule), and remove its own `@import` line. The comics add-on needs its fonts: keep it as an `@import`, with the others.

## Comics add-on

`ElegantSpider-comics.css` gives Jellyfin the look of a comic book:

- **Bangers** for titles and buttons, **Outfit** for the rest of the text
- red Play and submit buttons with a white outline and a hard blue shadow
- blue secondary buttons, red active tab
- hard blue shadow on cards, red-to-blue progress bars and mini play buttons
- “Skip intro” button, login title and Media Bar buttons in the same style

> **Login title:** ElegantFin always writes it in English. To change it, add `:root { --loginPageText: "Your text"; }` after all the `@import` lines.

Fonts are served from `assets/fonts/` through relative paths: nothing else to install. Both are under the SIL OFL 1.1.

## Customization

Override variables after the imports. A color and its `R G B` channels go together, otherwise glows keep the old color:

```css
:root {
    --es-red: #e8172c;
    --es-red-rgb: 232 23 44;
    --es-blue: #1d4fd7;
    --es-blue-rgb: 29 79 215;
}
```

| Variable | Default | Role |
|---|---|---|
| `--es-red` | `hsl(354, 82%, 50%)` | Main accent color |
| `--es-red-hover` | `hsl(354, 90%, 60%)` | Accent on hover |
| `--es-red-dark` | `hsl(354, 75%, 32%)` | Submit buttons and scrollbars |
| `--es-blue` | `hsl(224, 76%, 48%)` | Focus outline and comics shadows |
| `--es-blue-dark` | `hsl(226, 60%, 14%)` | Card backgrounds |
| `--es-navy` | `#070b18` | Darkest background point |
| `--es-navy-2` | `#101a36` | Lightest background point |
| `--es-web` | SVG | Web pattern; `none` removes both webs |
| `--es-webs` | SVG | Position and size of the two webs |

`--es-red-hover` and `--es-red-dark` are separate colors: change them too. The background tints used by the Jellyfin 12 Modern layout are the `--jf-palette-*` variables in the theme file.

| Comics variable | Default | Role |
|---|---|---|
| `--es-comic` | `"Bangers", "Impact", "Arial Black", sans-serif` | Font of titles and buttons |
| `--es-hard-shadow` | `3px 3px 0 var(--es-blue)` | Button shadow |
| `--es-hard-shadow-big` | `6px 6px 0 var(--es-blue)` | Shadow on hover |

All of ElegantFin's own options still work.

## Staying in sync with ElegantFin

ElegantSpider never copies ElegantFin's code: it is imported from its `@main` URL. The risk is ElegantFin renaming a variable or a class, and a GitHub Action watches for it:

| When | What it does |
|---|---|
| Every Monday | Downloads the latest ElegantFin, jf12 companion and Media Bar add-on, and checks the overridden variables and the watched classes |
| Something is missing | Opens an issue listing it (not when only the download failed) |
| After a push to `Theme/` | Runs the check and purges the jsDelivr cache of both files |

Run it locally with `bash scripts/check-elegantfin.sh`.

## Troubleshooting

<details>
<summary><b>Colors stay indigo</b></summary>

> - ElegantSpider is loaded before ElegantFin: move its `@import` line below.
> - Your theme is set to **Light**: switch to **Dark**.

</details>

<details>
<summary><b>I still see the old version</b></summary>

> - jsDelivr and your browser can cache `@main` for up to a week.
> - On the web, press **Ctrl + F5**. In apps, sign out and back in.

</details>

<details>
<summary><b>Icons are broken on my LG TV</b></summary>

> Add this at the end of the Custom CSS box:
>
> ```css
> :root {
>     --iconPack: 'Material Icons';
> }
> ```

</details>

<details>
<summary><b>Android TV or Jellyfin Media Player?</b></summary>

> - The official Android TV app does not support custom CSS.
> - Jellyfin Media Player (Qt 5) is not supported by ElegantFin, so not by ElegantSpider either.

</details>

## Project structure

```text
ElegantSpider/
├── .github/workflows/elegantfin-watch.yml   # weekly check against ElegantFin
├── assets/
│   ├── colors/                              # color swatches of the README
│   ├── fonts/                               # Bangers and Outfit, with their licenses
│   ├── logo.png
│   └── screenshots/
├── docs/
│   ├── INSTALL.md
│   └── INSTALL.fr.md
├── scripts/check-elegantfin.sh
├── Theme/
│   ├── ElegantSpider-comics.css             # optional add-on
│   └── ElegantSpider-latest.css             # the theme
├── CHANGELOG.md
├── CONTRIBUTING.md
├── elegantspider.yaml                       # awesome-jellyfin entry
├── LICENSE
├── README.md
└── README.fr.md
```
