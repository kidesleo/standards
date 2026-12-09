# standards

[![AI:W WRITE](https://img.shields.io/badge/AI-WRITE-grey?style=flat&logoSize=auto&labelColor=13171f)](https://0rwx.com)

My lint, format, type and repo rules, packaged as a [Copier](https://copier.readthedocs.io) template that starts a new project with them already set up.

Status: experimental, being built.

## Quick start

```bash
uvx copier copy --trust gh:kidesleo/standards my-project
```

Copier asks for the project type (Python, TypeScript on Node, Next.js, Cloudflare Worker, Rust or Go) and a name, then writes the project into `my-project`.

To pull later rule changes into a project made from this template, run this inside it:

```bash
uvx copier update --trust
```

## Usage

`template/` is what gets copied into a new project. Each non-obvious rule carries its reason as a comment beside it.

## How AI was used

[![AI:W WRITE](https://img.shields.io/badge/AI-WRITE-grey?style=flat&logoSize=auto&labelColor=13171f)](https://0rwx.com)
**AI:W, AI collaboration** ([0rwx](https://0rwx.com)). I selected and curated the standards. pi with Claude Opus 5.5 wrote the boilerplate and scaffolded the configs. I reviewed every change before it was committed.

## License

MIT. The starting rule set comes from [sarj-ai/standards](https://github.com/sarj-ai/standards), also MIT.
