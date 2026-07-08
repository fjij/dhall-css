let Statement = ./Statement.dhall

let mkImport
    : Text → Statement
    = λ(url : Text) → Statement.Import url

in  mkImport
