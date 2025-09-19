
lex_file = lexer.mll
yacc_file = parser.mly
out_file = chess_parse.o

all:
	@ocamllex $(lex_file)
	@menhir $(yacc_file)
	@ocamlc -o $(out_file) parser.mli parser.ml lexer.ml main.ml

clean:
	@rm -rf $(out_file) *.cmi *.cmo *.mli parser.ml lexer.ml