let Declaration = ./Declaration.dhall

let Rule = ./Rule.dhall

let Statement = ./Statement.dhall

let mkRule
    : Text → List Declaration → Statement
    = λ(selector : Text) →
      λ(declarations : List Declaration) →
        Statement.Rule { selector, declarations }

in  mkRule
