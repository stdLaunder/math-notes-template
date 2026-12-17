.PHONY: all xe clean
all:
	latexmk -pdf main.tex
xe:
	latexmk -xelatex main.tex
clean:
	latexmk -C main.tex
