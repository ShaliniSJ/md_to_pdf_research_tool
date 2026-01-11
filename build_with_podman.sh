#!/bin/bash
mkdir -p build
echo "Building PDF using Podman container..."

podman run --rm \
    --volume "$(pwd):/data:z" \
    --user $(id -u):$(id -g) \
    pandoc/extra \
    nama-metro.md \
    -o build/nama-metro.pdf \
    --template=template.latex \
    --bibliography=bibliography.bib \
    --csl=bibliography.csl \
    --pdf-engine=pdflatex

echo "Build complete. Output: build/nama-metro.pdf"
