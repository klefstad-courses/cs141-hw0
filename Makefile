# `make` builds, `make test` builds and runs your GoogleTest tests, `make clean` removes the build.
# Your own Makefile for main.cpp is src/Makefile (run it with `make -C src`).
.PHONY: all build test clean

all: build

build:
	cmake --preset default >/dev/null && cmake --build build

# Builds and runs each *_gtests target on its own, so an unfinished program never stops the
# tests from running.
test:
	@cmake --preset default >/dev/null 2>&1 || cmake --preset default
	@for t in $$(cmake --build build --target help 2>/dev/null | grep -oE '[A-Za-z0-9_]+_gtests' | sort -u); do \
	  echo "== $$t"; cmake --build build --target $$t && ./build/$$t; done; true

clean:
	rm -rf build build_valgrind
