# standards

[![AI:W WRITE](https://img.shields.io/badge/AI-WRITE-grey?style=flat&logoSize=auto&labelColor=13171f)](https://0rwx.com)

My lint, format, type and repo rules, packaged as a [Copier](https://copier.readthedocs.io) template that starts a new project with them already set up.

Status: experimental, being built.

## Quick start

Install the `kstd` command once:

```bash
uv tool install git+https://github.com/kidesleo/standards
```

Start a project (types: `python`, `ts-node`, `nextjs`, `worker`, `rust`, `go`):

```bash
kstd new rust my-crate
```

Copier asks for a name and a few details, writes the project, installs its tools and hooks, and leaves it passing `mise run check`.

To pull later rule changes into a project made from this template, run this inside it:

```bash
kstd update
```

Both commands pass extra options to `copier copy` and `copier update`. Without `kstd`, the same works with `uvx copier copy --trust gh:kidesleo/standards my-project`.

## Usage

`template/` is what gets copied into a new project. Each non-obvious rule carries its reason as a comment beside it.

## How AI was used

[![AI:W WRITE](https://img.shields.io/badge/AI-WRITE-grey?style=flat&logoSize=auto&labelColor=13171f)](https://0rwx.com)
**AI:W, AI collaboration** ([0rwx](https://0rwx.com)). I selected and curated the standards. pi with Claude Opus 5.5 wrote the boilerplate and scaffolded the configs. I reviewed every change before it was committed.

## License

MIT. The starting rule set comes from [sarj-ai/standards](https://github.com/sarj-ai/standards), also MIT.
