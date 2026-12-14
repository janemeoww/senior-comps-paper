LATEX = latexmk -pdf --shell-escape

.PHONY: default clean

default: document.pdf

document.pdf: Makefile *.tex *.bib oxycomps.sty $(wildcard screenshots/*)
	$(LATEX) document

clean:
	latexmk -c document
