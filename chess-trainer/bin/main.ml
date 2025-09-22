(***
  Function that verifying that the pgn repertoire is correct without 
  syntax errors.
  @param path path to the pgn file
*)
let verif_parsing_chess_game path =
  let ic = open_in path in
  let lexbuf = Lexing.from_channel ic in
  try
    Parser.main Lexer.token lexbuf;
    true
  with
  | Parser.Error ->
      (* On récupère la position courante dans le lexbuf *)
      let pos = lexbuf.Lexing.lex_curr_p in
      Printf.eprintf "Parser error at line %d, column %d\n"
        pos.Lexing.pos_lnum
        (pos.Lexing.pos_cnum - pos.Lexing.pos_bol);
      false
  ;;

let () =
  let can_parse = verif_parsing_chess_game "./bd/Modern.pgn" in
  print_endline (string_of_bool can_parse);