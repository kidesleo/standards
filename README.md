# standards

[![AI:W WRITE](https://img.shields.io/badge/AI-WRITE-grey?style=flat&logoSize=auto&labelColor=13171f)](https://0rwx.com)

My lint, format, type and commit rules as a [Copier](https://copier.readthedocs.io) template that starts new projects with them set up.

Status: experimental, rules change often.

## Quick start

You need [uv](https://docs.astral.sh/uv/) and [mise](https://mise.jdx.dev).

```bash
uv tool install git+https://github.com/kidesleo/standards
kstd new python my-project
cd my-project
mise run check
```

Copier asks for a name and a few details. It then installs the tools and git hooks, and `mise run check` passes.

## Usage

Pick a type for `kstd new <type> <dir>`:

| Type | Gets |
|---|---|
| `python` | uv, Ruff (all rules), ty, pytest |
| `ts-node` | pnpm, oxlint with type checks, oxfmt, Vitest, knip |
| `nextjs` | the `ts-node` set plus React, a11y and Next.js rules, Tailwind |
| `worker` | the `ts-node` set plus Hono, Wrangler, Workers-runtime tests |
| `rust` | Clippy pedantic, rustfmt, cargo-deny, cargo-machete |
| `go` | golangci-lint (strict config), gofumpt |

Every type also gets typos, gitleaks, rumdl, yamllint, taplo, shellcheck, shfmt, ast-grep, Renovate and a CI workflow. A lefthook pre-commit hook runs `mise run check`. Commit messages must be one `type(scope): summary` line with no body.

Pull later rule changes into a project from inside it:

```bash
kstd update
```

Extra options pass through to `copier copy` and `copier update`, for example `kstd new rust my-crate --defaults`.

## Configuration

| Name | Default | What it does |
|---|---|---|
| `KSTD_SOURCE` | `gh:kidesleo/standards` | Template to copy from, such as a local checkout. |

## How AI was used

[![AI:W WRITE](https://img.shields.io/badge/AI-WRITE-grey?style=flat&logoSize=auto&labelColor=13171f)](https://0rwx.com)
**AI:W, AI collaboration** ([0rwx](https://0rwx.com)). I selected and curated the standards. pi with Claude Opus 5.5 wrote the boilerplate and scaffolded the configs. I reviewed every change before it was committed.

## Help

Open an [issue](https://github.com/kidesleo/standards/issues).

## License

MIT. The starting rule set comes from [sarj-ai/standards](https://github.com/sarj-ai/standards), also MIT.
