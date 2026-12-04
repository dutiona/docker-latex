# Pinned to an LTS: a new Ubuntu brings a new TeX Live, which changes how documents render (moderncv 2.4
# did), so moving the base is a reviewed change, not a side effect of an unrelated commit.
FROM ubuntu:26.04

ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Paris

# pandoc has citeproc built in since 2.11 (pandoc-citeproc is gone); pdftk-java provides `pdftk`;
# pygments comes from apt because pip refuses to install into the system Python (PEP 668).
RUN apt-get update -y && apt-get upgrade -y && apt-get install -y \
  binutils coreutils build-essential \
  texlive-full texlive-extra-utils \
  ghostscript inkscape pdftk-java python-is-python3 \
  python3 python3-pygments pandoc \
  && apt-get autoclean -y && apt-get autoremove -y && apt-get clean -y && rm -rf /var/lib/apt/lists/*

# Fail the build, not the documents, when a base bump drops or renames a tool they call.
RUN pdflatex --version && biber --version && latexmk -v && pandoc --version && pdftk --version \
  && pygmentize -V && gs --version && inkscape --version >/dev/null

WORKDIR /workspace

CMD ["/bin/bash"]
