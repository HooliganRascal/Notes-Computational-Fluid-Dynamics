TEX      := Computational_Methods_for_Fluid_Dynamics.tex
PDF      := $(TEX:.tex=.pdf)
XELATEX  := xelatex
XELATEXFLAGS := -interaction=nonstopmode -halt-on-error -synctex=1

.PHONY: all clean cleanall

all: $(PDF)

$(PDF): $(TEX)
	$(XELATEX) $(XELATEXFLAGS) $(TEX)
	$(XELATEX) $(XELATEXFLAGS) $(TEX)

clean:
	rm -f *.aux *.log *.out *.toc *.synctex.gz

cleanall:
	rm -f *.aux *.log *.out *.toc *.synctex.gz $(PDF)
