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

## Pull requests

1. Fork the repository and create a branch.
2. Keep each pull request focused on one change.
3. Describe what changes and why, with before / after screenshots for any visual change.

## License

By contributing, you agree that your contribution is distributed under the [GPL-2.0](LICENSE).
