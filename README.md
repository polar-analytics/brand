# Polar brand assets

A single static page for downloading the Polar logo files. Published with GitHub Pages.

## Structure

```
index.html                the whole site — no build step, no dependencies
make-zip.sh               rebuilds the "Download all" zip
polar-brand-assets.zip    generated; do not edit by hand
assets/
  wordmark/               symbol + name — the primary logo
    polar-wordmark-full-color.{svg,png}
    polar-wordmark-full-color-on-dark.{svg,png}
    polar-wordmark-black.{svg,png}
    polar-wordmark-white.{svg,png}
  symbol/                 the mark alone, rounded corners
    polar-symbol-full-color.{svg,png}
    polar-symbol-black.{svg,png}
    polar-symbol-white.{svg,png}
  app-icon/               the mark on a full-bleed square, sharp corners
    polar-app-icon.{svg,png}
```

## Naming

`polar-<asset>-<ink>.<ext>` — all lowercase, hyphen-separated, no spaces or special
characters, so the names are safe in URLs, shells, and every design tool.

| Part  | Values                                                |
|-------|-------------------------------------------------------|
| asset | `wordmark`, `symbol`, `app-icon`                      |
| ink   | `full-color`, `full-color-on-dark`, `black`, `white`  |
| ext   | `svg` (preferred), `png`                              |

The app icon has one variant, so it carries no ink suffix.

Terminology follows [Linear's brand page](https://linear.app/brand): "wordmark" for the
symbol-and-name combination, rather than the more obscure "lockup".

PNGs are the 2x Figma exports — 2124×760 for wordmarks, 1000×1000 for the symbol and
app icon.

<details>
<summary>Mapping from the original Figma export names</summary>

| Original                              | Now                                            |
|---------------------------------------|------------------------------------------------|
| `lockup/Ink=Full Color`               | `wordmark/polar-wordmark-full-color`           |
| `lockup/Ink=Full Color Negative`      | `wordmark/polar-wordmark-full-color-on-dark`   |
| `lockup/Ink=Monotone`                 | `wordmark/polar-wordmark-black`                |
| `lockup/Ink=Monotone Negative`        | `wordmark/polar-wordmark-white`                |
| `logo/Ink=Full Color`                 | `symbol/polar-symbol-full-color`               |
| `logo/Ink=Monotone`                   | `symbol/polar-symbol-black`                    |
| `logo/Ink=Monotone Negative`          | `symbol/polar-symbol-white`                    |
| `square logo/🟣 Logo 1 Symbol Square` | `app-icon/polar-app-icon`                      |

</details>

## Adding or updating an asset

1. Export from Figma as SVG and 2x PNG, named to the convention above, into the right
   `assets/` folder.
2. Add a `<figure>` in `index.html` — copy an adjacent one and change the paths and the
   caption. Put it in a `.tile.dark` if it's a white or on-dark variant.
3. Run `./make-zip.sh`.
4. Commit and push to `main`.

## Local preview

```
python3 -m http.server 8000
```

Then open http://localhost:8000.

## Publishing

Push to `main`, then on GitHub: **Settings → Pages → Source: Deploy from a branch →
`main` / `(root)`**. `.nojekyll` is present so Pages serves the files as-is.
