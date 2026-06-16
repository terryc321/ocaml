

all:	prog


frankencurses.cmo:	frankencurses.ml
	ocamlc -c frankencurses.ml
# creates frankencurses.cmi and frankencurses.cmo

frankencurses_stubs.o:	frankencurses_stubs.c
	ocamlc -c frankencurses_stubs.c
# just makes frankencurses_stubs.o 

prog: 	frankencurses.cmo frankencurses_stubs.o prog.ml
	ocamlc -custom -o prog -I +unix unix.cma frankencurses.cmo prog.ml frankencurses_stubs.o -cclib -lcurses
# we need to have c library ncurses linked -lcurses 

clean:
	rm -f *.cmi *.cmo *.o prog *~



