let CSS = ./package.dhall

let example0 =
        assert
      :     CSS.render
              2
              [ CSS.rule
                  "body"
                  [ CSS.prop "margin" "0", CSS.prop "font-family" "sans-serif" ]
              , CSS.rule
                  ".container"
                  [ CSS.prop "max-width" "800px", CSS.prop "margin" "0 auto" ]
              , CSS.media
                  "(max-width: 600px)"
                  [ { selector = ".container"
                    , declarations = [ CSS.prop "width" "100%" ]
                    }
                  ]
              , CSS.import "https://fonts.googleapis.com/css?family=Roboto"
              ]
        ===  ''
             body {
               margin: 0;
               font-family: sans-serif;
             }

             .container {
               max-width: 800px;
               margin: 0 auto;
             }

             @media (max-width: 600px) {
               .container {
                 width: 100%;
               }
             }

             @import url("https://fonts.googleapis.com/css?family=Roboto");''

in  True
