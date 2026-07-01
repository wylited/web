# Justfile for building Typst website

# Default recipe
default:
    @just --list

clean:
    @rm -r dist/

serve:
    @typst watch --features bundle --features html --format bundle index.typ dist/

build:
    @typst c --features bundle --features html --format bundle index.typ dist/
