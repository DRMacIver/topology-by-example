"""Donor selection and argument handling of tools/lean_cache.py (no Lake, no git)."""

import argparse
import importlib.util
import json
from pathlib import Path
import sys

spec = importlib.util.spec_from_file_location(
    "lean_cache", Path(__file__).parents[1] / "tools/lean_cache.py")
lean_cache = importlib.util.module_from_spec(spec)
sys.modules["lean_cache"] = lean_cache  # dataclasses look their module up
spec.loader.exec_module(lean_cache)


def make_lean(root: Path, toolchain: str = "v1", built: bool = True) -> Path:
    lean = root / "lean"
    (lean / ".lake/packages").mkdir(parents=True)
    if built:
        (lean / ".lake/build").mkdir()
    (lean / "lean-toolchain").write_text(toolchain)
    (lean / "lake-manifest.json").write_text("{}")
    (lean / "lakefile.toml").write_text(
        '[[lean_lib]]\nname = "Main"\n[[lean_lib]]\nname = "Imported"\nsrcDir = "Other"\n')
    return lean


def test_worktree_list_skips_bare_entries_and_keeps_heads():
    porcelain = ("worktree /repo\nHEAD abc\nbranch refs/heads/main\n\n"
                 "worktree /repo/.bare\nbare\n\n"
                 "worktree /wt\nHEAD def\ndetached\nprunable gitdir file points nowhere\n")
    assert lean_cache.worktrees(porcelain) == [
        lean_cache.Checkout(Path("/repo"), "abc"), lean_cache.Checkout(Path("/wt"), "def")]


def test_donors_need_a_build_and_identical_toolchain_and_manifest(tmp_path):
    ours = make_lean(tmp_path / "ours", built=False)
    assert lean_cache.compatible(ours, make_lean(tmp_path / "same"))
    assert not lean_cache.compatible(ours, make_lean(tmp_path / "unbuilt", built=False))
    assert not lean_cache.compatible(ours, make_lean(tmp_path / "other", toolchain="v2"))
    assert not lean_cache.compatible(ours, tmp_path / "missing/lean")


def test_seed_requires_matching_snapshot_and_clones_both_caches(tmp_path, monkeypatch):
    ours = make_lean(tmp_path / "ours", built=False)
    donor = make_lean(tmp_path / "donor")
    for lean, stamp in [(ours, "ours"), (donor, "stale")]:
        (lean / "vendor/mathlib").mkdir(parents=True)
        (lean / "vendor/mathlib/snapshot.json").write_text(stamp)
    (ours / ".lake/packages").rmdir()
    (ours / ".lake").rmdir()
    artifact = "vendor/mathlib/.lake/build/Mathlib.olean"
    assert not lean_cache.compatible(ours, donor)
    (donor / "vendor/mathlib/snapshot.json").write_text("ours")
    assert not lean_cache.compatible(ours, donor)
    (donor / artifact).parent.mkdir(parents=True)
    (donor / artifact).write_text("prebuilt")
    assert lean_cache.compatible(ours, donor)
    monkeypatch.setattr(lean_cache, "LEAN", ours)
    args = argparse.Namespace(source=donor, copy_mode="plain", dry_run=True)
    assert lean_cache.seed(args) == 0
    assert not (ours / artifact).exists()
    args.dry_run = False
    assert lean_cache.seed(args) == 0
    assert (ours / artifact).read_text() == "prebuilt"
    assert (ours / ".lake/build").is_dir()
    assert not (ours / artifact).samefile(donor / artifact)


def test_cold_sources_follow_library_source_directories(tmp_path):
    donor = make_lean(tmp_path / "donor")
    sources = ["lean/Main/A.lean", "lean/Other/Imported/B.lean", "lean/Main/Never.lean"]
    traces = lean_cache.trace_paths(donor, sources)
    assert traces["lean/Other/Imported/B.lean"] == Path("lib/lean/Imported/B.trace")
    for trace in ("lib/lean/Main/A.trace", "lib/lean/Imported/B.trace"):
        path = donor / ".lake/build" / trace
        path.parent.mkdir(parents=True, exist_ok=True)
        path.touch()
    assert lean_cache.cold_in(donor, traces) == {"lean/Main/Never.lean"}


def test_closest_donor_first_and_ties_broken_by_path():
    ranked = lean_cache.rank([(5, Path("/b")), (2, Path("/z")), (2, Path("/a"))])
    assert ranked == [(2, Path("/a")), (2, Path("/z")), (5, Path("/b"))]


def test_only_main_build_inputs_count_as_differences():
    assert lean_cache.relevant("lean/TopologyByExample/Core.lean")
    assert not lean_cache.relevant("lean/Textbooks/Engelking.lean")
    assert not lean_cache.relevant("lean/README.md")
    assert not lean_cache.relevant("lean/vendor/mathlib/Mathlib/Test.lean")
    assert not lean_cache.relevant("content/spaces/x.md")


def test_the_wrapper_owns_the_failure_level_and_config_file():
    assert lean_cache.check_arguments(["TopologyByExample.Core", "-v"]) is None
    for argument in ("--fail-level=error", "--wfail", "-f", "--file=x.toml"):
        assert lean_cache.check_arguments([argument]) is not None


def test_publish_config_enables_the_cache_for_the_root_package_only(tmp_path):
    lean = make_lean(tmp_path / "ours")
    config = lean_cache.publish_config(lean)
    assert config.startswith(lean_cache.PUBLISH_OPTIONS)
    assert config.endswith((lean / "lakefile.toml").read_text())


def test_prune_keeps_linked_artifacts_and_drops_mappings_missing_one(tmp_path, monkeypatch):
    cache = tmp_path / "cache"
    (cache / "artifacts").mkdir(parents=True)
    (cache / "outputs/Pkg").mkdir(parents=True)
    for name in ("aa.olean", "bb.olean"):
        (cache / "artifacts" / name).write_text(name)
    (tmp_path / "build.olean").hardlink_to(cache / "artifacts/aa.olean")
    for key, names in (("kept", ["aa.olean"]), ("stale", ["aa.olean", "bb.olean"])):
        (cache / "outputs/Pkg" / f"{key}.json").write_text(
            json.dumps({"data": {"o": names, "m": True}}))
    monkeypatch.setenv("LAKE_CACHE_DIR", str(cache))
    lean_cache.prune(None)
    assert sorted(path.name for path in (cache / "artifacts").iterdir()) == ["aa.olean"]
    assert sorted(path.name for path in (cache / "outputs/Pkg").iterdir()) == ["kept.json"]


def test_cache_directory_precedence(monkeypatch, tmp_path):
    for name in ("LAKE_CACHE_DIR", "TBE_LAKE_CACHE_DIR", "XDG_CACHE_HOME"):
        monkeypatch.delenv(name, raising=False)
    monkeypatch.setenv("HOME", str(tmp_path))
    assert lean_cache.cache_dir() == tmp_path / ".cache/topology-by-example/lake"
    monkeypatch.setenv("XDG_CACHE_HOME", "/xdg")
    assert lean_cache.cache_dir() == Path("/xdg/topology-by-example/lake")
    monkeypatch.setenv("TBE_LAKE_CACHE_DIR", "/tbe")
    assert lean_cache.cache_dir() == Path("/tbe")
    monkeypatch.setenv("LAKE_CACHE_DIR", "/lake")
    assert lean_cache.cache_dir() == Path("/lake")


def test_seed_falls_back_to_release_when_no_local_donor_exists(tmp_path, monkeypatch):
    ours = make_lean(tmp_path / "ours", built=False)
    (ours / ".lake").rmdir() if not list((ours / ".lake").iterdir()) else None
    import shutil
    shutil.rmtree(ours / ".lake")
    monkeypatch.setattr(lean_cache, "LEAN", ours)
    monkeypatch.setattr(lean_cache, "candidates", lambda _lean: [])

    called: list[dict] = []

    def fake_seed_from_release(lean_dir, **kwargs):
        called.append({"lean_dir": lean_dir, **kwargs})
        return 0

    monkeypatch.setattr(lean_cache.lean_release, "seed_from_release", fake_seed_from_release)

    assert lean_cache.seed(argparse.Namespace(no_release=True)) == 1
    assert called == []

    assert lean_cache.seed(argparse.Namespace(for_targets=["TopologyByExample.Wip.Foo"], dry_run=True)) == 0
    assert called == [{
        "lean_dir": ours,
        "repo": None,
        "release_tag": None,
        "subsystems": None,
        "for_targets": ["TopologyByExample.Wip.Foo"],
        "dry_run": True,
        "force": False,
    }]

    # Conflicting flags fail cleanly before touching disk or network.
    assert lean_cache.seed(argparse.Namespace(source=tmp_path, from_release="__auto__")) == 2
    assert lean_cache.seed(argparse.Namespace(subsystems=["core"], for_targets=["A"])) == 2


def test_env_with_elan_prepends_elan_bin_when_lake_missing(tmp_path, monkeypatch):
    elan_home = tmp_path / "elan"
    (elan_home / "bin").mkdir(parents=True)
    lake = elan_home / "bin/lake"
    lake.write_text("#!/bin/sh\n", encoding="utf-8")
    lake.chmod(0o755)
    monkeypatch.setattr(lean_cache.lean_release, "_elan_home", lambda: elan_home)
    env = lean_cache._env_with_elan({"PATH": "/usr/bin"})
    assert env["PATH"].startswith(str(elan_home / "bin") + ":")
