# Namma Metro Research Paper

This directory contains the source files for the research paper "Namma Metro: AI-Driven Train Induction Planning & Scheduling". The paper is written in Markdown and uses Pandoc with an IEEE template for PDF generation.

## File Structure

- `nama-metro.md`: The main content of the paper.
- `metadata.yaml`: Contains the title, authors, and abstract for the IEEE template.
- `bibliography.bib`: BibTeX file containing all references.
- `bibliography.csl`: The citation style file (IEEE).
- `template.latex`: The IEEE LaTeX template used by Pandoc.
- `makefile`: Automation script for building the PDF.
- `build_with_podman.sh`: Script to build using a container (no local LaTeX needed).
- `build/`: Directory where the generated PDF is stored.

## Prerequisites & Installation

You can build the paper using either a **Container (Podman/Docker)** or a **Native Installation**. The container method is recommended as it avoids installing large LaTeX dependencies.

### Option A: Container Method (Recommended)
You only need **Podman** (or Docker).
*   **Fedora/RHEL**: `sudo dnf install podman`
*   **Ubuntu/Debian**: `sudo apt install podman`

### Option B: Native Method
You need **Pandoc**, **Make**, and a full **LaTeX** distribution.

**Fedora:**
```bash
sudo dnf install pandoc make texlive-scheme-full
```

**Ubuntu/Debian:**
```bash
sudo apt install pandoc make texlive-full
```

## How to Build

### 1. Using Podman (No LaTeX installed)
Run the provided script to build inside a container:
```bash
chmod +x build_with_podman.sh
./build_with_podman.sh
```

### 2. Using Make (Native)
If you have the native prerequisites installed:
```bash
make
```
To clean up build artifacts:
```bash
make clean
```

### 3. HTML Preview
Generate a quick HTML preview without LaTeX:
```bash
pandoc nama-metro.md -o build/nama-metro.html
```

## How to Edit

1.  **Main Content**: Open `nama-metro.md` and edit the text using standard Markdown.
2.  **Authors & Abstract**: Modify `metadata.yaml` to change author details, affiliations, or the abstract.
3.  **Citations**:
    - To cite a source in the text, use `[@citationKey]` (e.g., `[@cordeau2011survey]`).
    - To add a new source, add the BibTeX entry to `bibliography.bib`.
    - The reference list at the end of the paper is automatically generated.
