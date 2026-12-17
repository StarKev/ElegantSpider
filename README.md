<div align="center">

<h1 align="center">
<br>
<a href="https://github.com/StarKev"><img src="./assets/logo.png" alt="ElegantSpider icon" width="140"></a>
<br>
<b>ElegantSpider</b>
<br>
</h1>

*Dress your Jellyfin with elegance, in a spider's red and blue.*

**English** · [Français](./README.fr.md)

[![Version](https://img.shields.io/badge/version-1.2.1-E8172C.svg)](https://github.com/StarKev/ElegantSpider/releases)
[![Jellyfin](https://img.shields.io/badge/Jellyfin-10.11%20%7C%2012-00A4DC.svg)](https://jellyfin.org/)
[![ElegantFin](https://img.shields.io/badge/ElegantFin-v26.09.05%2B-1D4FD7.svg)](https://github.com/lscambo13/ElegantFin)
[![jsDelivr](https://img.shields.io/jsdelivr/gh/hm/StarKev/ElegantSpider?label=jsDelivr%20hits&color=E8172C)](https://www.jsdelivr.com/package/gh/StarKev/ElegantSpider)
[![License](https://img.shields.io/badge/license-GPL--2.0-lightgrey.svg)](./LICENSE)

[**Install**](#installation--usage) · [**Features**](#features) · [**Colors**](#colors) · [**Documentation**](#documentation) · [**Changelog**](./CHANGELOG.md)

</div>

---

## Description

**ElegantSpider** is a red and midnight-blue color theme for **Jellyfin**, inspired by Spider-Man's colors and built as a layer on top of **[ElegantFin](https://github.com/lscambo13/ElegantFin)**.

It does not copy or replace ElegantFin: it overrides its color variables and fixes the few colors ElegantFin writes directly. Layout, animations and upstream fixes still come from ElegantFin, so its updates keep arriving automatically. ElegantSpider is a fan theme and contains no official logo or artwork.

## How it works

1. **ElegantFin** gives Jellyfin its modern layout.
2. The **[jf12 companion](https://github.com/mihaif7/elegantfin-jf12)** adapts it to the Jellyfin 12 Modern layout.
3. **ElegantSpider**, loaded last, recolors everything in red and midnight blue and adds two web watermarks. The optional **comics add-on** goes further with comic-book fonts, buttons and card shadows.

## Features

| # | Feature | Description |
|---|---------|-------------|
| 1 | Midnight background | Navy gradient with a red glow (top right) and a blue glow (bottom left) |
| 2 | Web watermarks | Two spider webs (top right and bottom left) drawn in SVG, smaller on narrow screens, kept over backdrop images |
| 3 | Red accent | Play buttons, active tabs and checkboxes in vivid red |
| 4 | Red progress | Resume bars and player seek bar |
| 5 | Card hover | Red outline and soft glow on posters (desktop) |
| 6 | Matching surfaces | Header, drawer, menus, login box, borders and tables tinted navy |
| 7 | Comics add-on | Bangers titles, Outfit text, comic buttons, hard blue shadows, red-to-blue progress |
| 8 | Customizable | A few `--es-*` variables recolor the theme |
| 9 | Lightweight | No image to download, no JavaScript |

## Colors

| Preview | Color | Code | Variable | Used for |
|:---:|---|---|---|---|
| <img src="./assets/colors/red.svg" alt="Red" width="96"> | Red | `#e8172c` | `--es-red` | Main accent: Play buttons, active tabs, progress |
| <img src="./assets/colors/red-hover.svg" alt="Hover red" width="96"> | Hover red | `#f53d50` | `--es-red-hover` | Accent on hover |
| <img src="./assets/colors/red-dark.svg" alt="Dark red" width="96"> | Dark red | `#8f1421` | `--es-red-dark` | Submit buttons and scrollbars |
| <img src="./assets/colors/blue.svg" alt="Blue" width="96"> | Blue | `#1d4fd7` | `--es-blue` | Focus outline, blue glow, comics shadows |
| <img src="./assets/colors/blue-dark.svg" alt="Dark blue" width="96"> | Dark blue | `#0e1839` | `--es-blue-dark` | Card backgrounds |
| <img src="./assets/colors/navy.svg" alt="Midnight" width="96"> | Midnight | `#070b18` | `--es-navy` | Darkest background point |
| <img src="./assets/colors/navy-2.svg" alt="Light midnight" width="96"> | Light midnight | `#101a36` | `--es-navy-2` | Lightest background point |

To change them, see [customization](./docs/INSTALL.md#customization).

## Preview

Captured with ElegantSpider 1.2.0 in the [awesome-jellyfin theme preview](https://awesome-jellyfin.github.io/themes/) (Jellyfin 12.4, Modern layout) with ElegantFin v26.09.05 and the jf12 companion.

| Desktop | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/comics-home-desktop.webp" alt="Home — desktop" width="600"><br><strong>Home, with the comics add-on</strong></div> | <div align="center"><img src="./assets/screenshots/comics-home-mobile.webp" alt="Home — mobile" width="175"></div> |

<details>
<summary><b>💻📱 Without the comics add-on (base theme)</b></summary>
<br>

| Desktop | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/login-desktop.webp" alt="Login page — desktop" width="600"><br><strong>Login page</strong></div> | <div align="center"><img src="./assets/screenshots/login-mobile.webp" alt="Login page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/home-desktop.webp" alt="Home — desktop" width="600"><br><strong>Home</strong></div> | <div align="center"><img src="./assets/screenshots/home-mobile.webp" alt="Home — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movies-desktop.webp" alt="Movie library — desktop" width="600"><br><strong>Movie library</strong></div> | <div align="center"><img src="./assets/screenshots/movies-mobile.webp" alt="Movie library — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/movie-desktop.webp" alt="Movie page — desktop" width="600"><br><strong>Movie page</strong></div> | <div align="center"><img src="./assets/screenshots/movie-mobile.webp" alt="Movie page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/series-desktop.webp" alt="TV show page — desktop" width="600"><br><strong>TV show page</strong></div> | <div align="center"><img src="./assets/screenshots/series-mobile.webp" alt="TV show page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/guide-desktop.webp" alt="TV guide — desktop" width="600"><br><strong>TV guide</strong></div> | <div align="center"><img src="./assets/screenshots/guide-mobile.webp" alt="TV guide — mobile" width="175"></div> |

</details>

<details>
<summary><b>💻📱 With the comics add-on</b></summary>
<br>

| Desktop | Mobile |
|:---:|:---:|
| <div align="center"><img src="./assets/screenshots/comics-login-desktop.webp" alt="Login page — desktop" width="600"><br><strong>Login page</strong></div> | <div align="center"><img src="./assets/screenshots/comics-login-mobile.webp" alt="Login page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-home-desktop.webp" alt="Home — desktop" width="600"><br><strong>Home</strong></div> | <div align="center"><img src="./assets/screenshots/comics-home-mobile.webp" alt="Home — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-movies-desktop.webp" alt="Movie library — desktop" width="600"><br><strong>Movie library</strong></div> | <div align="center"><img src="./assets/screenshots/comics-movies-mobile.webp" alt="Movie library — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-movie-desktop.webp" alt="Movie page — desktop" width="600"><br><strong>Movie page</strong></div> | <div align="center"><img src="./assets/screenshots/comics-movie-mobile.webp" alt="Movie page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-series-desktop.webp" alt="TV show page — desktop" width="600"><br><strong>TV show page</strong></div> | <div align="center"><img src="./assets/screenshots/comics-series-mobile.webp" alt="TV show page — mobile" width="175"></div> |
| <div align="center"><img src="./assets/screenshots/comics-guide-desktop.webp" alt="TV guide — desktop" width="600"><br><strong>TV guide</strong></div> | <div align="center"><img src="./assets/screenshots/comics-guide-mobile.webp" alt="TV guide — mobile" width="175"></div> |

</details>

## Installation & Usage

### Option 1 — Server-wide

1. Open **Dashboard → General → Branding**.
2. Paste this into the **Custom CSS** box:

```css
/* ElegantFin */
@import url("https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css");

/* ElegantFin Media Bar add-on: Jellyfin 12 with the Media Bar plugin only
   (on 10.11 it cuts off the movie logo) */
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

To lock the ElegantSpider version (ElegantFin and its companions keep evolving), replace the ElegantSpider lines with these (drop the add-on lines if you don't use it):

```css
/* ElegantSpider */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.1/Theme/ElegantSpider-latest.css");

/* Comics add-on (optional) */
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@v1.2.1/Theme/ElegantSpider-comics.css");
```

### Option 4 — Without a URL import

Instead of loading ElegantSpider from the internet on every visit, you copy its code straight into Jellyfin. Handy if you want to edit the CSS by hand, or keep a copy of ElegantSpider that never changes on its own (ElegantFin still updates). **The trade-off: updates are no longer automatic**, so copy the file again for each new version.

1. Open [`ElegantSpider-latest.css`](./Theme/ElegantSpider-latest.css) and click the **Copy raw file** icon, above the code on the right.
2. In the **Custom CSS** box, keep the `@import` lines of ElegantFin (and of the jf12 companion on Jellyfin 12), but **remove the `@import` line of `ElegantSpider-latest.css`**.
3. Paste the code **below the last `@import` line**: CSS ignores an `@import` placed after a rule.
4. Save, then reload the page with Ctrl+F5.

```css
/* 1. All the @import lines first */
@import url("…ElegantFin…");
@import url("…jf12 companion… (Jellyfin 12 only)");
@import url("https://cdn.jsdelivr.net/gh/StarKev/ElegantSpider@main/Theme/ElegantSpider-comics.css"); /* if you want the comics add-on */

/* 2. Then the code copied from ElegantSpider-latest.css */
:root {
    --es-red: hsl(354, 82%, 50%);
    /* … rest of the file … */
```

Keep the comics add-on as an `@import`, because it loads its fonts from the repository.

> **Important:** ElegantSpider must always be loaded **after** ElegantFin and the jf12 companion, and the comics add-on after ElegantSpider. If colors stay indigo, check the import order. Keep the theme set to **Dark** in Settings → Display.

All variables, the comics add-on details and troubleshooting are in the [installation guide](./docs/INSTALL.md).

## Documentation

- [Installation guide](./docs/INSTALL.md) — all install options, comics add-on, variables, ElegantFin updates, troubleshooting, project structure
- [Changelog](./CHANGELOG.md)
- [Contributing](./CONTRIBUTING.md)

## Support the Project

If you enjoy ElegantSpider, consider starring the repository, and give some love to **[ElegantFin](https://github.com/lscambo13/ElegantFin)** as well: all the design work is theirs.

## Credits

- **[ElegantFin](https://github.com/lscambo13/ElegantFin)** by [lscambo13](https://github.com/lscambo13): the base theme
- **[ElegantFin for Jellyfin 12](https://github.com/mihaif7/elegantfin-jf12)** by [mihaif7](https://github.com/mihaif7): Modern layout support
- **Bangers** by the Bangers Project Authors and **Outfit** by the Outfit Project Authors: fonts of the comics add-on, [SIL OFL 1.1](./assets/fonts/README.md)
- The **screenshots** show a demo library: [Blender Studio](https://studio.blender.org/films/) open movies (*Agent 327*, *Big Buck Bunny*, *Caminandes*, *Charge*, *Coffee Run*, *Cosmos Laundromat*, *The Daily Dweebs*, *Elephants Dream*, *Glass Half*, *Sintel*, *Spring*, *Sprite Fright*, *Tears of Steel*, *Wing It!*), other freely licensed films (*The Cosmonaut*, *Nasty Old People*, *Sita Sings the Blues*, *Star Wreck: In the Pirkinning*, *Valkaama*) and the series *Pioneer One*. Posters and artwork belong to their respective authors

## Author

| [StarKev](https://github.com/StarKev) |
|---------------------------------------|
| [![StarKev](https://avatars.githubusercontent.com/u/122538129?s=80&v=4)](https://github.com/StarKev) |

## License

Released under the **GNU General Public License v2.0** (GPL-2.0), like ElegantFin. See [LICENSE](./LICENSE).

ElegantSpider is a fan-made color theme. It is not affiliated with or endorsed by Marvel, Sony, Disney, Jellyfin or the ElegantFin authors.
