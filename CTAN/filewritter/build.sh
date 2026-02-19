#!/bin/sh
set -e

# 1. Extract .sty from .dtx via the installer
echo "Running filewritter.ins to extract .sty..."
latex -interaction=nonstopmode filewritter.ins

# 2. Build the DTX documentation
echo "Building documentation from filewritter.dtx..."
pdflatex -interaction=nonstopmode filewritter.dtx
pdflatex -interaction=nonstopmode filewritter.dtx

# 3. Build the manual
echo "Building manual from doc/manual.tex..."
latexmk -pdf doc/manual.tex

# 4. Build the test example
echo "Building example (test.tex) with -shell-escape..."
latexmk -pdf -pdflatex="pdflatex -interaction=nonstopmode -shell-escape %O %S" test.tex

echo "Build complete."
