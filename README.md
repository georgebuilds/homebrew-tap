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

## First run

After installing a tool, try its read-only command. Each works offline in an empty directory.

| Tool | First command | What to look for |
|------|---------------|------------------|
| Carlos | `carlos help` | Under `Usage:`, find `carlos please [flags] <prompt>` for a headless agent run and `carlos sessions list` for past chats. |
| Packrat | `packrat add --help` | The usage line starts with `usage: packrat add <url>`. It lists `--lfs`, `--branches`, and `--disabled` for configuring a repository archive. |
| Knopher | `knp search --help` | Under `Usage of knp search:`, find `-paths-only` to print matching paths and `-tag` to filter a knowledge bundle by tag. |

To see the installed release, run `carlos version`, `packrat --version`, or `knp --version`.

## Formulae

| Formula | Project | Source |
|---------|---------|--------|
| `carlos` | A pure-Go TUI agent with skill induction and sub-agent supervision | [georgebuilds/carlos](https://github.com/georgebuilds/carlos) |
| `packrat` | TUI archival tool | [georgebuilds/packrat](https://github.com/georgebuilds/packrat) |
| `knopher` | Zero-dependency local CLI for OKF v0.3 Markdown knowledge bundles (with `knp` alias) | [georgebuilds/knopher](https://github.com/georgebuilds/knopher) |

All three formulae install macOS and Linux binaries from their GitHub Releases. GoReleaser generates each formula from its upstream configuration, so make lasting changes upstream rather than editing `Formula/*.rb` directly. Knopher also installs the `knp` alias, and the [tap sync workflow](.github/workflows/sync-knopher.yml) checks its latest stable release daily and tests a changed formula on Linux and macOS before publishing `Formula/knopher.rb`.

| Project | Formula generation | Tap formula and release artifacts |
|---------|--------------------|-----------------------------------|
| Carlos | [Release configuration](https://github.com/georgebuilds/carlos/blob/main/.goreleaser.yaml) | [`Formula/carlos.rb`](Formula/carlos.rb) · [GitHub Releases](https://github.com/georgebuilds/carlos/releases) (macOS and Linux binaries) |
| Packrat | [Release configuration](https://github.com/georgebuilds/packrat/blob/main/.goreleaser.yaml) | [`Formula/packrat.rb`](Formula/packrat.rb) · [GitHub Releases](https://github.com/georgebuilds/packrat/releases) (macOS and Linux binaries) |
| Knopher | [Release configuration](https://github.com/georgebuilds/knopher/blob/main/.goreleaser.yaml) | [`Formula/knopher.rb`](Formula/knopher.rb) · [GitHub Releases](https://github.com/georgebuilds/knopher/releases) (macOS and Linux binaries, synced by workflow) |
