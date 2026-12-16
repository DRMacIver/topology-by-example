"""Tests for the dynamic 3-wave Lean CI DAG sharder (tools/lean_ci_shards.py)."""

from __future__ import annotations

import importlib.util
from pathlib import Path
import sys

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
    plan = shards.compute_plan(lean_dir)

    assert plan["total_modules"] > 2000
    assert plan["waves"]["silos"]
    assert plan["waves"]["w0"]
    assert plan["waves"]["w1"]
    assert plan["waves"]["w2"]
    assert plan["waves"]["w0_lint"]
    assert plan["waves"]["w1_lint"]
    assert plan["merge"]["modules"]

    # Every wave stays strictly within the 20-runner GitHub Actions concurrency limit.
    assert len(plan["waves"]["silos"]) + len(plan["waves"]["w0"]) <= 20
    assert (
        len(plan["waves"]["silos"])
        + len(plan["waves"]["w0_lint"])
        + len(plan["waves"]["w1"])
        <= 20
    )
    assert len(plan["waves"]["w1_lint"]) + len(plan["waves"]["w2"]) <= 19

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

    plan = shards.compute_plan(lean_dir, w0_shards=2, w1_shards=2, w2_shards=2)
    assert plan["total_modules"] == 6
    assert "TopologyByExample" in plan["merge"]["modules"]
    assert "HSFormal.A" in plan["shards"]["silo-hs"]["upload_modules"]
    # S2 depends on silo-hs, so it lands cleanly in merge (zero w2-silo wave needed).
    assert "TopologyByExample.Spaces.S2" in plan["merge"]["modules"]
    # Forcing flows through the main waves rather than a dedicated silo.
    w0_mods = {
        m for sid in plan["waves"]["w0"] for m in plan["shards"][sid]["upload_modules"]
    }
    assert "TopologyByExample.Forcing.Base" in w0_mods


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
