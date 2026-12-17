"""Tests for the persistent multi-wave Lean CI DAG sharder (tools/lean_ci_shards.py)."""

from __future__ import annotations

import importlib.util
from pathlib import Path
import sys
import urllib.request

REPO_ROOT = Path(__file__).resolve().parent.parent
SHARDS_PATH = REPO_ROOT / "tools" / "lean_ci_shards.py"


def _load_shards_module():
    spec = importlib.util.spec_from_file_location("lean_ci_shards", SHARDS_PATH)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    sys.modules["lean_ci_shards"] = mod
    spec.loader.exec_module(mod)
    return mod


def test_live_plan_is_complete_disjoint_and_topologically_valid():
    shards = _load_shards_module()
    lean_dir = REPO_ROOT / "lean"
    plan = shards.compute_plan(lean_dir, workers=19, max_waves=7)

    assert plan["schema_version"] == 2
    assert plan["total_modules"] > 2000
    assert 2 <= plan["num_waves"] <= 7
    assert len(plan["workers"]) == 19
    assert len(plan["waves"]) == plan["num_waves"]
    assert plan["merge"]["modules"]

    # 19 persistent workers + 1 pipelined Merge+Lint job = 20 concurrent runners.
    assert len(plan["workers"]) + 1 <= 20
    for wi, shard_ids in enumerate(plan["waves"]):
        assert 1 <= len(shard_ids) <= 19
        for sid in shard_ids:
            assert plan["shards"][sid]["wave_index"] == wi

    # Total uploaded + merge modules must equal total_modules with zero overlap.
    owned: set[str] = set()
    for s in plan["shards"].values():
        ups = set(s["upload_modules"])
        assert not (owned & ups)
        owned |= ups
    merge_mods = set(plan["merge"]["modules"])
    assert not (owned & merge_mods)
    owned |= merge_mods
    assert len(owned) == plan["total_modules"]

    # Every TopologyByExample.* module must be linted exactly once.
    lint_seen: set[str] = set()
    for mods in plan["wave_lint"].values():
        assert not (lint_seen & set(mods))
        lint_seen |= set(mods)
    for s in plan["shards"].values():
        assert not (lint_seen & set(s["lint_modules"]))
        lint_seen |= set(s["lint_modules"])
    assert not (lint_seen & set(plan["merge"]["lint_modules"]))
    lint_seen |= set(plan["merge"]["lint_modules"])
    expected_lint = {m for m in owned if m.startswith("TopologyByExample.")}
    assert lint_seen == expected_lint


def test_synthetic_dag_partition(tmp_path: Path):
    shards = _load_shards_module()
    lean_dir = tmp_path / "lean"
    (lean_dir / "TopologyByExample" / "Spaces").mkdir(parents=True)
    (lean_dir / "TopologyByExample" / "Forcing").mkdir(parents=True)
    (lean_dir / "HilbertSmith" / "HSFormal").mkdir(parents=True)

    (lean_dir / "lakefile.toml").write_text(
        """
name = "TopologyByExample"
defaultTargets = ["TopologyByExample"]

[[lean_lib]]
name = "TopologyByExample"
globs = ["TopologyByExample", "TopologyByExample.Spaces.+"]

[[lean_lib]]
name = "HSFormal"
srcDir = "HilbertSmith"
globs = ["HSFormal.+"]
""".lstrip(),
        encoding="utf-8",
    )
    (lean_dir / "TopologyByExample" / "Prelude.lean").write_text("module\n", encoding="utf-8")
    (lean_dir / "TopologyByExample" / "Forcing" / "Base.lean").write_text(
        "module\npublic import TopologyByExample.Prelude\n", encoding="utf-8"
    )
    (lean_dir / "HilbertSmith" / "HSFormal" / "A.lean").write_text("module\n", encoding="utf-8")
    (lean_dir / "TopologyByExample" / "Spaces" / "S1.lean").write_text(
        "module\npublic import TopologyByExample.Prelude\n", encoding="utf-8"
    )
    (lean_dir / "TopologyByExample" / "Spaces" / "S2.lean").write_text(
        "module\npublic import TopologyByExample.Forcing.Base\npublic import HSFormal.A\n",
        encoding="utf-8",
    )
    (lean_dir / "TopologyByExample.lean").write_text(
        "module\npublic import TopologyByExample.Spaces.S1\npublic import TopologyByExample.Spaces.S2\n",
        encoding="utf-8",
    )

    plan = shards.compute_plan(lean_dir, workers=2, max_waves=4, timings_path=None)
    assert plan["total_modules"] == 6
    assert plan["num_waves"] == 1
    assert "TopologyByExample" in plan["merge"]["modules"]
    w0_mods = {
        m for sid in plan["waves"][0] for m in plan["shards"][sid]["upload_modules"]
    }
    assert w0_mods == {
        "TopologyByExample.Prelude",
        "TopologyByExample.Forcing.Base",
        "HSFormal.A",
        "TopologyByExample.Spaces.S1",
        "TopologyByExample.Spaces.S2",
    }


def test_module_build_files_skips_setup_json(tmp_path: Path):
    shards = _load_shards_module()
    build = tmp_path / "build"
    (build / "lib" / "lean" / "Foo").mkdir(parents=True)
    (build / "ir" / "Foo").mkdir(parents=True)
    for name in ("Bar.olean", "Bar.olean.hash", "Bar.trace", "Bar.ilean"):
        (build / "lib" / "lean" / "Foo" / name).write_text("x", encoding="utf-8")
    for name in ("Bar.c", "Bar.c.hash", "Bar.setup.json"):
        (build / "ir" / "Foo" / name).write_text("x", encoding="utf-8")

    files = shards._module_build_files(build, "Foo.Bar")
    assert "lib/lean/Foo/Bar.olean" in files
    assert "ir/Foo/Bar.c" in files
    assert "ir/Foo/Bar.c.hash" in files
    assert "ir/Foo/Bar.setup.json" not in files


def test_cross_host_redirect_strips_authorization():
    shards = _load_shards_module()
    handler = shards._NoAuthCrossHostRedirect()
    req = urllib.request.Request(
        "https://api.github.com/repos/o/r/actions/artifacts/1/zip",
        headers={"Authorization": "Bearer secret", "Accept": "*/*"},
    )
    redirected = handler.redirect_request(
        req, None, 302, "Found", {}, "https://pipelines.actions.githubusercontent.com/blob"
    )
    assert redirected is not None
    assert not redirected.has_header("Authorization")
    same_host = handler.redirect_request(
        req, None, 302, "Found", {}, "https://api.github.com/other"
    )
    assert same_host is not None
    assert same_host.has_header("Authorization")
