#!/usr/bin/env bash
rm -f build/
mkdir -p build
pdflatex -output-directory=build report.tex
BIBINPUTS=.: bibtex build/report
pdflatex -output-directory=build report.tex
pdflatex -output-directory=build report.tex
mv build/report.pdf ./