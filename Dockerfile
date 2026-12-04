FROM ubuntu:latest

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

WORKDIR /workspace

CMD ["/bin/bash"]
