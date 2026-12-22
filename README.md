# mattep1.github.io

Personal website and online CV of Mathias Pedersen, served by GitHub Pages at <https://mattep1.github.io>.

Plain HTML/CSS/JS, assembled by a Nix flake and deployed by GitHub Actions.

## Layout

- `index.html`: all content (publications, experience, teaching, projects, ...)
- `assets/css/style.css`: styling; colors are tokens at the top. Includes a print stylesheet, so *Print → Save as PDF* (or the download button in the nav) produces a CV.
- `assets/js/main.js`: theme toggle, abstract/BibTeX toggles, scroll effects
- `game-of-life/index.html`: page hosting the Game of Life. The game itself comes from
  [MatteP1/game-of-life-wasm](https://github.com/MatteP1/game-of-life-wasm) as a flake input;
  `gol.wat` is compiled to `gol.wasm` with `wat2wasm` at build time.
- `flake.nix`: builds the site into `./result`
- `.github/workflows/deploy.yml`: on push to `main`, runs `nix build` and publishes the result to Pages

## Usage

```sh
nix build                              # build the site into ./result
nix run .#serve                        # build and serve on http://localhost:8000 (port can be passed as an argument)
nix flake update game-of-life-wasm     # pull the latest version of the game, then commit flake.lock
```

## One-time GitHub setup

Repo **Settings → Pages → Build and deployment → Source: GitHub Actions**.
