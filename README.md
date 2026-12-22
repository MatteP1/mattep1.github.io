# mattep1.github.io

Personal website and online CV of Mathias Pedersen, served by GitHub Pages at <https://mattep1.github.io>.

Plain HTML/CSS/JS, no build step. GitHub Pages deploys straight from `main`.

## Layout

- `index.html`: all content (publications, experience, teaching, projects, ...)
- `assets/css/style.css`: styling; colors are tokens at the top. Includes a print stylesheet, so *Print → Save as PDF* (or the download button in the nav) produces a CV.
- `assets/js/main.js`: theme toggle, abstract/BibTeX toggles, scroll effects
- `game-of-life/index.html`: page hosting the Game of Life. The game itself is
  [MatteP1/game-of-life-wasm](https://github.com/MatteP1/game-of-life-wasm), included as a git submodule at `game-of-life/gol/`.

## Usage

```sh
git clone --recurse-submodules git@github.com:MatteP1/mattep1.github.io.git   # or: git submodule update --init
python3 -m http.server                                                        # preview at http://localhost:8000
git submodule update --remote game-of-life/gol                                # pull the latest game, then commit
```

A local server is needed for the game page, since `fetch()` does not work on `file://`.
