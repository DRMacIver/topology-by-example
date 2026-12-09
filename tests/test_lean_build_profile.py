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
