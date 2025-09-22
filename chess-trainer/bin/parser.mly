%token 
MATE MOVE
INT DOT 
WHITE_WIN BLACK_WIN DRAW UNKNOWN_RESULT
CASTLE EOF
OPEN_B CLOSE_B ID STRING
%type <string list> 
number_move move white_move 
black_move end_game end_res 
opt next_move
tags partie parties
%start <unit> main
%%

main:
    parties EOF                            { List.iter print_endline $1 }

parties:
    |   partie parties                  { $1 @ $2 }
    |   /* empty */                     { [] }

partie:
    OPEN_B ID STRING CLOSE_B tags       { "tag" :: $5}

tags:
    |   partie                          { $1 }
    |   number_move                     { $1 }

number_move:
    INT DOT white_move                  { "number" :: $3 }

move:
    | MOVE                              { "move" :: []}
    | CASTLE                            { "castle" :: []}

white_move:
    | move next_move                    { $1 @ $2 }

next_move:
    | black_move                        { $1 }
    | end_game                          { $1 }

black_move:
    | move number_move                  { $1 @ $2 }
    | move end_game                     { $1 @ $2 }

end_game:
    | MATE opt                          { "mate" :: $2}
    | end_res                           { $1 }

opt:
      /*empty*/                         { [] }
    | end_res                           { $1 }

end_res:
    | WHITE_WIN                         { ["white_win"] }
    | BLACK_WIN                         { ["black_win"] }
    | DRAW                              { ["draw"] }
    | UNKNOWN_RESULT                    { ["unknown_result"]}