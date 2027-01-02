"""Tests for tools/lean_release.py and .github/workflows/lean-release.yml (no network, no Lake)."""

from __future__ import annotations

import argparse
from datetime import datetime, timedelta, timezone
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
from types import SimpleNamespace

import pytest

REPO_ROOT = Path(__file__).resolve().parents[1]

spec = importlib.util.spec_from_file_location("lean_release", REPO_ROOT / "tools/lean_release.py")
lean_release = importlib.util.module_from_spec(spec)
sys.modules["lean_release"] = lean_release
assert spec.loader is not None
spec.loader.exec_module(lean_release)


def _make_lean_project(root: Path, *, with_mathlib: bool = True) -> Path:
    lean = root / "lean"
    lean.mkdir(parents=True)
    (lean / "lean-toolchain").write_text("leanprover/lean4:v4.37.0-rc1\n", encoding="utf-8")
    (lean / "lake-manifest.json").write_text('{"packages":[]}\n', encoding="utf-8")
    (lean / "lakefile.toml").write_text(
        'name = "TopologyByExample"\n'
        '[[lean_lib]]\nname = "TopologyByExample"\n'
        '[[lean_lib]]\nname = "OAI"\n'
        '[[lean_lib]]\nname = "DifferentialGeometry"\nsrcDir = "Moise"\n',
        encoding="utf-8",
    )
    if with_mathlib:
        (lean / "vendor/mathlib").mkdir(parents=True)
        (lean / "vendor/mathlib/snapshot.json").write_text('{"commit":"abc"}\n', encoding="utf-8")
    return lean


def test_hashes_work_with_and_without_vendored_mathlib(tmp_path: Path):
    with_m = _make_lean_project(tmp_path / "with_m", with_mathlib=True)
    without_m = _make_lean_project(tmp_path / "without_m", with_mathlib=False)

    d1, b1 = lean_release.compute_hashes(with_m)
    d2, b2 = lean_release.compute_hashes(without_m)
    assert len(d1) == 64 and len(b1) == 64
    assert d1 != d2 and b1 != b2

    (without_m / "lakefile.toml").write_text(
        (without_m / "lakefile.toml").read_text() + "# extra\n", encoding="utf-8"
    )
    d3, b3 = lean_release.compute_hashes(without_m)
    assert d3 == d2
    assert b3 != b2


def test_subsystem_classification_and_real_external_roots(tmp_path: Path):
    lean = _make_lean_project(tmp_path / "proj", with_mathlib=False)
    (lean / "Moise/DifferentialGeometry").mkdir(parents=True)
    (lean / "Moise/ExtraLib.lean").write_text("", encoding="utf-8")
    roots = lean_release.discover_external_roots(lean)
    assert {"OAI", "DifferentialGeometry", "ExtraLib"} <= roots

    assert lean_release.classify_build_path("lib/lean/TopologyByExample/Forcing/Foo.olean", roots) == "forcing"
    assert lean_release.classify_build_path("ir/TopologyByExample/Forcing.c", roots) == "forcing"
    assert lean_release.classify_build_path("lib/lean/TopologyByExample/ForcingHelper.olean", roots) == "core"
    assert lean_release.classify_build_path("lib/lean/TopologyByExample/OpenProblems.olean", roots) == "open-problems"
    assert lean_release.classify_build_path("lib/lean/TopologyByExample/OpenProblems/Resolved/A.trace", roots) == "open-problems"
    assert lean_release.classify_build_path("lib/lean/TopologyByExample/Spaces/X.olean", roots) == "core"
    assert lean_release.classify_build_path("lib/lean/TopologyByExample.olean", roots) == "core"
    assert lean_release.classify_build_path("bin/lintGuard", roots) == "core"
    assert lean_release.classify_build_path("lib/lean/DifferentialGeometry/Triangulate.olean", roots) == "external-libs"
    assert lean_release.classify_build_path("ir/DifferentialGeometry/Triangulate.c", roots) == "external-libs"
    assert lean_release.classify_build_path("lib/lean/OAI.olean", roots) == "external-libs"
    assert lean_release.classify_build_path("ir/OAI.c", roots) == "external-libs"
    assert lean_release.classify_build_path("lib/lean/TopologyByExample/Spaces/X.setup.json", roots) is None
    assert lean_release.classify_build_path("_ci_speeds/w0-00.json", roots) is None

    real_roots = lean_release.discover_external_roots(REPO_ROOT / "lean")
    assert {"DifferentialGeometry", "MLC", "TauCetiPlane", "VaughtConjecture", "HSFormal", "OAI"} <= real_roots


def test_select_subsystems_for_targets_is_lazy_and_minimal(tmp_path: Path):
    lean = _make_lean_project(tmp_path / "proj", with_mathlib=False)
    files = {
        "TopologyByExample/Spaces/Base.lean": "module\nimport Mathlib.Topology.Basic\n",
        "TopologyByExample/Forcing/Model.lean": "module\npublic import TopologyByExample.Spaces.Base\n",
        "TopologyByExample/OpenProblems/Q1.lean": "module\npublic import TopologyByExample.Spaces.Base\n",
        "Moise/DifferentialGeometry/Poly.lean": "module\n",
        "TopologyByExample/Wip/SpaceWork.lean": (
            "module\n"
            "/- import TopologyByExample.Forcing.Model -/\n"
            "-- import TopologyByExample.OpenProblems.Q1\n"
            "public import TopologyByExample.Spaces.Base\n"
        ),
        "TopologyByExample/Wip/ForcingWork.lean": (
            "module\nimport all TopologyByExample.Forcing.Model\n"
        ),
        "TopologyByExample/Wip/FullWork.lean": (
            "module\n"
            "import TopologyByExample.OpenProblems.Q1\n"
            "import DifferentialGeometry.Poly\n"
        ),
    }
    for rel, body in files.items():
        p = lean / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(body, encoding="utf-8")

    subs1, counts1 = lean_release.select_subsystems_for_targets(
        lean, ["TopologyByExample.Wip.SpaceWork"]
    )
    assert subs1 == ["core"]
    assert counts1 == {"core": 2}

    subs2, _ = lean_release.select_subsystems_for_targets(
        lean, [str(lean / "TopologyByExample/Wip/ForcingWork.lean")]
    )
    assert subs2 == ["core", "forcing"]

    subs3, _ = lean_release.select_subsystems_for_targets(
        lean, ["TopologyByExample.Wip.FullWork"]
    )
    assert subs3 == ["core", "open-problems", "external-libs"]


def test_pack_chunked_and_seed_from_release_end_to_end(tmp_path: Path, monkeypatch):
    src_root = tmp_path / "src"
    src_lean = _make_lean_project(src_root, with_mathlib=True)
    elan_src = tmp_path / "elan_src"
    tc = "leanprover--lean4---v4.37.0-rc1"
    (elan_src / "bin").mkdir(parents=True)
    (elan_src / "bin/lake").write_text("#!/bin/sh\necho lake\n", encoding="utf-8")
    (elan_src / "bin/lake").chmod(0o755)
    (elan_src / "toolchains" / tc / "bin").mkdir(parents=True)
    (elan_src / "toolchains" / tc / "bin/lean").write_text("lean-bin", encoding="utf-8")
    (elan_src / "settings.toml").write_text(
        'version = "12"\n\n[overrides]\n"/home/runner/work/repo/lean" = "v4"\n',
        encoding="utf-8",
    )
    (src_lean / ".lake/packages/batteries").mkdir(parents=True)
    (src_lean / ".lake/packages/batteries/Pkg.lean").write_text("pkg", encoding="utf-8")
    (src_lean / "vendor/mathlib/.lake/build").mkdir(parents=True)
    (src_lean / "vendor/mathlib/.lake/build/Mathlib.olean").write_bytes(b"mathlib-data" * 500)
    (src_lean / "vendor/mathlib/.lake/build/bin").mkdir(parents=True)
    (src_lean / "vendor/mathlib/.lake/build/bin/cache").write_text("skip-me", encoding="utf-8")

    # Populate build outputs across all four subsystems, including a deleted module to prune later
    # and a setup.json / _ci_speeds file to exclude during pack.
    build_files = {
        "bin/lintGuard": b"guard-exe",
        "lib/lean/TopologyByExample/Spaces/Kept.olean": b"space-kept-" * 400,
        "lib/lean/TopologyByExample/Spaces/Kept.trace": b"trace-kept",
        "lib/lean/TopologyByExample/Spaces/Deleted.trace": b"trace-deleted",
        "lib/lean/TopologyByExample/Spaces/Deleted.olean": b"deleted-olean",
        "lib/lean/TopologyByExample/Spaces/Kept.setup.json": b"{}",
        "lib/lean/TopologyByExample/Forcing/Model.olean": b"forcing-model-" * 400,
        "lib/lean/TopologyByExample/OpenProblems/Q1.olean": b"open-problem",
        "lib/lean/OAI.olean": b"oai-ext",
        "_ci_speeds/w0-00.json": b"{}",
    }
    for rel, content in build_files.items():
        p = src_lean / ".lake/build" / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_bytes(content)

    deps_hash, _ = lean_release.compute_hashes(src_lean)
    deps_tag = f"{lean_release.DEPS_TAG_PREFIX}{deps_hash[:16]}"
    build_tag = f"{lean_release.BUILD_TAG_PREFIX}20270102-010203-abcdef123"

    deps_dir = tmp_path / "release_assets" / deps_tag
    build_dir = tmp_path / "release_assets" / build_tag
    # Small chunk_bytes triggers multi-part .part-00 / .part-01 splitting.
    deps_manifest = lean_release.pack_deps(src_lean, elan_src, deps_dir, chunk_bytes=200)
    build_manifest = lean_release.pack_build(
        src_lean,
        build_dir,
        commit="a" * 40,
        deps_tag=deps_tag,
        cache_key="lean-build-v1-k",
        chunk_bytes=200,
    )
    assert len(deps_manifest["components"]["mathlib"]["parts"]) >= 1
    assert any(p["name"].endswith(".part-00") for p in build_manifest["subsystems"]["core"]["parts"])
    assert set(build_manifest["subsystems"]) == {"core", "forcing", "open-problems", "external-libs"}

    # Destination checkout only keeps Spaces/Kept.lean (Deleted.lean was removed in branch).
    dst_root = tmp_path / "dst"
    dst_lean = _make_lean_project(dst_root, with_mathlib=True)
    kept_src = dst_lean / "TopologyByExample/Spaces/Kept.lean"
    kept_src.parent.mkdir(parents=True, exist_ok=True)
    kept_src.write_text("module\n", encoding="utf-8")
    elan_dst = tmp_path / "elan_dst"

    monkeypatch.setattr(lean_release.platform, "system", lambda: "Linux")
    monkeypatch.setattr(lean_release.platform, "machine", lambda: "x86_64")
    monkeypatch.setattr(lean_release, "_elan_home", lambda: elan_dst)

    def fake_list_releases(repo: str, *, per_page: int = 50):
        return [
            {
                "tag_name": build_tag,
                "published_at": "2027-01-02T01:02:03Z",
                "assets": [{"name": p.name} for p in build_dir.iterdir()],
            },
            {
                "tag_name": deps_tag,
                "published_at": "2027-01-02T00:00:00Z",
                "assets": [{"name": p.name} for p in deps_dir.iterdir()],
            },
        ]

    def fake_download_asset(repo, tag, asset_name, dest_path, *, expected_size=None, expected_sha256=None, retries=3):
        src_asset = tmp_path / "release_assets" / tag / asset_name
        shutil.copy2(src_asset, dest_path)
        lean_release._verify_file(dest_path, expected_size=expected_size, expected_sha256=expected_sha256)
        return dest_path

    monkeypatch.setattr(lean_release, "list_releases", fake_list_releases)
    monkeypatch.setattr(lean_release, "download_asset", fake_download_asset)

    # First seed only `core`
    rc = lean_release.seed_from_release(dst_lean, repo="o/r", subsystems=["core"])
    assert rc == 0
    assert (elan_dst / "toolchains" / tc / "bin/lean").read_text() == "lean-bin"
    assert "[overrides]" not in (elan_dst / "settings.toml").read_text()
    assert (dst_lean / ".lake/packages/batteries/Pkg.lean").is_file()
    assert (dst_lean / "vendor/mathlib/.lake/build/Mathlib.olean").is_file()
    assert not (dst_lean / "vendor/mathlib/.lake/build/bin/cache").exists()
    assert (dst_lean / ".lake/build/lib/lean/TopologyByExample/Spaces/Kept.olean").is_file()
    assert not (dst_lean / ".lake/build/lib/lean/TopologyByExample/Spaces/Deleted.olean").exists()
    assert not (dst_lean / ".lake/build/lib/lean/TopologyByExample/Spaces/Kept.setup.json").exists()
    assert not (dst_lean / ".lake/build/_ci_speeds/w0-00.json").exists()
    assert not (dst_lean / ".lake/build/lib/lean/TopologyByExample/Forcing/Model.olean").exists()

    # Now add `forcing` additively via --for
    wip_src = dst_lean / "TopologyByExample/Wip/UseForcing.lean"
    wip_src.parent.mkdir(parents=True, exist_ok=True)
    wip_src.write_text("module\nimport TopologyByExample.Forcing.Model\n", encoding="utf-8")
    forcing_src = dst_lean / "TopologyByExample/Forcing/Model.lean"
    forcing_src.parent.mkdir(parents=True, exist_ok=True)
    forcing_src.write_text("module\n", encoding="utf-8")

    # Mark core file so we verify it is not overwritten during additive seed
    marker = dst_lean / ".lake/build/lib/lean/TopologyByExample/Spaces/Kept.trace"
    marker.write_bytes(b"local-modified")

    rc2 = lean_release.seed_from_release(
        dst_lean, repo="o/r", for_targets=["TopologyByExample.Wip.UseForcing"]
    )
    assert rc2 == 0
    assert (dst_lean / ".lake/build/lib/lean/TopologyByExample/Forcing/Model.olean").is_file()
    assert marker.read_bytes() == b"local-modified"
    assert not (dst_lean / ".lake/build/lib/lean/TopologyByExample/OpenProblems/Q1.olean").exists()

    # A build that no release produced is the user's own: refuse to unpack over it.
    (dst_lean / ".lake" / lean_release.SEED_RECEIPT_NAME).unlink()
    with pytest.raises(RuntimeError, match="not seeded from a release"):
        lean_release.seed_from_release(dst_lean, repo="o/r", subsystems=["core"])
    assert marker.read_bytes() == b"local-modified"

    # An existing elan keeps its settings and toolchains and gains only the missing one. Packages
    # cut short by a failed extraction are never left behind looking complete.
    shutil.rmtree(elan_dst / "toolchains" / tc)
    (elan_dst / "toolchains/other").mkdir()
    settings = 'default_toolchain = "other"\n[overrides]\n"/home/me/x" = "other"\n'
    (elan_dst / "settings.toml").write_text(settings, encoding="utf-8")
    shutil.rmtree(dst_lean / ".lake")
    shutil.rmtree(dst_lean / "vendor/mathlib/.lake")
    unpack = lean_release.unpack_part_files

    def interrupted(parts, dest):
        unpack(parts, dest)
        if "mathlib" in parts[0].name:
            raise RuntimeError("interrupted")

    monkeypatch.setattr(lean_release, "unpack_part_files", interrupted)
    with pytest.raises(RuntimeError, match="interrupted"):
        lean_release.seed_from_release(dst_lean, repo="o/r", subsystems=["core"])
    assert (elan_dst / "settings.toml").read_text(encoding="utf-8") == settings
    assert (elan_dst / "toolchains/other").is_dir()
    assert (elan_dst / "toolchains" / tc / "bin/lean").is_file()
    assert not (dst_lean / "vendor/mathlib/.lake/build").exists()
    monkeypatch.setattr(lean_release, "unpack_part_files", unpack)
    assert lean_release.seed_from_release(dst_lean, repo="o/r", subsystems=["core"]) == 0
    assert (dst_lean / "vendor/mathlib/.lake/build/Mathlib.olean").is_file()

    # Too little space stops the seed before it downloads anything.
    shutil.rmtree(dst_lean / ".lake")
    monkeypatch.setattr(lean_release.shutil, "disk_usage", lambda path: SimpleNamespace(free=10))
    with pytest.raises(RuntimeError, match="not enough disk space"):
        lean_release.seed_from_release(dst_lean, repo="o/r", subsystems=["core"])


def test_seed_from_release_rejects_non_linux_x64(tmp_path: Path, monkeypatch):
    lean = _make_lean_project(tmp_path / "proj", with_mathlib=False)
    monkeypatch.setattr(lean_release.platform, "system", lambda: "Darwin")
    monkeypatch.setattr(lean_release.platform, "machine", lambda: "arm64")
    assert lean_release.seed_from_release(lean, repo="o/r") == 1


def test_parse_subsystems_and_verification_errors(tmp_path: Path, monkeypatch):
    assert lean_release.parse_subsystems_arg(None) == list(lean_release.SUBSYSTEMS)
    assert lean_release.parse_subsystems_arg(["all"]) == list(lean_release.SUBSYSTEMS)
    assert lean_release.parse_subsystems_arg(["forcing"]) == ["core", "forcing"]
    assert lean_release.parse_subsystems_arg(["open-problems,forcing"]) == [
        "core",
        "forcing",
        "open-problems",
    ]
    with pytest.raises(ValueError):
        lean_release.parse_subsystems_arg(["bogus"])

    bad = tmp_path / "asset.bin"
    bad.write_bytes(b"corrupt")
    with pytest.raises(RuntimeError, match="SHA-256 mismatch"):
        lean_release._verify_file(bad, expected_size=7, expected_sha256="0" * 64)

    monkeypatch.setattr(
        lean_release,
        "fetch_manifest",
        lambda repo, tag, name="manifest.json": {"build_prefix": "other-" + ("0" * 58)},
    )
    with pytest.raises(RuntimeError, match="build_prefix"):
        lean_release.resolve_build_release("o/r", "1" * 64, tag="some-tag")
    tag, _ = lean_release.resolve_build_release("o/r", "1" * 64, tag="some-tag", allow_mismatch=True)
    assert tag == "some-tag"


def test_extract_sha_from_cache_key():
    prefix = "lean-build-v1-Linux-X64-" + ("a" * 64) + "-"
    sha = "0123456789abcdef" * 2 + "01234567"
    assert lean_release.extract_sha_from_cache_key(f"{prefix}{sha}-1") == sha
    assert lean_release.extract_sha_from_cache_key(f"{prefix}{sha}-2-clean") == sha
    assert lean_release.extract_sha_from_cache_key("invalid") is None


def test_decide_publish_throttle_prefix_bypass_and_green_gate(tmp_path: Path, monkeypatch):
    lean = _make_lean_project(tmp_path / "proj", with_mathlib=False)
    deps_hash, build_prefix = lean_release.compute_hashes(lean)
    deps_tag = f"{lean_release.DEPS_TAG_PREFIX}{deps_hash[:16]}"
    now = datetime.now(timezone.utc)

    monkeypatch.setattr(lean_release, "_read_input_bytes", lambda ld, rel, git_rev=None: (ld / rel).read_bytes() if (ld / rel).is_file() else None)
    monkeypatch.setattr(lean_release, "check_run_lean_job_green", lambda repo, rid: (True, "completed:success"))

    # 1. Recent release (<23h) with same prefix -> skip build, deps exists -> skip deps
    monkeypatch.setattr(
        lean_release,
        "list_releases",
        lambda repo: [
            {"tag_name": deps_tag, "published_at": now.isoformat(), "assets": []},
            {
                "tag_name": f"{lean_release.BUILD_TAG_PREFIX}20270102-000000-111111111",
                "published_at": (now - timedelta(hours=4)).isoformat(),
                "assets": [{"name": "manifest.json"}],
            },
        ],
    )
    monkeypatch.setattr(
        lean_release,
        "fetch_manifest",
        lambda repo, tag, name="manifest.json": {"commit": "1" * 40, "build_prefix": build_prefix},
    )
    d1 = lean_release.decide_publish(lean, repo="o/r", target_sha="2" * 40, run_id=123)
    assert d1["publish_deps"] is False
    assert d1["publish_build"] is False

    # 2. Same 4h age, but build_prefix changed -> publish build immediately!
    monkeypatch.setattr(
        lean_release,
        "fetch_manifest",
        lambda repo, tag, name="manifest.json": {"commit": "1" * 40, "build_prefix": "old-prefix"},
    )
    d2 = lean_release.decide_publish(lean, repo="o/r", target_sha="2" * 40, run_id=123)
    assert d2["publish_build"] is True

    # 3. Same prefix, but >= 23h old -> publish build!
    monkeypatch.setattr(
        lean_release,
        "list_releases",
        lambda repo: [
            {"tag_name": deps_tag, "published_at": now.isoformat(), "assets": []},
            {
                "tag_name": f"{lean_release.BUILD_TAG_PREFIX}20270101-000000-111111111",
                "published_at": (now - timedelta(hours=24)).isoformat(),
                "assets": [{"name": "manifest.json"}],
            },
        ],
    )
    monkeypatch.setattr(
        lean_release,
        "fetch_manifest",
        lambda repo, tag, name="manifest.json": {"commit": "1" * 40, "build_prefix": build_prefix},
    )
    d3 = lean_release.decide_publish(lean, repo="o/r", target_sha="2" * 40, run_id=123)
    assert d3["publish_build"] is True

    # 4. Triggering Lean job was skipped/failed -> never publish
    monkeypatch.setattr(lean_release, "check_run_lean_job_green", lambda repo, rid: (False, "completed:skipped"))
    d4 = lean_release.decide_publish(lean, repo="o/r", target_sha="2" * 40, run_id=123)
    assert d4["publish_deps"] is False and d4["publish_build"] is False


def test_prune_old_releases_keeps_newest_n(monkeypatch):
    releases = [
        {"tag_name": f"{lean_release.BUILD_TAG_PREFIX}0{i}", "published_at": f"2027-01-0{i}T00:00:00Z"}
        for i in range(1, 6)
    ] + [
        {"tag_name": f"{lean_release.DEPS_TAG_PREFIX}0{i}", "published_at": f"2027-01-0{i}T00:00:00Z"}
        for i in range(1, 5)
    ]
    monkeypatch.setattr(lean_release, "list_releases", lambda repo: releases)
    deps_tag = f"{lean_release.DEPS_TAG_PREFIX}04"
    monkeypatch.setattr(lean_release, "fetch_manifest", lambda *args: {"deps_tag": deps_tag})
    deleted = lean_release.prune_old_releases("o/r", keep_builds=3, keep_deps=2, dry_run=True)
    assert deleted == [
        f"{lean_release.BUILD_TAG_PREFIX}02",
        f"{lean_release.BUILD_TAG_PREFIX}01",
        f"{lean_release.DEPS_TAG_PREFIX}02",
        f"{lean_release.DEPS_TAG_PREFIX}01",
    ]

    # A kept build may need the oldest dependencies, as after a toolchain is reverted.
    deps_tag = f"{lean_release.DEPS_TAG_PREFIX}01"
    assert deps_tag not in lean_release.prune_old_releases("o/r", dry_run=True)


def test_failed_release_cleanup_deletes_nothing_when_listing_fails(monkeypatch):
    def offline(*args, **kwargs):
        raise OSError("offline")

    monkeypatch.setattr(lean_release, "_list_all_releases", offline)
    monkeypatch.setattr(lean_release.subprocess, "run", lambda *a, **k: pytest.fail("deleted something"))
    assert not lean_release._cleanup_failed_release("o/r", "tag")


def test_latest_green_checks_sha_skips_pr_and_non_green_runs(monkeypatch):
    runs = [
        {
            "id": 10,
            "name": "Checks",
            "conclusion": "success",
            "event": "pull_request",
            "head_branch": "main",
            "head_sha": "a" * 40,
            "head_repository": {"full_name": "fork/repo"},
        },
        {
            "id": 11,
            "name": "Checks",
            "conclusion": "failure",
            "event": "push",
            "head_branch": "main",
            "head_sha": "b" * 40,
            "head_repository": {"full_name": "o/r"},
        },
        {
            "id": 12,
            "name": "Checks",
            "conclusion": "success",
            "event": "push",
            "head_branch": "main",
            "head_sha": "c" * 40,
            "head_repository": {"full_name": "o/r"},
        },
        {
            "id": 13,
            "name": "Checks",
            "conclusion": "success",
            "event": "push",
            "head_branch": "main",
            "head_sha": "d" * 40,
            "head_repository": {"full_name": "o/r"},
        },
    ]
    monkeypatch.setattr(lean_release, "_api_get_json", lambda repo, ep: {"workflow_runs": runs})
    monkeypatch.setattr(
        lean_release,
        "check_run_lean_job_green",
        lambda repo, rid: (rid == 13, "completed:success" if rid == 13 else "completed:skipped"),
    )
    assert lean_release.latest_green_checks_sha("o/r") == ("d" * 40, 13)


def test_create_release_with_retry_cleans_leftover_draft_and_retries(tmp_path: Path, monkeypatch):
    asset = tmp_path / "build-core.tar.xz"
    asset.write_bytes(b"payload")

    calls: list[list[str]] = []

    class _Res:
        def __init__(self, rc: int, stderr: str = ""):
            self.returncode = rc
            self.stdout = ""
            self.stderr = stderr

    def fake_run(cmd, **_kwargs):
        calls.append(cmd)
        if cmd[:3] == ["gh", "release", "create"]:
            create_count = sum(1 for c in calls if c[:3] == ["gh", "release", "create"])
            assert "--latest=false" in cmd
            return _Res(1, "502 bad gateway") if create_count == 1 else _Res(0)
        return _Res(0)

    monkeypatch.setattr(lean_release.subprocess, "run", fake_run)
    monkeypatch.setattr(
        lean_release,
        "_list_all_releases",
        lambda repo: [{"id": 999, "tag_name": "t1", "draft": True}],
    )
    monkeypatch.setattr(lean_release.time, "sleep", lambda _s: None)

    lean_release.create_release_with_retry(
        "o/r", "t1", [asset], target="a" * 40, title="Title", notes="Notes", attempts=3, retry_delay_s=0
    )
    assert sum(1 for c in calls if c[:3] == ["gh", "release", "create"]) == 2
    assert any(c[:4] == ["gh", "api", "-X", "DELETE"] and "releases/999" in c[4] for c in calls)


def test_lean_release_workflow_invariants():
    import yaml

    checks_wf = yaml.safe_load((REPO_ROOT / ".github/workflows/checks.yml").read_text(encoding="utf-8"))
    rel_wf = yaml.safe_load((REPO_ROOT / ".github/workflows/lean-release.yml").read_text(encoding="utf-8"))

    # Note: PyYAML parses bare `on:` as boolean True unless quoted.
    on_cfg = rel_wf.get("on") or rel_wf.get(True)
    assert on_cfg["workflow_run"]["workflows"] == [checks_wf["name"]]
    assert on_cfg["schedule"]
    assert rel_wf["permissions"] == {"contents": "read", "actions": "read"}

    pub = rel_wf["jobs"]["publish"]
    assert pub["permissions"] == {"contents": "write", "actions": "read"}
    cond = pub["if"]
    assert "github.event_name == 'schedule'" in cond
    assert "head_branch == 'main'" in cond
    assert "event != 'pull_request'" in cond
    assert "head_repository.full_name == github.repository" in cond

    run_blob = "\n".join(step.get("run", "") for step in pub["steps"])
    checks_text = (REPO_ROOT / ".github/workflows/checks.yml").read_text(encoding="utf-8")
    prefix = re.search(r"lean-build-v1-.*?hashFiles\(.*?\) \}\}-", checks_text)
    assert prefix and prefix[0] in run_blob
    assert "prune_lean_cache.py" in run_blob
    assert "lean_release.py latest-green-sha" in run_blob
    assert "lean_release.py decide-publish" in run_blob
    assert "lean_release.py verify-sha-green" in run_blob
    assert "lean_release.py pack-deps" in run_blob
    assert "lean_release.py pack-build" in run_blob
    assert "lean_release.py publish-release" in run_blob
    assert "lean_release.py prune-releases" in run_blob
