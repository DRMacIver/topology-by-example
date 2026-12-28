"""Exercise the full-lint block without a Lean toolchain or project artifacts."""

import importlib.util
from pathlib import Path
import tomllib

import pytest

ROOT = Path(__file__).parents[1]


def load(name):
    spec = importlib.util.spec_from_file_location(name, ROOT / f"tools/{name}.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


guard = load("lean_lint_guard")


@pytest.fixture
def lean(tmp_path):
    """A root importing three modules, two of which share an import."""
    sources = {
        "Lib": "module\n\npublic import Lib.A\nimport all Lib.B\npublic meta import Lib.C\n",
        "Lib/A": "import Mathlib.Order.Basic\nimport Lib.Shared\n",
        "Lib/B": "public import Lib.Shared\n",
        "Lib/C": "",
        "Lib/Shared": "/-! No imports. -/\n",
    }
    for name, text in sources.items():
        file = tmp_path / f"{name}.lean"
        file.parent.mkdir(exist_ok=True)
        file.write_text(text)
    return tmp_path


def test_counts_each_loaded_library_module_once(lean):
    assert guard.loaded(["Lib.C"], lean) == 1
    assert guard.loaded(["Lib.A", "Lib.B"], lean) == 3
    assert guard.loaded(["Lib"], lean) == 5
    assert guard.loaded(["Mathlib.Order.Basic", "Lib.Missing"], lean) == 0


def test_limit_applies_to_everything_the_targets_load(lean):
    guard.check(["Lib"], lean, limit=5)
    with pytest.raises(SystemExit, match="more than 4 library modules"):
        guard.check(["Lib"], lean, limit=4)
    with pytest.raises(SystemExit, match="more than 3 library modules"):
        guard.check(["Lib.A", "Lib.B", "Lib.C"], lean, limit=3)


@pytest.mark.parametrize("argv", [[], ["--no-build"], ["--no-build", "--trace"]])
def test_a_lint_without_targets_is_refused(argv, monkeypatch):
    monkeypatch.setattr(guard.os, "execvp", lambda *args: pytest.fail("the linter ran"))
    with pytest.raises(SystemExit, match="Full Lean lints are blocked"):
        guard.main(argv)


def test_a_small_lint_reaches_batteries_with_its_arguments(lean, monkeypatch):
    ran = []
    monkeypatch.chdir(lean)
    monkeypatch.setenv("LAKE", "/toolchain/lake")
    monkeypatch.setattr(guard.os, "execvp", lambda file, args: ran.append((file, args)))
    guard.main(["--no-build", "Lib.A"])
    assert ran == [("/toolchain/lake",
                    ["/toolchain/lake", "exe", "batteries/runLinter", "--no-build", "Lib.A"])]


def test_solution_linter_is_limited_except_on_ci(monkeypatch):
    lint = load("lean_solution_lint")
    batches = []
    monkeypatch.chdir(ROOT / "lean")
    monkeypatch.setattr(lint, "lint_batch", lambda modules, **kwargs: batches.append(modules))
    monkeypatch.delenv("GITHUB_ACTIONS", raising=False)
    for argv in ([], ["--only", *lint.solution_modules()]):
        with pytest.raises(SystemExit, match="Lint blocked"):
            lint.main(argv)
    assert not batches
    monkeypatch.setenv("GITHUB_ACTIONS", "true")
    lint.main([])
    assert sum(batches, []) == lint.solution_modules()


def test_library_root_is_blocked_and_the_module_ci_lints_is_not():
    lean = ROOT / "lean"
    with pytest.raises(SystemExit, match="Lint blocked"):
        guard.check(["TopologyByExample"], lean)
    guard.check(["TopologyByExample.Core"], lean)


def test_lake_lint_runs_the_guard():
    config = tomllib.loads((ROOT / "lean/lakefile.toml").read_text())
    driver = next(exe for exe in config["lean_exe"] if exe["name"] == config["lintDriver"])
    source = (ROOT / f"lean/{driver['root']}.lean").read_text()
    assert '"../tools/lean_lint_guard.py"' in source
