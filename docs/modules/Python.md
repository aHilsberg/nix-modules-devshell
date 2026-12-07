---
audience:
    - developer
type: reference
topic:
    - python
    - formatting
    - type-checking
last-substantial-update: "2026-12-07"
---

# Python Module {#python}

Enabling `python.enable` provides a Python interpreter and the ty type checker in the development shell.
The interpreter can be selected with `python.package`, and dependencies added with `python.extraPackages`.

## Type Checking {#python-type-checking}

Run `ty check` to type-check the project, or `ty check path/to/file.py` to check a specific file.

## Formatting {#python-formatting}

Enabling `python.enable` registers `ruff check --fix` followed by `ruff format` for `*.py` and `*.pyi`.

Ruff does not read EditorConfig natively. The module evaluates EditorConfig against the representative root-level
path `python.py` and passes mapped values as Ruff configuration overrides. It supports all
[common EditorConfig settings](../Formatting.md#editorconfig): `indent_style`, `indent_size` or `tab_width`, and
`max_line_length`. It additionally maps `end_of_line = lf` or `crlf`. Numeric values outside Ruff's accepted ranges
are ignored. Mapped values take precedence while Ruff continues to discover the project's other Ruff settings and
lint rules.

Rules matching `python.py` become one policy for every `*.py` and `*.pyi` file. Rules for `.pyi` only, specific
real paths, and nested `.editorconfig` files do not apply. After changing `.editorconfig`, reevaluate/rebuild the
formatter and reload an existing development shell, for example with `direnv reload`.
