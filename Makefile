.PHONY: paper typst

paper:
	mkdir -p build
	cp main.tex build/
	cd build && pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
	cd build && pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
	mv build/main.pdf build/paper.pdf

typst:
	mkdir -p build
	typst compile --pdf-standard 1.7 main.typ build/paper-typst.pdf
