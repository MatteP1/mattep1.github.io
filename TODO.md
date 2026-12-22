# TODO

## Publications

- [ ] **POPL '27, *Type-Directed Specification of ABIs for WebAssembly*: add DOI link and BibTeX.**
  The DOI `10.1145/3871788` (printed in the paper) was not yet registered as of Dec 2026, so the DOI
  button and the hand-written BibTeX were removed. Once it resolves:
  1. Add a `DOI` button next to `PDF` in `index.html` (`href="https://doi.org/10.1145/3871788"`).
  2. Fetch the official BibTeX and add a `BibTeX` toggle like the PLDI '26 entry:
     ```sh
     curl -sL -H "Accept: application/x-bibtex" https://doi.org/10.1145/3871788
     ```
     (Change the Unicode dash in `pages` to `--` and `month=Month` to e.g. `month = jan`.)
