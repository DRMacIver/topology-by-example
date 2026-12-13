"""Cold measurements preserve existing artifacts and report overlapping durations honestly."""

import importlib.util
from pathlib import Path

import pytest

spec = importlib.util.spec_from_file_location("lean_build_profile",
    Path(__file__).parents[1] / "tools/lean_build_profile.py")
profile = importlib.util.module_from_spec(spec)
spec.loader.exec_module(profile)


def test_only_compiled_project_modules_are_timed():
    log = """✔ Built TopologyByExample.A (2.3s)
✔ Built TopologyByExample.B (241ms)
✔ Replayed TopologyByExample.C (9s)
✔ Built Mathlib.Topology.Basic (100s)
"""
    assert profile.module_times(log) == {"TopologyByExample.A": 2.3, "TopologyByExample.B": .241}


def test_full_table_reuses_clauses_without_importing_every_projected_witness():
    cold, _ = profile.table_inputs(profile.ROOT / "lean")
    prefix = "TopologyByExample.Slices.FiniteT0."
    assert prefix + "UpperBoundClauses" in cold
    assert prefix + "Witnesses" not in cold
    assert 0 < sum(m.startswith(prefix + "Witnesses.Batch") for m in cold) <= 3


def test_table_build_is_cold_only_for_the_table(tmp_path):
    lean = tmp_path / "lean"
    table = "TopologyByExample.Wip.FiniteT0Compact"
    catalogue = "TopologyByExample.Wip.FiniteT0Catalogue"
    helper = "TopologyByExample.Wip.Helper"
    slice_module = "TopologyByExample.Slices.FiniteT0.Code"
    base = "TopologyByExample.Base"
    sources = {
        table: f"module\npublic import {catalogue}\n",
        catalogue: f"module\npublic import {helper}\nimport Mathlib\n",
        helper: f"module\nimport {slice_module}\n",
        slice_module: f"module\nimport {base}\n",
        base: "module\n",
        "TopologyByExample.Wip.Unrelated": "",
    }
    for name, text in sources.items():
        path = lean / Path(*name.split(".")).with_suffix(".lean")
        path.parent.mkdir(exist_ok=True, parents=True)
        path.write_text(text)
        for folder, ext in [("lib/lean", ".olean"), ("ir", ".c")]:
            artifact = lean / ".lake/build" / folder / path.relative_to(lean).with_suffix(ext)
            artifact.parent.mkdir(exist_ok=True, parents=True)
            artifact.write_text(name)
    (lean / ".lake/packages").mkdir()
    for file in ["lean-toolchain", "lakefile.toml", "lake-manifest.json", "TopologyByExample.lean"]:
        (lean / file).touch()
    cold, warm = profile.table_inputs(lean)
    assert cold == {table, catalogue, helper, slice_module} and warm == {base}
    assert profile.table_changed(lean, ["tools/gen_finite_t0_catalogue.py"])
    assert profile.table_changed(lean, ["lean/TopologyByExample/Wip/Helper.lean"])
    assert not profile.table_changed(lean, ["lean/TopologyByExample/Wip/Unrelated.lean"])
    target = tmp_path / "scratch"
    target.mkdir()
    profile.stage_table(lean, target, cold, warm)
    assert (target / ".lake/packages").samefile(lean / ".lake/packages")
    assert {p.stem for p in (target / "TopologyByExample").rglob("*.lean")} == {
        "FiniteT0Compact", "FiniteT0Catalogue", "Helper", "Code", "Base"}
    assert sorted(p.name for p in (target / ".lake/build").rglob("*") if p.is_file()) == [
        "Base.c", "Base.olean"]
    assert len(list((lean / ".lake/build").rglob("*.olean"))) == len(sources)


def test_cold_build_moves_only_own_output(tmp_path):
    build = tmp_path / ".lake/build"
    build.mkdir(parents=True)
    (build / "proof.olean").write_bytes(b"verified")
    deps = tmp_path / ".lake/packages"
    deps.mkdir()
    (deps / "mathlib").write_bytes(b"prebuilt")
    backup = profile.prepare_cold_build(tmp_path)
    assert not build.exists()
    assert (backup / "proof.olean").read_bytes() == b"verified"
    assert (deps / "mathlib").read_bytes() == b"prebuilt"
    assert profile.prepare_cold_build(tmp_path) is None


def test_shared_build_is_never_moved(tmp_path):
    shared = tmp_path / "shared"
    shared.mkdir()
    (tmp_path / ".lake").mkdir()
    (tmp_path / ".lake/build").symlink_to(shared, target_is_directory=True)
    with pytest.raises(ValueError, match="shared"):
        profile.prepare_cold_build(tmp_path)


def test_local_cpu_count_and_explicit_limits(monkeypatch):
    monkeypatch.setattr(profile.os, "cpu_count", lambda: 12)
    assert profile.thread_count("auto") == 12
    assert profile.thread_count("4") == 4
    with pytest.raises(ValueError, match="positive"):
        profile.thread_count("0")


def test_cpu_model_records_linux_hardware_and_tolerates_missing_metadata(tmp_path, monkeypatch):
    monkeypatch.setattr(profile.platform, "system", lambda: "Linux")
    cpuinfo = tmp_path / "cpuinfo"
    cpuinfo.write_text("processor : 0\nmodel name : Example processor\n\nprocessor : 1\n")
    assert profile.cpu_model(cpuinfo=cpuinfo) == "Example processor"
    cpuinfo.unlink()
    assert profile.cpu_model(cpuinfo=cpuinfo) is None


def test_critical_path_uses_slowest_chain_and_skips_cached_imports(tmp_path):
    package = tmp_path / "TopologyByExample" / "Wip"
    package.mkdir(parents=True)
    modules = {
        "FiniteT0Compact": (1, ["A", "B"]),
        "A": (5, ["Shared"]),
        "B": (3, ["C", "Shared"]),
        "C": (4, ["Shared"]),
        "Shared": (2, ["Warm"]),
    }
    times = {}
    for name, (seconds, deps) in modules.items():
        times[f"TopologyByExample.Wip.{name}"] = seconds
        (package / f"{name}.lean").write_text(
            "".join(f"public import TopologyByExample.Wip.{dep}\n" for dep in deps))
    elapsed, path = profile.critical_path(tmp_path, times)
    assert elapsed == 10
    assert [name.split(".")[-1] for name in path] == ["Shared", "C", "B", "FiniteT0Compact"]
