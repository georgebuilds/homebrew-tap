# homebrew-tap

Homebrew formulae for [@georgebuilds](https://github.com/georgebuilds) projects.

## Install

```bash
brew tap georgebuilds/tap
```

Then any of:

```bash
brew install carlos    # pure-Go TUI agent
brew install packrat   # TUI archival tool
brew install knopher   # zero-dependency OKF v0.3 CLI (with knp alias)
```

Or as a one-liner:

```bash
brew install georgebuilds/tap/carlos
```

## Formulae

| Formula | Project | Source |
|---------|---------|--------|
| `carlos` | A pure-Go TUI agent with skill induction and sub-agent supervision | [georgebuilds/carlos](https://github.com/georgebuilds/carlos) |
| `packrat` | TUI archival tool | [georgebuilds/packrat](https://github.com/georgebuilds/packrat) |
| `knopher` | Zero-dependency local CLI for OKF v0.3 Markdown knowledge bundles (with `knp` alias) | [georgebuilds/knopher](https://github.com/georgebuilds/knopher) |

Carlos and Packrat use [GoReleaser](https://goreleaser.com) to generate their formulae. Make lasting changes in each upstream release configuration, since regeneration can overwrite edits in this tap.

Knopher is maintained separately. Use [Knopher's upstream formula](https://github.com/georgebuilds/knopher/blob/main/packaging/homebrew/knopher.rb) as the template and update `Formula/knopher.rb` with the released source tag and checksum.
