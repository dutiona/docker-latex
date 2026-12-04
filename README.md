# docker-latex

The LaTeX build image `mroynard/latex-maker` (Docker Hub): Ubuntu 26.04 LTS with `texlive-full` (TeX Live 2025),
biber, pandoc, Ghostscript, Inkscape, pdftk and Pygments. CI publishes `:latest` and `:texlive-2025` from
`master`; a pull request only builds it.

`:texlive-2022` keeps the previous image (Ubuntu 22.04, TeX Live 2022/dev) for documents not yet checked
against a newer TeX Live.

## Changes from `:texlive-2022`

- TeX Live 2022/dev → 2025, moderncv 2.3 → 2.4: load `\moderncvcolor` before `\moderncvstyle`.
- pandoc 2.9 → 3.7: `pandoc-citeproc` is gone, use `pandoc --citeproc`.
- `pdftk` is the Java port (`pdftk-java`), same command.
- No `pip3`: Pygments comes from apt (`python3-pygments`).
