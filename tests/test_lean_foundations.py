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
        for guide in ("README.md", "MIGRATION.md"):
            assert archive.read(guide) == (ROOT / "lean/Foundations" / guide).read_bytes()
    foundations.export(ROOT, [source], other)
    assert other.read_bytes() == target.read_bytes()
    with pytest.raises(FileExistsError):
        foundations.export(ROOT, [source], target)


def test_public_modules_and_clients_are_checked_separately(foundations):
    root, logic = foundations.PUBLIC, foundations.LOGIC
    api, test = root + ".Functions", root + ".Tests.Smoke"
    config = {"roots": [root, logic], "globs": [root, logic, test], "srcDir": ".."}
    graph = {logic: set(), root: {api}, test: {api}, api: {logic}}
    # An unused adapter in the legacy tree may import Mathlib.
    graph[logic + ".Adapter"] = {"Mathlib"}
    assert foundations.checked_modules(config, graph) == {logic, root, test, api}
    with pytest.raises(ValueError, match="unreachable public module"):
        foundations.checked_modules(config, graph | {root: set()})
    with pytest.raises(ValueError, match="library imports a client"):
        foundations.checked_modules(config, graph | {api: {test}})
    with pytest.raises(ValueError, match="unbuilt foundation client"):
        foundations.checked_modules(config, graph | {root + ".Examples.X": set()})
    with pytest.raises(ValueError, match="outside the membership library"):
        foundations.checked_modules(config, graph | {test: {logic + ".Adapter"}})


def test_duplicate_modules_detected_before_parsing(foundations, tmp_path):
    for module in (foundations.PUBLIC, foundations.LOGIC):
        directory = tmp_path.joinpath(*module.split("."))
        directory.mkdir(parents=True)
        directory.with_suffix(".lean").touch()
    public = tmp_path.joinpath(*foundations.PUBLIC.split("."))
    (public / "Tests").mkdir()
    (public / "Tests.A.lean").touch()
    (public / "Tests" / "A.lean").touch()
    with pytest.raises(ValueError, match="duplicate module"):
        foundations.library_sources(tmp_path)
