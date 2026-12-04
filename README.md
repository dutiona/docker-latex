# docker-latex

The LaTeX build image `mroynard/latex-maker` (Docker Hub): Ubuntu 26.04 LTS with `texlive-full`, biber, pandoc,
Ghostscript, Inkscape, pdftk and Pygments. CI publishes `:latest` from `master`; a pull request only
builds it.

`:texlive-2022` keeps the previous image (Ubuntu 22.04, TeX Live 2022) for documents not yet checked
against a newer TeX Live.
