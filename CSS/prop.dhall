let Declaration = ./Declaration.dhall

let prop
    : Text → Text → Declaration
    = λ(property : Text) → λ(value : Text) → { property, value }

in  prop
