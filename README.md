# mattep1.github.io

Personal website and CV of Mathias Pedersen, served by GitHub Pages at <https://mattep1.github.io>.

Built with [Jekyll](https://jekyllrb.com/), which GitHub Pages runs automatically on every push to `main`.
A Nix flake provides everything needed to preview the site and build the CV locally.

## Editing content

All text lives in Markdown and YAML; text fields accept Markdown (`*italic*`, `**bold**`, `[link](https://...)`).

| What                                    | Where                       |
|-----------------------------------------|-----------------------------|
| Tagline, research interests, About text | `index.md`                  |
| Name, email, office, profile links      | `_data/profile.yml`         |
| Navigation bar links                    | `_data/navigation.yml`      |
| Publications                            | `_data/publications.yml`    |
| Experience                              | `_data/experience.yml`      |
| Teaching                                | `_data/teaching.yml`        |
| Education                               | `_data/education.yml`       |
| Project cards                           | `_data/projects.yml`        |
| CV (PDF, served at `/cv.pdf`)           | `_cv/cv.tex`                |

Each data file starts with a comment listing its fields. Add an entry by copying an existing one.
Quote values that contain `: ` (e.g. `org: "Aarhus University · Lecturer: X"`).

The CV is a separate LaTeX document (AltaCV, restyled to match the site). After editing `_cv/cv.tex`,
run `nix run .#cv` and commit the updated `cv.pdf`.

## Commands

```sh
git clone --recurse-submodules git@github.com:MatteP1/mattep1.github.io.git   # or: git submodule update --init

nix run .#serve       # live preview at http://localhost:4000 (rebuilds on save)
nix run .#cv          # rebuild the CV and update ./cv.pdf
nix build             # build the whole site (with a fresh CV) into ./result, as CI would
nix develop           # shell with jekyll and the CV's TeX environment

git submodule update --remote game-of-life/gol    # pull the latest Game of Life, then commit
```

## Structure (rarely needs changes)

- `_layouts/default.html`: page shell (head, nav, footer); `_layouts/home.html`: homepage sections
- `_includes/`: shared snippets (icons, timeline entries)
- `assets/css/style.css`: styling; colors are tokens at the top. Includes a print stylesheet.
- `assets/js/main.js`: theme toggle, abstract/BibTeX toggles, scroll effects
- `_cv/`: CV source (`cv.tex`, `altacv.cls`); not published by Jekyll
- `game-of-life/index.html`: page hosting the Game of Life. The game itself is
  [MatteP1/game-of-life-wasm](https://github.com/MatteP1/game-of-life-wasm), included as a git submodule at `game-of-life/gol/`.
- `flake.nix`: build/preview tooling; see `TODO.md` for deploying via GitHub Actions
