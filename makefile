FILES = namma-metro.md \
		metadata.yaml

OUTPUT = build

FLAGS = --citeproc \
		--bibliography=bibliography.bib \
		--csl=bibliography.csl \
		-s \
		-f markdown

FLAGS_PDF = --template=template.latex

all: pdf

pdf:
	mkdir -p $(OUTPUT)
	pandoc -o $(OUTPUT)/namma-metro.pdf $(FLAGS) $(FLAGS_PDF) $(FILES)

clean:
	rm -rf $(OUTPUT)
