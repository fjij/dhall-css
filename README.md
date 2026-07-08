# dhall-css

A [Dhall](https://dhall-lang.org/) library for constructing and rendering CSS.

## Usage

Import the package:

```dhall
let CSS = https://raw.githubusercontent.com/fjij/dhall-css/main/CSS/package.dhall
```

### Building CSS

Use `rule` to create rulesets, `prop` for declarations, and `media` for media queries:

```dhall
let CSS = ./CSS/package.dhall

in  CSS.render
      2
      [ CSS.rule
          "body"
          [ CSS.prop "margin" "0"
          , CSS.prop "font-family" "sans-serif"
          ]
      , CSS.rule
          ".container"
          [ CSS.prop "max-width" "800px"
          , CSS.prop "margin" "0 auto"
          ]
      , CSS.media
          "(max-width: 600px)"
          [ { selector = ".container"
            , declarations = [ CSS.prop "width" "100%" ]
            }
          ]
      , CSS.import "https://fonts.googleapis.com/css?family=Roboto"
      ]
```

This produces:

```css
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

@import url("https://fonts.googleapis.com/css?family=Roboto");
```

### API

| Export      | Type | Description |
|-------------|------|-------------|
| `Declaration` | `Type` | A property-value pair |
| `Rule`      | `Type` | A selector with a list of declarations |
| `Statement` | `Type` | A top-level CSS statement (rule, media query, import, or raw CSS) |
| `prop`      | `Text → Text → Declaration` | Create a declaration from a property name and value |
| `rule`      | `Text → List Declaration → Statement` | Create a ruleset from a selector and declarations |
| `media`     | `Text → List Rule → Statement` | Create a media query wrapping a list of rules |
| `import`    | `Text → Statement` | Create an `@import` statement |
| `raw`       | `Text → Statement` | Inject raw CSS text |
| `render`    | `Natural → List Statement → Text` | Render a stylesheet to text with the given indentation width |

## Development

### Prerequisites

- [Nix](https://nixos.org/) with flakes enabled

### Dev Shell

```sh
nix develop
```

### Formatting

```sh
nix fmt
```

### Running Tests

```sh
echo './CSS/tests.dhall' | dhall
```
