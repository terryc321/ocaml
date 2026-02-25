
## sdl2

```
opam install tsdl

The following actions will be performed:
=== install 13 packages
  ∗ conf-libffi       2.0.0  [required by ctypes-foreign]
  ∗ conf-pkg-config   4      [required by conf-sdl2, ctypes-foreign]
  ∗ conf-sdl2         1      [required by tsdl]
  ∗ csexp             1.5.2  [required by dune-configurator]
  ∗ ctypes            0.24.0 [required by tsdl]
  ∗ ctypes-foreign    0.24.0 [required by tsdl]
  ∗ dune-configurator 3.21.1 [required by ctypes, ctypes-foreign]
  ∗ integers          0.7.0  [required by ctypes]
  ∗ ocamlbuild        0.16.1 [required by tsdl]
  ∗ ocamlfind         1.9.8  [required by tsdl]
  ∗ stdlib-shims      0.3.0  [required by integers]
  ∗ topkg             1.1.1  [required by tsdl]
  ∗ tsdl              1.2.0

Proceed with ∗ 13 installations? [Y/n] y

<><> Processing actions <><><><><><><><><><><><><><><><><><><><><><><><><><><><>
⬇ retrieved csexp.1.5.2  (cached)
∗ installed conf-pkg-config.4
⬇ retrieved ctypes.0.24.0, ctypes-foreign.0.24.0  (https://opam.ocaml.org/cache)
∗ installed conf-libffi.2.0.0
∗ installed conf-sdl2.1
⬇ retrieved ocamlbuild.0.16.1  (cached)
⬇ retrieved ocamlfind.1.9.8  (cached)
⬇ retrieved stdlib-shims.0.3.0  (cached)
⬇ retrieved dune-configurator.3.21.1  (cached)
⬇ retrieved topkg.1.1.1  (cached)
∗ installed stdlib-shims.0.3.0
⬇ retrieved integers.0.7.0  (https://opam.ocaml.org/cache)
⬇ retrieved tsdl.1.2.0  (https://opam.ocaml.org/cache)
∗ installed csexp.1.5.2
∗ installed integers.0.7.0
∗ installed dune-configurator.3.21.1
∗ installed ocamlfind.1.9.8
∗ installed ocamlbuild.0.16.1
∗ installed ctypes.0.24.0
∗ installed ctypes-foreign.0.24.0
∗ installed topkg.1.1.1
∗ installed tsdl.1.2.0
Done.

```



## ocaml refresher

https://dev.realworldocaml.org/platform.html


start with creating a hello project 


```
#
eval $(opam env)

# create new project
dune init project hello 

# 
cd hello

# create a separate switch context
opam switch create . 

# run tests 
dune test

# build 
dune build

# run executable in _build/default/bin/main.exe
dune exec bin/main.exe 

```


