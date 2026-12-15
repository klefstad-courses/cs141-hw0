# CS 141 · hw0

This repository is your workspace for Homework 0. It holds the files you edit and the build,
and nothing else; the assignment itself is the Homework 0 handout on the course site.

## Build and test

```
make          # build ./build/hw from src/main.cpp
make test     # build and run your tests in gtest/
make clean    # remove build output
make -C src   # your own Makefile: builds src/main (make -C src clean removes it)
```

## Layout

- `src/main.cpp` – your program (graded)
- `src/Makefile` – your Makefile, with a `main` rule and a `clean` rule (graded)
- `gtest/` – your GoogleTest tests; `gtest/gtestmain.cpp` is provided, do not edit it
- `CMakeLists.txt`, `CMakePresets.json` – the build; `cmake --preset default && cmake --build build`
  does what `make` does

## Submit

Commit and push your work to this repository, then submit it on Gradescope. Gradescope reads
what is pushed to GitHub, not what is on Openlab.
