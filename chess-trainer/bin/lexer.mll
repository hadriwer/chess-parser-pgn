{
    open Parser
}

let digit = ['0' - '9']
let int = digit+
let piece = ['K''Q''N''B''R']
let chess_lettre = ['a'-'h']
let chess_int = ['1' - '8']
let x = "x"
let move =
    ((chess_lettre (chess_int | x chess_lettre chess_int))
    | piece
        ( x 
        | chess_lettre x
        | chess_lettre chess_int x
        | chess_lettre chess_int
        | chess_lettre
        | chess_int x
        | chess_int)?
        chess_lettre chess_int)(['=']piece)?(['+'])?
let mate = '#'
let id = ['A'-'Z''a'-'z''0'-'9']+

rule token = parse
    |   int                             { INT }
    |   "."                             { DOT }
    |   ("O-O"|"O-O-O")['+']?           { CASTLE}
    |   "½–½"
    |   "1/2-1/2"                       { DRAW }
    |   "0-1"                           { BLACK_WIN }
    |   "1-0"                           { WHITE_WIN }
    |   "*"                             { UNKNOWN_RESULT }
    |   move                            { MOVE }
    |   mate                            { MATE }
    (* Low priority for tags *)
    |   '['                             { OPEN_B }
    |   id                              { ID }
    |   '"' ([^'"'])* '"'               { STRING }
    |   ']'                             { CLOSE_B }
    |   eof                             { EOF }
    |   '\n'                            { Lexing.new_line lexbuf; token lexbuf }
    |   ['\t'' ']                       { token lexbuf }
    |   _ as c                          {
                                            if c >= '!' && c <= '~' then
                                            Printf.eprintf "Unexpected char: %c\n" c
                                            else
                                            () ;
                                            token lexbuf
                                        }

