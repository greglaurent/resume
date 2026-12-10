# Resume — compile helpers.

# Default recipe: list recipes.
default:
    @just --list

# Compile the resume. Positional args: filename, output.
#   just build                          # output/Gregory_Laurent.pdf
#   just build resume                   # output/resume.pdf
#   just build Gregory_Laurent builds   # builds/Gregory_Laurent.pdf
build filename="Gregory_Laurent" output="output":
    mkdir -p {{ output }}
    typst compile main.typ {{ output }}/{{ filename }}.pdf
