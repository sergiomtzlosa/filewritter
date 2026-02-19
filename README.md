# filewritter — write LaTeX variables to external files

Small LaTeX package to persist macro values to external files and recover them later.

Usage
-----

Load the package with `\usepackage{filewritter}` and use `\WriteVariable{<file>}{<name>}{<value>}` to append a macro definition to `<file>`.

See `test.tex` for a complete example.

License: MIT

Build
-----

To build the example PDF (requires `latexmk` and a TeX distribution):

```sh
cd CTAN/filewritter
make
```

Or run the build script:

```sh
./build.sh
```

Both commands enable `-shell-escape` which is required by the package.
