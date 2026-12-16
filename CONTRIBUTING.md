# Contributing to ElegantSpider

Bug reports, ideas and pull requests are welcome.

## Reporting a bug or suggesting an idea

Open an [issue](https://github.com/StarKev/ElegantSpider/issues) with:
- your Jellyfin version, its layout (Modern or Legacy) and your client (browser, Android app, webOS…);
- whether the comics add-on is enabled;
- a screenshot of the problem.

First remove the ElegantSpider lines and refresh: if the problem is still there, it comes from [ElegantFin](https://github.com/lscambo13/ElegantFin/issues) and should be reported there.

## Working on the theme

```bash
bash scripts/check-elegantfin.sh     # checks that overridden variables and watched classes still exist in ElegantFin
```

- **Colors only in the base theme.** Layout and animations belong to ElegantFin; add a rule only when ElegantFin writes a color directly.
- **Keep the add-on optional.** Anything that changes fonts or shapes goes into `ElegantSpider-comics.css`.
- **Comment your code** in French, with the existing banner style.
- **Check desktop and mobile** before opening a pull request.
- **Avoid `!important`**, except against a `!important` of ElegantFin or the jf12 companion.
- **Do not rename or delete files in `Theme/`**: people import them by URL.
- **Releases are Git tags.** Never move or recreate a published tag.

## After an upgrade

The weekly "ElegantFin watch" action only looks for names in ElegantFin's CSS. It cannot see what Jellyfin itself changes.

- **ElegantFin, jf12 or Media Bar release:** run the action by hand (**Actions → ElegantFin watch → Run workflow**).
- **Media Bar plugin update:** also look at the home page banner (movie logo, buttons), on desktop and phone. The action cannot see a broken layout.
- **Major Jellyfin upgrade:** check by eye, on desktop and phone, with and without the add-on: login, home, a library, a movie page, a show page, video playback ("Skip intro", "Start now").
- **Keyboard (after any of the above):** move with **Tab** and compare with the mouse, element by element. ElegantFin and Jellyfin often write an effect for `:hover` only, and the action cannot see it.
- **Minor Jellyfin update:** nothing to do unless something looks wrong.
- **Long break:** GitHub turns scheduled actions off after 60 days without any commit. Turn it back on from the **Actions** tab.

To be notified of new versions, open [ElegantFin](https://github.com/lscambo13/ElegantFin), [elegantfin-jf12](https://github.com/mihaif7/elegantfin-jf12) and [Jellyfin](https://github.com/jellyfin/jellyfin), then **Watch → Custom → Releases**.

## Pull requests

1. Fork the repository and create a branch.
2. Keep each pull request focused on one change.
3. Describe what changes and why, with before / after screenshots for any visual change.

## License

By contributing, you agree that your contribution is distributed under the [GPL-2.0](LICENSE).
