let Rule = ./Rule.dhall

let Statement = ./Statement.dhall

let media
    : Text → List Rule → Statement
    = λ(query : Text) →
      λ(rules : List Rule) →
        Statement.MediaQuery { query, rules }

in  media
