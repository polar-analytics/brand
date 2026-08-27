# Polar logo assets

A static one-page site that helps people pick the right Polar logo file for their
context and download it. Published with GitHub Pages.

## Structure

```
index.html                    the whole site — no build step, no dependencies
assets/
  lockup/                     symbol + wordmark (the default logo)
    polar-lockup-full-color.{svg,png}
    polar-lockup-full-color-on-dark.{svg,png}
    polar-lockup-black.{svg,png}
    polar-lockup-white.{svg,png}
  symbol/                     the mark alone, rounded square
    polar-symbol-full-color.{svg,png}
    polar-symbol-black.{svg,png}
    polar-symbol-white.{svg,png}
  symbol-square/              the mark alone, full-bleed square corners
    polar-symbol-square-full-color.{svg,png}
```

## Naming convention

`polar-<asset>-<ink>.<ext>`

| Part  | Values                                                       |
|-------|--------------------------------------------------------------|
| asset | `lockup`, `symbol`, `symbol-square`                          |
| ink   | `full-color`, `full-color-on-dark`, `black`, `white`         |
| ext   | `svg` (preferred), `png`                                     |

All lowercase, hyphen-separated, no spaces or special characters, so the names are
safe in URLs, shells, and every design tool. PNGs are the 2x exports from Figma:
2124×760 for lockups, 1000×1000 for symbols.

Files renamed from the original Figma exports:

| Original                              | Now                                     |
|---------------------------------------|-----------------------------------------|
| `lockup/Ink=Full Color`               | `lockup/polar-lockup-full-color`        |
| `lockup/Ink=Full Color Negative`      | `lockup/polar-lockup-full-color-on-dark`|
| `lockup/Ink=Monotone`                 | `lockup/polar-lockup-black`             |
| `lockup/Ink=Monotone Negative`        | `lockup/polar-lockup-white`             |
| `logo/Ink=Full Color`                 | `symbol/polar-symbol-full-color`        |
| `logo/Ink=Monotone`                   | `symbol/polar-symbol-black`             |
| `logo/Ink=Monotone Negative`          | `symbol/polar-symbol-white`             |
| `square logo/🟣 Logo 1 Symbol Square` | `symbol-square/polar-symbol-square-full-color` |

## Adding or updating an asset

1. Export from Figma as SVG and 2x PNG.
2. Name it to the convention above and drop it in the right `assets/` folder.
3. Add a `<article class="card">` block in `index.html` — copy an existing one and
   change the paths, heading, and the "when to use this" line.
4. Commit and push to `main`; Pages redeploys automatically.

## Local preview

```
python3 -m http.server 8000
```

Then open http://localhost:8000.

## Publishing

Push to `main`, then in the repo on GitHub: **Settings → Pages → Source: Deploy from
a branch → `main` / `(root)`**. `.nojekyll` is present so Pages serves the files
as-is.
