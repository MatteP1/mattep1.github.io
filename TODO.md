# TODO

## Publications

- [ ] **POPL '27, _Type-Directed Specification of ABIs for WebAssembly_: add DOI link and BibTeX.**
      The DOI `10.1145/3871788` (printed in the paper) was not yet registered as of Dec 2026, so the DOI
      button and the hand-written BibTeX were removed. Once it resolves:
  1. In `_data/publications.yml`, add a `DOI` link (`https://doi.org/10.1145/3871788`) to the POPL entry,
     and the same link in `_cv/cv.tex` (then `nix run .#cv`).
  2. Fetch the official BibTeX and add it as `bibtex:` like the PLDI '26 entry:
     ```sh
     curl -sL -H "Accept: application/x-bibtex" https://doi.org/10.1145/3871788
     ```
     (Change the Unicode dash in `pages` to `--` and `month=Month` to e.g. `month = jan`.)

## Deployment

- [ ] **Consider deploying with GitHub Actions**.
      Currently GitHub Pages builds the site from `main` with its built-in Jekyll, and `cv.pdf` must be
      rebuilt locally (`nix run .#cv`) and committed. With Actions, the flake can build everything:
  1. Add `.github/workflows/deploy.yml` that runs, on push to `main`:
     `actions/checkout` (with `submodules: true`) → `cachix/install-nix-action` →
     `nix build .#site` → `actions/upload-pages-artifact` (path: `result`, copied with `cp -rL`) →
     `actions/deploy-pages`.
  2. Repo **Settings → Pages → Source: GitHub Actions**.
  3. Then `cv.pdf` no longer needs to be committed (the build compiles it), and newer Jekyll/plugins can be used.
