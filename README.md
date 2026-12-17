# omnicol

A colour palette for data visualisation: ten colours, each in nine shades.

![omnicol](man/figures/omnicol.png)

## Install

```r
remotes::install_github("btraven00/omnicol")
```

## Use

```r
library(omnicol)
library(ggplot2)

omnicol
#>  [1] "#b82033" "#fa8e1b" "#dec03c" "#738c18" "#045207"
#>  [6] "#cf84b2" "#425fed" "#69b09c" "#81207e" "#8584be"

# base graphics
barplot(1:10, col = omnicol)

# ggplot2: picks the colours for you, up to ten groups
ggplot(iris, aes(Sepal.Length, Sepal.Width, colour = Species)) +
  geom_point() +
  scale_colour_omnicol()   # or scale_fill_omnicol()

# colour-blind safety check
pals::pal.safe(omnicol, main = "omnicol")
```

The ggplot2 scales reorder the colours (blue, orange, green, teal, ...) to keep
them distinct for colour-blind readers too. From eight groups on, some pairs get
hard to tell apart, so add labels or shapes.

## Shades

Every colour comes in nine shades, from 10 (lightest) to 90 (darkest).
50 is the original colour.

![omnicol shades](man/figures/shades.png)

```r
omnicol_show()          # draw the chart above

omni$red80              # one shade: type omni$ and let autocomplete help
omnicol_ramp("blue")    # all nine blues, light to dark

# paired groups
ggplot2::scale_fill_manual(values = c(control = omni$blue30, treated = omni$blue70))

# continuous values
ggplot2::scale_fill_gradientn(colours = omnicol_ramp("blue"))
```

Steps are relative to each colour: `yellow60` is lighter than `green60`.

## Editor themes

Dark and light themes built on the palette live in [`themes/`](themes):

- **Vim / Neovim**: copy `themes/vim/colors/omnicol*.vim` to `~/.vim/colors/` (Neovim: `~/.config/nvim/colors/`), then `set termguicolors` and `colorscheme omnicol` (or `omnicol-light`).
- **Helix**: copy both `themes/helix/*.toml` files to `~/.config/helix/themes/`, then set `theme = "omnicol"` (or `"omnicol-light"`) in `~/.config/helix/config.toml`, or try it live with `:theme omnicol`.
- **Zed**: copy `themes/zed/omnicol.json` to `~/.config/zed/themes/`, then pick *omnicol* or *omnicol light* in the theme selector.
- **VS Code / Positron**: copy the `themes/vscode` folder into the editor's extensions folder, then restart and pick *omnicol* or *omnicol light* under *Preferences: Color Theme*:

  ```sh
  cp -r themes/vscode ~/.vscode/extensions/btraven00.omnicol-0.1.0    # VS Code
  cp -r themes/vscode ~/.positron/extensions/btraven00.omnicol-0.1.0  # Positron
  ```

## Citation

> Robinson Lab, University of Zurich (2026). *omnicol: A colour palette for data
> visualisation*. R package version 0.2.0.
> https://github.com/btraven00/omnicol

In R, `citation("omnicol")` gives the same reference.

## Authorship

This palette is a collective work, composed during a coffee-cake-and-code
session on the fifth of November, *Anno Domini* 2026.
