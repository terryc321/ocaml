
# main




# ocaml setup

## start

for making a new ocaml project called my-project

```
eval $(opam env)
dune init proj my-project
cd my-project
opam switch create . 
```

## build

```
# build if already in switch context
dune build
```


```
# use this if not in a switch context ?
opam exec -- dune build 
```

## test


## run

```
# even though no bin/main.exe exists
# 
dune exec ./bin/main.exe
```



