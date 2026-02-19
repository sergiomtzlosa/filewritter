LATEXMK = latexmk
PDFTARGET = test.pdf

sty: filewritter.ins filewritter.dtx
	latex -interaction=nonstopmode filewritter.ins

all: sty
	$(LATEXMK) -pdf -pdflatex="pdflatex -interaction=nonstopmode -shell-escape %O %S" test.tex

doc: sty
	pdflatex -interaction=nonstopmode filewritter.dtx
	pdflatex -interaction=nonstopmode filewritter.dtx
	$(LATEXMK) -pdf doc/manual.tex

clean:
	$(LATEXMK) -c
	rm -f filewritter.sty

docs: doc
