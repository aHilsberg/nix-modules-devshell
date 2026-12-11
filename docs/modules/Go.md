---
audience:
    - developer
type: reference
topic:
    - go
    - formatting
    - linting
last-substantial-update: "2026-12-11"
---

# Go Module {#go}

## Available Commands {#go-commands}

When `go.enable = true`, these commands are available in the development shell:

| Command             | Purpose                                  |
| ------------------- | ---------------------------------------- |
| `go`                | Build, test, and manage Go projects      |
| `gopls`             | Go language server for editors           |
| `go-lint`           | Run golangci-lint with Go Critic enabled |
| `golangci-lint run` | Run linters without the shell preset     |
| `gofumpt`           | Format individual Go files               |

Run `go-lint` to lint without formatting. It enables Go Critic (`gocritic`) in addition to the project's
`golangci-lint` configuration and forwards any arguments.

## Formatting {#go-formatting}

With `formatting.enable` set, `go.enable` registers `gofumpt` and GolangCI-Lint for `*.go` files. `nix fmt` runs
`gofumpt` first, then lints each Go module containing a selected file with Go Critic enabled. The linter reports
issues without fixing them and skips files outside a Go module. To run only the formatter, use
`nix fmt -- --formatters gofumpt`.

`gofumpt` does not read EditorConfig, and the module does not map any
[common EditorConfig settings](../Formatting.md#editorconfig) to formatter options. It uses tabs for indentation
and spaces for alignment.
