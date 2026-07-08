let List/map =
      https://raw.githubusercontent.com/dhall-lang/dhall-lang/v23.1.0/Prelude/List/map.dhall
        sha256:dd845ffb4568d40327f2a817eb42d1c6138b929ca758d50bc33112ef3c885680

let Text/concatSep =
      https://raw.githubusercontent.com/dhall-lang/dhall-lang/v23.1.0/Prelude/Text/concatSep.dhall
        sha256:e4401d69918c61b92a4c0288f7d60a6560ca99726138ed8ebc58dca2cd205e58

let Text/concat =
      https://raw.githubusercontent.com/dhall-lang/dhall-lang/v23.1.0/Prelude/Text/concat.dhall
        sha256:731265b0288e8a905ecff95c97333ee2db614c39d69f1514cb8eed9259745fc0

let Text/spaces =
      https://raw.githubusercontent.com/dhall-lang/dhall-lang/v23.1.0/Prelude/Text/spaces.dhall
        sha256:fccfd4f26601e006bf6a79ca948dbd37c676cdd0db439554447320293d23b3dc

let Declaration = ./Declaration.dhall

let Rule = ./Rule.dhall

let Statement = ./Statement.dhall

let renderDeclaration = λ(d : Declaration) → "${d.property}: ${d.value};"

let renderDeclarations =
      λ(indentN : Natural) →
      λ(declarations : List Declaration) →
        let lines =
              List/map
                Declaration
                Text
                ( λ(d : Declaration) →
                    Text/concat [ Text/spaces indentN, renderDeclaration d ]
                )
                declarations

        in  Text/concatSep "\n" lines

let renderRule =
      λ(indentN : Natural) →
      λ(baseIndent : Natural) →
      λ(r : Rule) →
        Text/concat
          [ Text/spaces baseIndent
          , r.selector
          , ''
             {
            ''
          , renderDeclarations (baseIndent + indentN) r.declarations
          , "\n"
          , Text/spaces baseIndent
          , "}"
          ]

let renderStatement =
      λ(indentN : Natural) →
      λ(s : Statement) →
        merge
          { Rule = λ(r : Rule) → renderRule indentN 0 r
          , MediaQuery =
              λ(m : { query : Text, rules : List Rule }) →
                let renderedRules =
                      List/map Rule Text (renderRule indentN indentN) m.rules

                in  Text/concat
                      [ "@media "
                      , m.query
                      , ''
                         {
                        ''
                      , Text/concatSep "\n" renderedRules
                      , ''

                        }''
                      ]
          , Import = λ(url : Text) → "@import url(\"${url}\");"
          , Raw = λ(css : Text) → css
          }
          s

let render
    : Natural → List Statement → Text
    = λ(indentN : Natural) →
      λ(statements : List Statement) →
        let rendered =
              List/map Statement Text (renderStatement indentN) statements

        in  Text/concatSep "\n\n" rendered

in  render
