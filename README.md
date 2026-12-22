# mattep1.github.io

Personal website and online CV of Mathias Pedersen, served by GitHub Pages at <https://mattep1.github.io>.

Built with [Jekyll](https://jekyllrb.com/), which GitHub Pages runs automatically on every push to `main`.
No build step or CI needed.

## Editing content

All text lives in Markdown and YAML; text fields accept Markdown (`*italic*`, `**bold**`, `[link](https://...)`).

| What                                   | Where                       |
|----------------------------------------|-----------------------------|
| Tagline, research interests, About text | `index.md`                  |
| Name, email, office, profile links     | `_data/profile.yml`         |
| Navigation bar links                   | `_data/navigation.yml`      |
| Publications                           | `_data/publications.yml`    |
| Experience                             | `_data/experience.yml`      |
| Teaching                               | `_data/teaching.yml`        |
| Education                              | `_data/education.yml`       |
| Project cards                          | `_data/projects.yml`        |

Each data file starts with a comment listing its fields. Add an entry by copying an existing one.
Quote values that contain `: ` (e.g. `org: "Aarhus University · Lecturer: X"`).

## Structure (rarely needs changes)

- `_layouts/default.html`: page shell (head, nav, footer); `_layouts/home.html`: homepage sections
- `_includes/`: shared snippets (icons, timeline entries)
- `assets/css/style.css`: styling; colors are tokens at the top. Includes a print stylesheet,
  so *Print → Save as PDF* (or the download button in the nav) produces a CV.
- `assets/js/main.js`: theme toggle, abstract/BibTeX toggles, scroll effects
- `game-of-life/index.html`: page hosting the Game of Life. The game itself is
  [MatteP1/game-of-life-wasm](https://github.com/MatteP1/game-of-life-wasm), included as a git submodule at `game-of-life/gol/`.

## Local preview

```sh
git clone --recurse-submodules git@github.com:MatteP1/mattep1.github.io.git   # or: git submodule update --init
nix-shell -p jekyll --run 'jekyll serve'                                      # http://localhost:4000, rebuilds on save
git submodule update --remote game-of-life/gol                                # pull the latest game, then commit
```
