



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


