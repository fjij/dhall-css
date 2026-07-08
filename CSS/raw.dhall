let Statement = ./Statement.dhall

let raw
    : Text → Statement
    = λ(css : Text) → Statement.Raw css

in  raw
