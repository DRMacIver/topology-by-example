"""Exercise the clean lint runner without a Lean toolchain or project artifacts."""

import importlib.util
from pathlib import Path
import subprocess

import pytest


spec = importlib.util.spec_from_file_location(
    "lean_solution_lint", Path(__file__).parents[1] / "tools/lean_solution_lint.py"
)
lint = importlib.util.module_from_spec(spec)
spec.loader.exec_module(lint)


@pytest.fixture
def project(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    (lint.LIB / "TopologyByExample").mkdir(parents=True)
    for name in ["A", "Nested/B", "Nested/C", "Nested/D", "Z"]:
        file = lint.SOURCES / (name + ".lean")
        file.parent.mkdir(parents=True, exist_ok=True)
        file.touch()
    monkeypatch.setattr(lint, "BATCH_SIZE", 3)
    return ["TopologyByExample.OpenProblems.Solutions." + name
            for name in ["A", "Nested.B", "Nested.C", "Nested.D", "Z"]]


def test_batches_cover_nested_solutions_and_split_incompatible_imports(project, monkeypatch):
    checked = []

    def run(args, **kwargs):
        if args[0] == "lean":
            imports = Path(args[-1]).read_text().splitlines()
            conflict = f"import {project[0]}" in imports and len(imports) > 1
            return subprocess.CompletedProcess(args, int(conflict))
        assert args[:2] == [lint.DRIVER, "--no-build"] and kwargs["check"]
        if args[2] in project:
            checked.append(args[2])
        else:
            assert args[2].startswith("TopologyByExample.")
            source = lint.LIB.joinpath(*args[2].split(".")).with_suffix(".lean")
            checked.extend(line.removeprefix("import ") for line in source.read_text().splitlines())

    monkeypatch.setattr(lint.subprocess, "run", run)
    lint.main()
    assert checked == project
    assert not list((lint.LIB / "TopologyByExample").iterdir())


def test_linter_failure_is_fatal_and_cleans_up(project, monkeypatch):
    def run(args, **kwargs):
        if args[0] == "lean":
            return subprocess.CompletedProcess(args, 0)
        assert kwargs["check"]
        raise subprocess.CalledProcessError(1, args)

    monkeypatch.setattr(lint.subprocess, "run", run)
    with pytest.raises(subprocess.CalledProcessError):
        lint.main()
    assert not list((lint.LIB / "TopologyByExample").iterdir())


def test_changed_modules_only(project, monkeypatch):
    selected = ["TopologyByExample.Spaces.Example", project[0]]
    checked = []
    monkeypatch.setattr(lint, "lint_batch", checked.extend)
    lint.main(selected)
    assert checked == selected
