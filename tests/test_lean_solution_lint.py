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
        assert args[:3] == ["lean", "--run", "../tools/lint_modules.lean"]
        if project[0] in args and len(args) > 4:
            return subprocess.CompletedProcess(args, 2)
        checked.extend(args[3:])
        return subprocess.CompletedProcess(args, 0)

    monkeypatch.setattr(lint.subprocess, "run", run)
    lint.main()
    assert checked == project
    assert not list((lint.LIB / "TopologyByExample").iterdir())


def test_linter_failure_is_fatal_and_cleans_up(project, monkeypatch):
    def run(args, **kwargs):
        return subprocess.CompletedProcess(args, 1)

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
