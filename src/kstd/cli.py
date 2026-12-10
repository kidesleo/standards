"""The kstd command: copier with the standards template as its source."""

import os
import sys
from typing import Annotated

import typer


app = typer.Typer(no_args_is_help=True, add_completion=False)
PASSTHROUGH = {"allow_extra_args": True, "ignore_unknown_options": True}
Source = Annotated[
    str,
    typer.Option(envvar="KSTD_SOURCE", help="Template to copy from."),
]


def run_copier(*arguments: str) -> None:
    # ruff: ignore[start-process-with-no-shell]
    os.execv(sys.executable, [sys.executable, "-m", "copier", *arguments])


@app.command(context_settings=PASSTHROUGH)
def new(
    context: typer.Context,
    project_type: Annotated[str, typer.Argument(help="Project type; copier lists the choices.")],
    destination: str,
    source: Source = "gh:kidesleo/standards",
) -> None:
    """Start a project; extra options go to copier copy."""
    run_copier(
        "copy",
        "--trust",
        "--data",
        f"type={project_type}",
        *context.args,
        source,
        destination,
    )


@app.command(context_settings=PASSTHROUGH)
def update(context: typer.Context) -> None:
    """Pull later rule changes into a project; arguments go to copier update."""
    run_copier("update", "--trust", "--skip-answered", *context.args)
