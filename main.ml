open Parser
open Lexer

let () =
  let ic = open_in "Abdusattorov.pgn" in
  let lexbuf = Lexing.from_channel ic in
  try
    Parser.main Lexer.token lexbuf;
    print_endline "Well structured game."
  with
  | Parser.Error ->
      (* On récupère la position courante dans le lexbuf *)
      let pos = lexbuf.Lexing.lex_curr_p in
      Printf.eprintf "Parser error at line %d, column %d\n"
        pos.Lexing.pos_lnum
        (pos.Lexing.pos_cnum - pos.Lexing.pos_bol);
      exit 1