# Makefile for ICML 2025 Paper

PAPER = main
SECTIONS = sections/*.tex
BIBTEX = references.bib

.PHONY: all clean pdf view

all: pdf

pdf: $(PAPER).pdf

$(PAPER).pdf: $(PAPER).tex $(SECTIONS) $(BIBTEX) icml2025.sty
	pdflatex $(PAPER)
	bibtex $(PAPER)
	pdflatex $(PAPER)
	pdflatex $(PAPER)

view: pdf
	@if command -v xdg-open > /dev/null; then \
		xdg-open $(PAPER).pdf; \
	elif command -v open > /dev/null; then \
		open $(PAPER).pdf; \
	else \
		echo "Please open $(PAPER).pdf manually"; \
	fi

clean:
	rm -f $(PAPER).aux $(PAPER).bbl $(PAPER).blg $(PAPER).log $(PAPER).out $(PAPER).pdf
	rm -f sections/*.aux

cleanall: clean
	rm -f $(PAPER).pdf

# For quick iteration without bibliography
quick:
	pdflatex $(PAPER)

# Check for LaTeX errors
check:
	@pdflatex -interaction=nonstopmode $(PAPER) > /dev/null 2>&1 && echo "✓ No LaTeX errors" || echo "✗ LaTeX errors found"

# Word count (approximate)
wc:
	@detex $(PAPER).tex sections/*.tex | wc -w
	@echo "words (approximate, excluding references and captions)"
