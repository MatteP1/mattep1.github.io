# mattep1.github.io

Personal website and online CV of Mathias Pedersen, served by GitHub Pages at <https://mattep1.github.io>.

Plain HTML/CSS/JS, no build step.

- `index.html`: all content (publications, experience, projects, ...)
- `assets/css/style.css`: styling; colors are tokens at the top. Includes a print stylesheet, so *Print → Save as PDF* (or the download button in the nav) produces a CV.
- `assets/js/main.js`: theme toggle, abstract/BibTeX toggles, scroll effects

Preview locally:

```sh
python3 -m http.server   # or: npx serve
```
