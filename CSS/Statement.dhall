let Rule = ./Rule.dhall

in  < Rule : Rule
    | MediaQuery : { query : Text, rules : List Rule }
    | Import : Text
    | Raw : Text
    >
