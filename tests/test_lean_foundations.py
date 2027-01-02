"""The standalone library boundary and export format, with no Lean install required."""

import json
from pathlib import Path
import tomllib
import zipfile

import pytest

ROOT = Path(__file__).resolve().parents[1]


@pytest.fixture
def foundations(monkeypatch):
    monkeypatch.syspath_prepend(str(ROOT / "tools"))
    import lean_foundations

    return lean_foundations


def test_rejects_indirect_packages_and_missing_modules(foundations):
    graph = {"Logic": {"A"}, "A": {"Lean.Elab.Tactic", "Init"}, "Bridge": {"Mathlib.Data.Set.Basic"}}
    assert foundations.reachable(["Logic"], graph) == {"Logic", "A"}
    graph["A"].add("Bridge")
    with pytest.raises(ValueError, match=r"Bridge imports Mathlib\.Data"):
        foundations.reachable(["Logic"], graph)
    with pytest.raises(ValueError, match="missing foundation source"):
        foundations.reachable(["Gone"], graph)


def test_standalone_manifest_has_no_packages():
    package = ROOT / "lean/Foundations"
    config = tomllib.loads((package / "lakefile.toml").read_text())
    assert not config.get("require")
    assert json.loads((package / "lake-manifest.json").read_text())["packages"] == []


def test_export_moves_only_lake_root_and_refuses_overwrite(foundations, tmp_path):
    target = tmp_path / "test.zip"
    other = tmp_path / "other.zip"
    name = "TopologyByExample/Forcing/Logic.lean"
    source = ROOT / "lean" / name
    foundations.export(ROOT, [source], target)
    with zipfile.ZipFile(target) as archive:
        config = tomllib.loads(archive.read("lakefile.toml").decode())
        assert config["lean_lib"][0]["srcDir"] == "."
        assert archive.read(name) == source.read_bytes()
        assert archive.read("lean-toolchain") == (ROOT / "lean/lean-toolchain").read_bytes()
        assert archive.read("LICENSE") == (ROOT / "LICENSE").read_bytes()
    foundations.export(ROOT, [source], other)
    assert other.read_bytes() == target.read_bytes()
    with pytest.raises(FileExistsError):
        foundations.export(ROOT, [source], target)
