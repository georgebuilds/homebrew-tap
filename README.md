# homebrew-tap

Homebrew formulae for [@georgebuilds](https://github.com/georgebuilds) projects.

## Install

Run the command for the tool you want. Homebrew adds the tap automatically.

```bash
brew install georgebuilds/tap/carlos
brew install georgebuilds/tap/packrat
brew install georgebuilds/tap/knopher
```

On Homebrew versions that enforce tap trust, installing by the full name records trust for that formula alone. Run the command only if you trust the formula's code to run on your machine.

## Formulae

| Formula | Project | Source |
|---------|---------|--------|
| `carlos` | A pure-Go TUI agent with skill induction and sub-agent supervision | [georgebuilds/carlos](https://github.com/georgebuilds/carlos) |
| `packrat` | TUI archival tool | [georgebuilds/packrat](https://github.com/georgebuilds/packrat) |
| `knopher` | Zero-dependency local CLI for OKF v0.3 Markdown knowledge bundles (with `knp` alias) | [georgebuilds/knopher](https://github.com/georgebuilds/knopher) |

Carlos and Packrat use [GoReleaser](https://goreleaser.com) to generate their formulae. Make lasting changes in each upstream release configuration, since regeneration can overwrite edits in this tap.

Knopher is maintained separately. Use [Knopher's upstream formula](https://github.com/georgebuilds/knopher/blob/main/packaging/homebrew/knopher.rb) as the template and update `Formula/knopher.rb` with the released source tag and checksum.
