"""Tests for the persistent multi-wave Lean CI DAG sharder (tools/lean_ci_shards.py)."""

from __future__ import annotations

import copy
from concurrent.futures import ThreadPoolExecutor
import functools
import gc
import importlib.util
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
import traceback
import urllib.request

import pytest
from forked import exit_child

REPO_ROOT = Path(__file__).resolve().parent.parent
SHARDS_PATH = REPO_ROOT / "tools" / "lean_ci_shards.py"


@functools.cache
def _load_shards_module():
    """The sharder, loaded once for the whole file: its scan of the Lean tree is kept per module
    object (unchanged files are not read again), and no test changes its state for the others
    (`monkeypatch` undoes what it sets)."""
    spec = importlib.util.spec_from_file_location("lean_ci_shards", SHARDS_PATH)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    sys.modules["lean_ci_shards"] = mod
    spec.loader.exec_module(mod)
    return mod


def test_module_discovery_skips_separate_packages_and_their_caches(tmp_path):
    (tmp_path / "lakefile.toml").write_text('[[lean_lib]]\nname = "TopologyByExample"\n')
    for path in ["TopologyByExample.lean", "vendor/mathlib/Mathlib/One.lean", "Textbooks/Book.lean",
                 "vendor/mathlib/.lake/config/Fake.lean", "TopologyByExample/Wip/Ignore.lean"]:
        (tmp_path / path).parent.mkdir(parents=True, exist_ok=True)
        (tmp_path / path).touch()
    modules, _ = _load_shards_module()._discover_modules(tmp_path)
    assert set(modules) == {"TopologyByExample"}


@functools.cache
def _live_plan_17_workers() -> dict:
    return _load_shards_module().compute_plan(REPO_ROOT / "lean", workers=17, max_waves=9)


def _run_live_rebalance(tmp_path: Path):
    shards = _load_shards_module()
    lean_dir = REPO_ROOT / "lean"
    plan_path = tmp_path / "plan.json"
    init_plan = _live_plan(shards, lean_dir)
    plan_path.write_text(json.dumps(init_plan), encoding="utf-8")

    # Simulate a 2x VM speed spread (0.74x fastest .. 1.44x slowest).
    speeds = [
        0.89, 1.00, 1.07, 0.74, 1.28, 0.99, 0.99, 1.30, 0.94,
        1.31, 0.94, 0.99, 1.44, 0.99, 1.05, 1.00, 1.02,
    ]
    build_dir = tmp_path / "build"
    speeds_dir = build_dir / "_ci_speeds"
    speeds_dir.mkdir(parents=True)
    for idx, ratio in enumerate(speeds):
        (speeds_dir / f"w0-{idx:02d}.json").write_text(
            json.dumps({"worker": f"{idx:02d}", "wave_index": 0, "speed_ratio": ratio}),
            encoding="utf-8",
        )

    out1 = tmp_path / "rebalanced1.json"
    out2 = tmp_path / "rebalanced2.json"
    other_seed = "0" if os.environ.get("PYTHONHASHSEED") == "7" else "7"
    proc = subprocess.Popen(
        [
            sys.executable,
            str(SHARDS_PATH),
            "rebalance",
            "--plan",
            str(plan_path),
            "--lean-dir",
            str(lean_dir),
            "--build-dir",
            str(build_dir),
            "--out",
            str(out2),
            "--after-wave",
            "0",
        ],
        env={**os.environ, "PYTHONHASHSEED": other_seed},
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    timings = shards._load_timings(shards.DEFAULT_TIMINGS_PATH)
    live_graph = shards._load_graph(lean_dir, timings)
    p1 = shards.rebalance_plan(plan_path, lean_dir, build_dir, out1, after_wave=0, _graph=live_graph)
    _, stderr = proc.communicate()
    assert proc.returncode == 0, f"rebalance subprocess failed: {stderr}"
    out1_text = out1.read_text(encoding="utf-8")
    out2_text = out2.read_text(encoding="utf-8")

    silo_w = p1["silo"]["worker"]
    silo_workers = {s["worker"] for s in p1["silos"]}
    wave_workers = [w for w in p1["workers"] if w not in silo_workers]
    fastest_wave_w = min(wave_workers, key=lambda w: p1["worker_speeds"][w])
    non_silo_idx = int(fastest_wave_w)
    w1_speeds = [
        round(1.0 + (0.20 if idx == non_silo_idx else -0.20 if idx == 12 else 0.0), 3)
        for idx in range(17)
    ]
    for idx, ratio in enumerate(w1_speeds):
        if f"{idx:02d}" == silo_w:
            continue
        (speeds_dir / f"w1-{idx:02d}.json").write_text(
            json.dumps({"worker": f"{idx:02d}", "wave_index": 1, "speed_ratio": ratio}),
            encoding="utf-8",
        )
    out3 = tmp_path / "rebalanced_w1.json"
    p3 = shards.rebalance_plan(out1, lean_dir, build_dir, out3, after_wave=1, _graph=live_graph)
    return init_plan, speeds, out1_text, out2_text, p1, p3


_SILO_MIXED_SPEEDS = [
    0.74, 0.76, 0.78, 0.80, 0.81, 0.82, 0.83, 0.84, 0.85, 0.86, 0.87, 0.88,
    1.54, 1.56, 1.58, 1.60, 1.62,
]
# With only fast machines the HSFormal silo always finishes well before Wave 6.
_SILO_FAST_SPEEDS = [0.85] * 17


def _run_dual_silos(tmp_path: Path, speeds: list[float]):
    shards = _load_shards_module()
    lean_dir = REPO_ROOT / "lean"
    plan_path = tmp_path / "plan.json"
    init_plan = _live_plan(shards, lean_dir)
    plan_path.write_text(json.dumps(init_plan), encoding="utf-8")

    build_dir = tmp_path / "build"
    speeds_dir = build_dir / "_ci_speeds"
    speeds_dir.mkdir(parents=True)
    for idx, ratio in enumerate(speeds):
        (speeds_dir / f"w0-{idx:02d}.json").write_text(
            json.dumps({"worker": f"{idx:02d}", "wave_index": 0, "speed_ratio": ratio}),
            encoding="utf-8",
        )
    timings = shards._load_timings(shards.DEFAULT_TIMINGS_PATH)
    live_graph = shards._load_graph(lean_dir, timings)
    out0 = tmp_path / "r0.json"
    p0 = shards.rebalance_plan(plan_path, lean_dir, build_dir, out0, after_wave=0, _graph=live_graph)
    silo_workers = [s["worker"] for s in p0["silos"]]
    out1 = tmp_path / "r1.json"
    p1 = shards.rebalance_plan(out0, lean_dir, build_dir, out1, after_wave=1, _graph=live_graph)
    for wi in (1, 2):
        for idx, ratio in enumerate(speeds):
            w = f"{idx:02d}"
            if w in silo_workers:
                continue
            (speeds_dir / f"w{wi}-{w}.json").write_text(
                json.dumps({"worker": w, "wave_index": wi, "speed_ratio": ratio}),
                encoding="utf-8",
            )
    out2 = tmp_path / "r2.json"
    p2 = shards.rebalance_plan(out1, lean_dir, build_dir, out2, after_wave=2, _graph=live_graph)
    out2_b = tmp_path / "r2_b.json"
    p2_b = shards.rebalance_plan(out1, lean_dir, build_dir, out2_b, after_wave=2, _graph=live_graph)
    return init_plan, out0, p0, p1, out2, p2, p2_b


def _run_both_silo_cases(tmp_path: Path):
    runs = {}
    for name, speeds in (("mixed", _SILO_MIXED_SPEEDS), ("fast", _SILO_FAST_SPEEDS)):
        case_dir = tmp_path / name
        case_dir.mkdir()
        runs[name] = _run_dual_silos(case_dir, speeds)
    return runs


def _run_warm_rebuild(tmp_path: Path):
    shards = _load_shards_module()
    repo = tmp_path / "repo"
    lean_dir = repo / "lean"
    pkg = lean_dir / "Demo"
    pkg.mkdir(parents=True)

    (lean_dir / "lakefile.toml").write_text(
        'name = "Demo"\ndefaultTargets = ["Demo"]\n\n[[lean_lib]]\nname = "Demo"\nglobs = ["Demo.+"]\n',
        encoding="utf-8",
    )
    (pkg / "Core.lean").write_text(
        "module\npublic section\n\nprivate theorem hidden : True := by\n  trivial\n\n"
        "theorem pubThm : True := by\n  trivial\n\nend\n",
        encoding="utf-8",
    )
    (pkg / "ImportAllUser.lean").write_text(
        "module\nimport all Demo.Core\npublic section\ntheorem u : True := by\n  trivial\nend\n",
        encoding="utf-8",
    )
    for i in range(6):
        (pkg / f"Leaf{i}.lean").write_text(
            f"module\npublic import Demo.Core\npublic section\ntheorem l{i} : True := by\n  trivial\nend\n",
            encoding="utf-8",
        )
    (pkg / "NonModule.lean").write_text(
        "theorem nm : True := by\n  trivial\n",
        encoding="utf-8",
    )
    (pkg / "NonModuleUser.lean").write_text(
        "import Demo.NonModule\ntheorem nmu : True := by\n  trivial\n",
        encoding="utf-8",
    )

    def git(*args: str) -> str:
        return subprocess.check_output(
            ["git", "-c", "user.email=test@example.com", "-c", "user.name=Test", *args],
            cwd=repo,
            text=True,
        ).strip()

    git("init", "-q")
    git("add", ".")
    git("commit", "-q", "-m", "base")
    base_sha = git("rev-parse", "HEAD")

    timings_path = tmp_path / "timings.json"
    timings_path.write_text(
        json.dumps({f"Demo.Leaf{i}": 10.0 for i in range(6)} | {"Demo.Core": 5.0}),
        encoding="utf-8",
    )
    res0 = shards.estimate_warm_rebuild(
        lean_dir, base_sha, "HEAD", timings_path=timings_path, max_impacted_modules=5, repo_root=repo
    )
    (pkg / "Core.lean").write_text(
        "module\npublic section\n\nprivate theorem hidden : True := by\n  exact True.intro\n\n"
        "theorem pubThm : True := by\n  exact True.intro\n\nend\n",
        encoding="utf-8",
    )
    git("commit", "-qam", "proof-only")
    res_proof = shards.estimate_warm_rebuild(
        lean_dir, base_sha, "HEAD", timings_path=timings_path, max_impacted_modules=5, repo_root=repo
    )
    (pkg / "Core.lean").write_text(
        "module\npublic section\n\ntheorem hidden : True := by\n  exact True.intro\n\n"
        "theorem pubThm : True := by\n  exact True.intro\n\nend\n",
        encoding="utf-8",
    )
    git("commit", "-qam", "expose-public")
    res_pub = shards.estimate_warm_rebuild(
        lean_dir, base_sha, "HEAD", timings_path=timings_path, max_impacted_modules=5, repo_root=repo
    )
    head_before_nm = git("rev-parse", "HEAD")
    (pkg / "NonModule.lean").write_text(
        "theorem nm : True := by\n  exact True.intro\n",
        encoding="utf-8",
    )
    git("commit", "-qam", "non-module-edit")
    res_nm = shards.estimate_warm_rebuild(
        lean_dir, head_before_nm, "HEAD", timings_path=timings_path, max_impacted_modules=5, repo_root=repo
    )
    return res0, res_proof, res_pub, res_nm


def _run_synthetic_hashseed(tmp_path: Path):
    lean_dir = tmp_path / "lean"
    pkg = lean_dir / "Demo"
    pkg.mkdir(parents=True)
    (lean_dir / "lakefile.toml").write_text(
        'name = "Demo"\ndefaultTargets = ["Demo"]\n\n[[lean_lib]]\nname = "Demo"\nglobs = ["Demo.+"]\n',
        encoding="utf-8",
    )
    timings: dict[str, float] = {}
    for i in range(20):
        (pkg / f"L0_{i:02d}.lean").write_text("module\n", encoding="utf-8")
        timings[f"Demo.L0_{i:02d}"] = 2.1 + (i % 7) * 0.3
    for i in range(20):
        d1 = f"Demo.L0_{i:02d}"
        d2 = f"Demo.L0_{(i + 1) % 20:02d}"
        (pkg / f"L1_{i:02d}.lean").write_text(
            f"module\npublic import {d1}\npublic import {d2}\n", encoding="utf-8"
        )
        timings[f"Demo.L1_{i:02d}"] = 25.1 + (i % 5) * 0.2 if i % 4 == 0 else 4.3 + (i % 6) * 0.1
    for i in range(20):
        d1 = f"Demo.L1_{i:02d}"
        d2 = f"Demo.L1_{(i + 3) % 20:02d}"
        (pkg / f"L2_{i:02d}.lean").write_text(
            f"module\npublic import {d1}\npublic import {d2}\n", encoding="utf-8"
        )
        timings[f"Demo.L2_{i:02d}"] = 5.7 + (i % 5) * 0.3
    timings_path = tmp_path / "timings.json"
    timings_path.write_text(json.dumps(timings), encoding="utf-8")
    script = f"""
import importlib.util, json, tempfile
from pathlib import Path

spec = importlib.util.spec_from_file_location("lean_ci_shards", {str(SHARDS_PATH)!r})
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

# 1. Non-associative float sums inside _sim_4cpu must be exact across hash seeds.
nodes = {{f"M{{i:02d}}" for i in range(30)}}
deps = {{u: set() for u in nodes}}
cpu = {{f"M{{i:02d}}": (1e16 if i == 0 else 25.1 if i % 3 == 0 else 0.1 * (i + 1)) for i in range(30)}}
sim_res = m._sim_4cpu(nodes, deps, cpu)

# 2. Synthetic multi-wave compute_plan and rebalance_plan must be byte-identical.
lean_dir = Path({str(lean_dir)!r})
timings_path = Path({str(timings_path)!r})
plan = m.compute_plan(lean_dir, workers=4, max_waves=6, timings_path=timings_path)
plan_json = json.dumps(plan, indent=2)

with tempfile.TemporaryDirectory() as td:
    td_p = Path(td)
    plan_path = td_p / "plan.json"
    plan_path.write_text(plan_json, encoding="utf-8")
    bdir = td_p / "build"
    sdir = bdir / "_ci_speeds"
    sdir.mkdir(parents=True)
    for idx, ratio in enumerate((0.77, 0.93, 1.11, 1.37)):
        (sdir / f"w0-{{idx:02d}}.json").write_text(
            json.dumps({{"worker": f"{{idx:02d}}", "wave_index": 0, "speed_ratio": ratio}}),
            encoding="utf-8",
        )
    out_path = td_p / "rebalanced.json"
    m.rebalance_plan(plan_path, lean_dir, bdir, out_path, after_wave=0, timings_path=timings_path)
    reb_json = out_path.read_text(encoding="utf-8")

print(json.dumps({{"sim": [repr(x) for x in sim_res], "plan": plan_json, "reb": reb_json}}))
"""
    return _run_with_hash_seeds(script, seeds=("0", "7", "42"))


def _start_live_hashseed(tmp_path: Path) -> list[tuple[str, subprocess.Popen]]:
    """The live plan by two processes with different hash seeds. The second has a temporary
    directory of its own, and so none of the planner's cache of the import graph there: it reads
    the Lean files, while the first may take the graph from the cache."""
    script = f"""
import importlib.util, json
from pathlib import Path

spec = importlib.util.spec_from_file_location("lean_ci_shards", {str(SHARDS_PATH)!r})
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

plan = m.compute_plan(Path({str(REPO_ROOT / "lean")!r}), workers=8, max_waves=9)
print(json.dumps(plan, indent=2))
"""
    return (_start_hash_seed_procs(script, ("0",))
            + _start_hash_seed_procs(script, ("7",), {"TMPDIR": str(tmp_path)}))


def _fork_shard_tasks(tasks: dict[str, object]) -> dict[str, object]:
    """What each of ``tasks`` gives, each run in a forked process."""
    children: list[tuple[str, int, int]] = []
    for name, fn in tasks.items():
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            payload = b""
            try:
                gc.disable()
                os.close(r_fd)
                payload = pickle.dumps((True, fn()))
            except BaseException:
                payload = pickle.dumps((False, traceback.format_exc()))
            finally:
                exit_child(w_fd, payload)
        os.close(w_fd)
        children.append((name, pid, r_fd))
    out: dict[str, object] = {}
    errors = []
    for name, pid, r_fd in children:
        with os.fdopen(r_fd, "rb") as answer:
            payload = answer.read()
        os.waitpid(pid, 0)
        ok, out[name] = pickle.loads(payload) if payload else (False, "it ended before it answered")
        if not ok:
            errors.append(f"{name}: {out[name]}")
    assert not errors, "\n".join(errors)
    return out


def _start_hash_seed_procs(script: str, seeds: tuple[str, ...], env: dict[str, str] | None = None,
                           ) -> list[tuple[str, subprocess.Popen]]:
    return [
        (
            seed,
            subprocess.Popen(
                [sys.executable, "-c", script],
                env={**os.environ, **(env or {}), "PYTHONHASHSEED": seed},
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            ),
        )
        for seed in seeds
    ]


def _finish_hash_seed_procs(procs: list[tuple[str, subprocess.Popen]]) -> dict[str, str]:
    outputs: dict[str, str] = {}
    for seed, proc in procs:
        stdout, stderr = proc.communicate()
        assert proc.returncode == 0, f"seed={seed} failed ({proc.returncode}): {stderr}"
        outputs[seed] = stdout
    return outputs


@pytest.fixture(scope="module")
def _heavy_shard_runs(tmp_path_factory):
    """Run the 6 independent subprocess/plan/rebalance tasks concurrently with warm graph cache."""
    shards = _load_shards_module()
    lean_dir = REPO_ROOT / "lean"
    dirs = {k: tmp_path_factory.mktemp(k) for k in ("rebal", "silos", "warm", "syn", "live")}
    # Warm the Lean import graph + marshal disk cache ONCE before spawning any subprocesses so
    # `rebal` and one of the two `live` hash-seed subprocesses hit the disk cache instead of scanning 6.5k files.
    timings = shards._load_timings(shards.DEFAULT_TIMINGS_PATH)
    shards._load_graph(lean_dir, timings)

    use_fork = (
        hasattr(os, "fork")
        and not os.environ.get("PYTEST_XDIST_WORKER")
        and (os.process_cpu_count() or 1) > 1
    )
    if not use_fork:
        with ThreadPoolExecutor(max_workers=6) as pool:
            futs = {
                "warm": pool.submit(_run_warm_rebuild, dirs["warm"]),
                "syn": pool.submit(_run_synthetic_hashseed, dirs["syn"]),
                "live": pool.submit(lambda: _finish_hash_seed_procs(_start_live_hashseed(dirs["live"]))),
            }
            _live_plan_17_workers()
            futs["plan19"] = pool.submit(shards.compute_plan, lean_dir, workers=19, max_waves=9)
            futs["rebal"] = pool.submit(_run_live_rebalance, dirs["rebal"])
            futs["silos"] = pool.submit(_run_both_silo_cases, dirs["silos"])
            return {k: f.result() for k, f in futs.items()}

    # Launch the two live hash-seed subprocesses immediately (zero threads in parent -> fork-safe)
    # so they overlap with `_live_plan_17_workers()` in the parent.
    live_procs = _start_live_hashseed(dirs["live"])
    _live_plan_17_workers()
    # Fork only 2 workers so total concurrent processes (2 forked + 2 live subprocesses) fit
    # 4-vCPU CI runners without oversubscription or excessive copy-on-write page-table copies.
    def _group_rebal_plan19():
        return _run_live_rebalance(dirs["rebal"]), shards.compute_plan(lean_dir, workers=19, max_waves=9)

    def _group_silos_warm_syn():
        with ThreadPoolExecutor(max_workers=2) as subpool:
            f_warm = subpool.submit(_run_warm_rebuild, dirs["warm"])
            f_syn = subpool.submit(_run_synthetic_hashseed, dirs["syn"])
            silos = _run_both_silo_cases(dirs["silos"])
            return silos, f_warm.result(), f_syn.result()

    forked = _fork_shard_tasks({
        "g1": _group_rebal_plan19,
        "g2": _group_silos_warm_syn,
    })
    rebal_res, plan19_res = forked["g1"]
    silos_res, warm_res, syn_res = forked["g2"]
    return {
        "rebal": rebal_res,
        "plan19": plan19_res,
        "silos": silos_res,
        "warm": warm_res,
        "syn": syn_res,
        "live": _finish_hash_seed_procs(live_procs),
    }


def _live_plan(shards, lean_dir: Path) -> dict:
    """``compute_plan(lean_dir, workers=17, max_waves=9)`` on the repository's Lean tree: the
    planner is deterministic, so the plan three tests start from is computed once, and each gets
    its own copy."""
    assert shards is _load_shards_module() and lean_dir == REPO_ROOT / "lean"
    return copy.deepcopy(_live_plan_17_workers())


def test_simulation_cost_is_independent_of_set_order():
    """Keep tasks at a wave's exact budget on the same side of the cutoff."""
    shards = _load_shards_module()
    cpu = {"a": 0.1, "b": 0.2, "c": 0.3}
    deps = {key: set() for key in cpu}

    class OrderedSet(set):
        def __init__(self, order):
            super().__init__(order)
            self.order = order

        def __iter__(self):
            return iter(self.order)

    for order in ("abc", "cba"):
        total, _, _ = shards._sim_4cpu(OrderedSet(order), deps, cpu)
        assert total == 0.6


def test_live_plan_is_complete_disjoint_and_topologically_valid(_heavy_shard_runs):
    plan = _heavy_shard_runs["plan19"]

    assert plan["schema_version"] == 3
    assert plan["total_modules"] > 2000
    assert 2 <= plan["num_waves"] <= 9
    assert len(plan["workers"]) == 19
    assert len(plan["waves"]) == plan["num_waves"]
    assert plan["merge"]["modules"]
    assert plan["wave0_planned_cpu"]

    # 19 persistent workers + 1 pipelined Merge+Lint job = 20 concurrent runners.
    assert len(plan["workers"]) + 1 <= 20
    for wi, shard_ids in enumerate(plan["waves"]):
        assert 1 <= len(shard_ids) <= 19
        for sid in shard_ids:
            assert plan["shards"][sid]["wave_index"] == wi
            # Workers do zero linting; Merge lints all waves (w0..W-2 pipelined, W-1 in merge).
            assert plan["shards"][sid]["lint_modules"] == []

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

    # Every TopologyByExample.* module must be linted exactly once across wave_lint + merge.
    lint_seen: set[str] = set()
    for mods in plan["wave_lint"].values():
        assert not (lint_seen & set(mods))
        lint_seen |= set(mods)
    assert not (lint_seen & set(plan["merge"]["lint_modules"]))
    lint_seen |= set(plan["merge"]["lint_modules"])
    expected_lint = {m for m in owned if m.startswith("TopologyByExample.")}
    assert lint_seen == expected_lint


def test_live_rebalance_deterministic_and_balances_heterogeneous_vms(_heavy_shard_runs):
    init_plan, speeds, out1_text, out2_text, p1, p3 = _heavy_shard_runs["rebal"]

    # Bit-for-bit identical across independent processes (workers + Merge) and hash seeds.
    assert out1_text == out2_text
    assert p1["rebalanced"] is True
    assert p1["waves"][0] == init_plan["waves"][0]

    # Smart-rank assigns the barrier-free HS silo after Wave 0 to the slowest available VM that
    # still finishes safely before the remaining waves end, keeping the fastest VM(s) in waves.
    assert p1["silo"] is not None
    silo_w = p1["silo"]["worker"]
    silo_workers = {s["worker"] for s in p1["silos"]}
    assert p1["silo"]["shard_id"] == f"silo-{silo_w}"
    assert p1["silo"]["modules"] >= 80
    rem_wave_wall = sum(
        max(p1["shards"][sid]["est_wall_s"] for sid in wave) for wave in p1["waves"][1:]
    )
    assert p1["silo"]["est_wall_s"] <= rem_wave_wall
    assert p1["worker_speeds"][silo_w] > min(speeds)
    assert p1["worker_speeds"][silo_w] < max(speeds)
    assert all(
        p1["shards"][sid]["worker"] != silo_w
        for wi in range(1, min(6, p1["num_waves"]))
        for sid in p1["waves"][wi]
    )

    # Across Waves 1..W-1, the fastest remaining wave VM should do significantly more
    # total CPU than the slowest remaining wave VM, while keeping wave wall times tightly balanced.
    wave_workers = [w for w in p1["workers"] if w not in silo_workers]
    fastest_wave_w = min(wave_workers, key=lambda w: p1["worker_speeds"][w])
    slowest_wave_w = max(wave_workers, key=lambda w: p1["worker_speeds"][w])
    fast_tot = sum(
        s["est_cpu_s"]
        for s in p1["shards"].values()
        if s["wave_index"] >= 1 and s["worker"] == fastest_wave_w
    )
    slow_tot = sum(
        s["est_cpu_s"]
        for s in p1["shards"].values()
        if s["wave_index"] >= 1 and s["worker"] == slowest_wave_w
    )
    assert slow_tot > 0
    assert fast_tot > slow_tot * 1.25
    w1_walls = [p1["shards"][sid]["est_wall_s"] for sid in p1["waves"][1]]
    assert max(w1_walls) - min(w1_walls) < 25.0

    # Wave 1 full-load speed files (w1-*.json) must override w0-*.json, preserve Waves 0..1,
    # and keep the already-running silo worker locked.
    assert p3["waves"][0] == p1["waves"][0]
    assert p3["waves"][1] == p1["waves"][1]
    assert p3["silo"]["worker"] == silo_w
    assert abs(p3["worker_speeds"][fastest_wave_w] - 1.2) < 1e-3
    assert abs(p3["worker_speeds"]["12"] - 0.8) < 1e-3


def test_record_speed_parses_lake_build_log(tmp_path: Path):
    shards = _load_shards_module()
    plan_path = tmp_path / "plan.json"
    plan_path.write_text(
        json.dumps({
            "wave0_planned_cpu": {
                "TopologyByExample.A": 4.0,
                "TopologyByExample.B": 6.0,
                "TopologyByExample.C": 10.0,
                "TopologyByExample.Tiny": 0.5,
            },
            "shards": {
                "w0-03": {"worker": "03", "wave_index": 0, "est_wall_s": 20.0},
                "w1-03": {"worker": "03", "wave_index": 1, "est_wall_s": 50.0},
                "w2-03": {"worker": "03", "wave_index": 2, "est_wall_s": 50.0},
            },
        }),
        encoding="utf-8",
    )
    log_path = tmp_path / "w0.log"
    log_path.write_text(
        "\n".join([
            "✔ [1/4] Built TopologyByExample.A (3.0s)",
            "✔ [2/4] Built TopologyByExample.B (4.5s)",
            "✔ [3/4] Built TopologyByExample.C (7.5s)",
            "✔ [4/4] Built TopologyByExample.Tiny (800ms)",
        ]),
        encoding="utf-8",
    )
    build_dir = tmp_path / "build"
    rec0 = shards.record_speed(
        plan_path, "w0-03", log_path, build_dir, wave_idx=0, wall_s=15.0, timings_path=None
    )
    assert rec0["method"] == "w0_shrunk_median"
    assert rec0["samples"] == 3
    assert abs(rec0["raw_ratio"] - 0.75) < 1e-3
    # Bayesian shrinkage with prior weight 1.5 toward 1.0: (3*0.75 + 1.5*1.0)/4.5 = 0.8333.
    assert abs(rec0["speed_ratio"] - (3 * 0.75 + 1.5) / 4.5) < 1e-3
    assert (build_dir / "_ci_speeds" / "w0-03.json").is_file()

    # Wave 1 records full-load module ratios; Wave 2 accumulates Wave 1 + Wave 2 ratios.
    timings_path = tmp_path / "timings.json"
    timings_path.write_text(
        json.dumps({f"TopologyByExample.M{i}": 5.0 for i in range(12)}),
        encoding="utf-8",
    )
    w1_log = tmp_path / "w1.log"
    w1_log.write_text(
        "\n".join(f"✔ [{i+1}/6] Built TopologyByExample.M{i} (6.0s)" for i in range(6)),
        encoding="utf-8",
    )
    rec1 = shards.record_speed(
        plan_path, "w1-03", w1_log, build_dir, wave_idx=1, wall_s=40.0, timings_path=timings_path
    )
    assert rec1["method"] == "full_load_shrunk_median"
    assert rec1["samples"] == 6
    assert abs(rec1["raw_ratio"] - 1.2) < 1e-3
    assert (build_dir / "_ci_speeds" / "w1-03.json").is_file()

    w2_log = tmp_path / "w2.log"
    w2_log.write_text(
        "\n".join(f"✔ [{i+1}/6] Built TopologyByExample.M{i+6} (6.0s)" for i in range(6)),
        encoding="utf-8",
    )
    rec2 = shards.record_speed(
        plan_path, "w2-03", w2_log, build_dir, wave_idx=2, wall_s=40.0, timings_path=timings_path
    )
    assert rec2["method"] == "full_load_median"
    assert rec2["samples"] == 12
    assert abs(rec2["speed_ratio"] - 1.2) < 1e-3
    assert (build_dir / "_ci_speeds" / "w2-03.json").is_file()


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


def test_github_api_json_uses_etag_and_handles_304(monkeypatch):
    import io
    import urllib.error

    shards = _load_shards_module()
    seen_headers: list[dict[str, str]] = []
    calls = 0

    class _FakeResp:
        def __init__(self, body: bytes, headers: dict[str, str]):
            self._body = body
            self.headers = headers

        def read(self) -> bytes:
            return self._body

        def __enter__(self):
            return self

        def __exit__(self, *args):
            return False

    def fake_open(req, timeout=30):
        nonlocal calls
        calls += 1
        seen_headers.append(dict(req.header_items()))
        if calls == 1:
            return _FakeResp(
                json.dumps({"total_count": 1, "artifacts": [{"name": "a", "id": 7}]}).encode(),
                {"ETag": 'W/"abc123"', "X-RateLimit-Remaining": "950"},
            )
        headers = {"X-RateLimit-Remaining": "150"} if calls == 2 else {}
        raise urllib.error.HTTPError(req.full_url, 304, "Not Modified", headers, io.BytesIO(b""))

    monkeypatch.setattr(shards._HTTP_OPENER, "open", fake_open)
    cache: dict[str, tuple[str, dict]] = {}
    url = "https://api.github.com/repos/o/r/actions/runs/1/artifacts?per_page=100&page=1"
    data1, rem1 = shards._github_api_json(url, "tok", etag_cache=cache)
    assert data1["total_count"] == 1
    assert rem1 == 950
    data2, rem2 = shards._github_api_json(url, "tok", etag_cache=cache)
    assert data2 == data1
    assert rem2 == 150
    assert shards._github_api_json(url, "tok", etag_cache=cache) == (data1, None)
    assert seen_headers[1].get("If-none-match") == 'W/"abc123"'


def test_artifact_poll_slows_on_stalls_and_remembers_low_quota(monkeypatch):
    shards = _load_shards_module()
    monkeypatch.setattr(shards.random, "uniform", lambda *_: 0.0)
    poll = shards._ArtifactPoll(2.5)
    assert [poll.next_delay(n, None) for n in (1, 1, 1, 1, 1, 2)] == [2.5, 5, 10, 12, 12, 2.5]
    assert poll.next_delay(3, 150) == 20
    assert poll.next_delay(4, None) == 20
    assert poll.next_delay(5, 50) == 40
    assert poll.next_delay(6, 900) == 2.5


def test_artifact_poll_is_slow_while_many_uploads_are_missing(monkeypatch):
    shards = _load_shards_module()
    monkeypatch.setattr(shards.random, "uniform", lambda *_: 0.0)
    poll = shards._ArtifactPoll(2.5)
    assert [poll.next_delay(1, None, 16) for _ in range(5)] == [8, 16, 32, 60, 60]
    assert poll.next_delay(5, None, 12) == 8
    assert poll.next_delay(15, None, 2) == 2.5


def test_github_api_json_waits_for_a_spent_quota_to_reset(monkeypatch):
    import io
    import urllib.error

    shards = _load_shards_module()
    now = [1000.0]
    monkeypatch.setattr(shards.time, "time", lambda: now[0])
    monkeypatch.setattr(shards.time, "monotonic", lambda: now[0])
    monkeypatch.setattr(shards.time, "sleep", lambda s: now.__setitem__(0, now[0] + s))
    reset = 1900

    def spent(req, timeout=30):
        if now[0] >= reset:
            return io.BytesIO(b"{}")
        raise urllib.error.HTTPError(
            req.full_url, 403, "Forbidden",
            {"X-RateLimit-Remaining": "0", "X-RateLimit-Reset": str(reset)}, io.BytesIO(b""))

    class _Resp(io.BytesIO):
        headers: dict[str, str] = {}

    monkeypatch.setattr(
        shards._HTTP_OPENER, "open",
        lambda req, timeout=30: _Resp(spent(req).read()))
    assert shards._github_api_json("https://api.github.com/x", "tok")[0] == {}
    assert reset <= now[0] < reset + 70

    # It gives up when the reset is too far away, and at once on other refusals.
    now[0], reset = 1000.0, 9000
    with pytest.raises(RuntimeError, match="403"):
        shards._github_api_json("https://api.github.com/x", "tok")
    assert now[0] < 1000 + 1200 + 400

    def refused(req, timeout=30):
        raise urllib.error.HTTPError(
            req.full_url, 403, "Forbidden", {"X-RateLimit-Remaining": "700"}, io.BytesIO(b""))

    monkeypatch.setattr(shards._HTTP_OPENER, "open", refused)
    now[0] = 1000.0
    with pytest.raises(RuntimeError, match="403"):
        shards._github_api_json("https://api.github.com/x", "tok", retries=2)
    assert now[0] < 1010


def test_github_api_json_outlasts_a_short_network_outage(monkeypatch):
    import io
    import urllib.error

    shards = _load_shards_module()
    now = [1000.0]
    monkeypatch.setattr(shards.time, "monotonic", lambda: now[0])
    monkeypatch.setattr(shards.time, "sleep", lambda s: now.__setitem__(0, now[0] + s))
    end = 1240

    class _Resp(io.BytesIO):
        headers: dict[str, str] = {}

    def fake_open(req, timeout=30):
        if now[0] >= end:
            return _Resp(b"{}")
        now[0] += timeout
        raise urllib.error.URLError(TimeoutError("timed out"))

    monkeypatch.setattr(shards._HTTP_OPENER, "open", fake_open)
    assert shards._github_api_json("https://api.github.com/x", "tok")[0] == {}

    # A longer outage still ends in an error.
    now[0], end = 1000.0, 9000
    with pytest.raises(RuntimeError, match="timed out"):
        shards._github_api_json("https://api.github.com/x", "tok")
    assert 1300 <= now[0] < 1600


def test_wave_artifact_listing_stops_only_after_all_current_outputs(monkeypatch):
    shards = _load_shards_module()
    monkeypatch.setenv("LEAN_ARTIFACT_PREFIX", "attempt-2-")
    pages = [
        [{"name": "attempt-1-b", "id": 1}] * 99 + [{"name": "attempt-2-a", "id": 2}],
        [{"name": "attempt-2-b", "id": 3}] * 100,
    ]

    def page(url, *args, **kwargs):
        i = int(url.rsplit("=", 1)[1])
        return {"artifacts": pages[i - 1], "total_count": 300}, 500 - i

    monkeypatch.setattr(shards, "_github_api_json", page)
    assert shards._list_run_artifacts("o/r", "1", "tok", expected={"a", "b"}) == (
        {"a": 2, "b": 3}, 498)


def test_artifacts_are_scoped_to_the_shard_plan(monkeypatch):
    shards = _load_shards_module()
    monkeypatch.setenv("LEAN_ARTIFACT_PREFIX", "attempt-2-")
    artifacts = [
        {"name": "attempt-2-lean-out-w6-01", "id": 1},
        {"name": "attempt-1-lean-out-w6-01", "id": 2},
        {"name": "attempt-1-lean-out-w6-02", "id": 3},
        {"name": "lean-out-w6-03", "id": 4},
        {"name": "attempt-2-lean-out-w6-04", "id": 5, "expired": True},
        {"name": "attempt-2-lean-out-silo-1-16", "id": 6},
    ]
    monkeypatch.setattr(shards, "_github_api_json",
                        lambda *_a, **_kw: ({"artifacts": artifacts}, 4000))
    found, remaining = shards._list_run_artifacts("o/r", "1", "tok")
    assert found == {"lean-out-w6-01": 1, "lean-out-silo-1-16": 6}
    assert remaining == 4000


def test_pack_and_unpack_wave_roundtrip(tmp_path: Path):
    shards = _load_shards_module()
    src_build = tmp_path / "src_build"
    (src_build / "lib" / "lean" / "Foo").mkdir(parents=True)
    (src_build / "lib" / "lean" / "Foo" / "A.olean").write_text("aaa", encoding="utf-8")
    (src_build / "lib" / "lean" / "Foo" / "B.olean").write_text("bbb", encoding="utf-8")

    plan = {
        "waves": [["w0-00", "w0-01"]],
        "shards": {
            "w0-00": {"id": "w0-00", "wave_index": 0, "worker": "00", "upload_modules": ["Foo.A"]},
            "w0-01": {"id": "w0-01", "wave_index": 0, "worker": "01", "upload_modules": ["Foo.B"]},
        },
        "silo": None,
    }
    plan_path = tmp_path / "plan.json"
    plan_path.write_text(json.dumps(plan), encoding="utf-8")

    dl_dir = tmp_path / "dl"
    shards.pack_shard(plan_path, "w0-00", src_build, dl_dir / "w0-00.tar.zst")
    shards.pack_shard(plan_path, "w0-01", src_build, dl_dir / "w0-01.tar.zst")

    dst_build = tmp_path / "dst_build"
    shards.unpack_wave(
        plan_path, dl_dir, dst_build, wave_idx=0, skip_shard="w0-00", cleanup=True
    )
    assert not (dst_build / "lib" / "lean" / "Foo" / "A.olean").exists()
    assert (dst_build / "lib" / "lean" / "Foo" / "B.olean").read_text(encoding="utf-8") == "bbb"
    assert not dl_dir.exists()


def test_shared_plane_inputs_have_one_owner_and_are_built_before_use():
    shards = _load_shards_module()
    base = "TauCeti.Foundation"
    shared = "TauCeti.Homology"
    plane = "TauCetiPlane.Disc"
    hs = {f"HSFormal.Part{i}" for i in range(21)}
    deps = {base: set(), shared: {base}, plane: {shared}}
    deps.update({m: {shared} for m in hs})
    deps.update({f"MLC.Part{i}": {plane} for i in range(12)})
    mods = set(deps)
    rdeps = {m: {n for n in mods if m in deps[n]} for m in mods}
    cpu = dict.fromkeys(mods, 1.0)
    groups, merge = shards._compute_silo_groups(mods, set(), deps, rdeps, cpu, 17)
    assert groups == [hs]
    assert not merge
    for w0 in (set(), {base}, {base, shared}):
        rec = shards._make_silo_record("00", hs, 1.0, deps, rdeps, cpu, w0)
        assert set(rec["upload_modules"]) == hs
        assert set(rec["shared_inputs"]) == {base, shared} - w0
        assert rec["build_count"] == len(hs) + 2 - len(w0)
        assert set(rec["targets"]) == hs
        plan = {
            "num_waves": 2,
            "waves": [["w0"], ["w1"]],
            "shards": {
                "w0": {"wave_index": 0, "upload_modules": sorted(w0), "lint_modules": []},
                "w1": {
                    "wave_index": 1,
                    "upload_modules": sorted(mods - hs - w0),
                    "lint_modules": [],
                },
                rec["id"]: rec,
            },
            "silos": [{"shard_id": rec["id"]}],
            "wave_lint": {},
            "merge": {"modules": [], "lint_modules": []},
        }
        shards.verify_plan(plan, mods, deps)
        rec["shared_inputs"].append(plane)
        with pytest.raises(AssertionError, match="Invalid shared inputs"):
            shards.verify_plan(plan, mods, deps)
        if shared not in w0:
            rec["shared_inputs"] = []
            with pytest.raises(AssertionError, match="depends outside"):
                shards.verify_plan(plan, mods, deps)


def test_fallback_rejoins_finished_silo(monkeypatch):
    """Force the grid to run out of waves even on a small graph, in both planners."""
    shards = _load_shards_module()
    monkeypatch.setattr(shards, "_wave_budgets", lambda *_: ([1.0], 90.0))
    deps = {f"m{i:02d}": set() for i in range(80)}
    cpu = dict.fromkeys(deps, 20.0)

    def plan():
        return shards._plan_remaining_waves(
            set(deps), set(), set(), ["00"], [1.0], deps, deps, cpu, cpu,
            start_wave=5, max_waves=8,
            silo_rejoin_candidates=[("01", 1.0, 55.0), ("02", 1.0, 150.0)],
        )

    native = plan()
    monkeypatch.setattr(shards, "_NATIVE_PLAN_WAVES", None)
    waves, extra, params = plan()
    assert native == (waves, extra, params)
    assert params["mode"] == "cp_first_fallback"
    assert params["silo_rejoin"] == {"01": 6}
    assert params["_wave_rosters"] == [
        (["00"], [1.0]),
        (["00", "01"], [1.0, 1.2]),
        (["00", "01"], [1.0, 1.0]),
    ]
    assert waves[1][0][1] and waves[2][0][1]
    assert not extra
    assert sorted(m for _, owned in waves for m in owned) == sorted(deps)


@pytest.mark.parametrize("python_only", [False, True])
def test_large_wave_pool_keeps_silo_rejoin(monkeypatch, python_only):
    """Two workers cannot fit this load into eight 110s waves, even with a late helper."""
    shards = _load_shards_module()
    if python_only:
        monkeypatch.setattr(shards, "_NATIVE_PLAN_WAVES", None)
        monkeypatch.setattr(shards, "_NATIVE_PACK_WAVE", None)
    nodes = {f"M{i}" for i in range(900)}
    deps = {m: set() for m in nodes}
    cpu = dict.fromkeys(nodes, 8.0)
    waves, merge, meta = shards._plan_remaining_waves(
        nodes, set(), set(), ["00", "01"], [1.0, 1.0], deps, deps, cpu, cpu,
        start_wave=1, max_waves=9, silo_rejoin_candidates=[("02", 1.0, 500.0)],
    )
    assert meta["mode"] == "cp_first_autotune"
    assert meta["silo_rejoin"] == {"02": 6}
    assert 6 <= len(waves) <= 8
    assert len(waves[5][0]) == 3 and waves[5][0][2]
    assert set.union(merge, *(done for _, done in waves)) == nodes


@pytest.mark.parametrize("case", ["mixed", "fast"])
def test_dual_silos_persist_across_rebalances(_heavy_shard_runs, capsys, case):
    shards = _load_shards_module()
    init_plan, out0, p0, p1, out2, p2, p2_b = _heavy_shard_runs["silos"][case]
    assert len(init_plan["silos"]) == 2
    assert len(p0["silos"]) == 2
    silo_workers = [s["worker"] for s in p0["silos"]]
    assert len(set(silo_workers)) == 2
    silo_sids = [s["shard_id"] for s in p0["silos"]]
    silo_mod_sets = [set(p0["shards"][sid]["upload_modules"]) for sid in silo_sids]
    assert any(m.startswith("HSFormal.") for m in silo_mod_sets[0])
    assert any(m.startswith("VaughtConjecture.") for m in silo_mod_sets[1])
    assert silo_mod_sets[0].isdisjoint(silo_mod_sets[1])

    # CLI is-silo and silo-shard --worker resolve each silo worker uniquely.
    for w, sid in zip(silo_workers, silo_sids):
        assert shards.main(["is-silo", "--plan", str(out0), "--worker", w]) == 0
        assert shards.main(["silo-shard", "--plan", str(out0), "--worker", w]) == 0
        assert capsys.readouterr().out.strip() == sid
    wave_w = next(w for w in p0["workers"] if w not in silo_workers)
    assert shards.main(["is-silo", "--plan", str(out0), "--worker", wave_w]) == 1

    # Wave 1 rebalance must keep the exact same 2 silos and workers.
    assert [s["shard_id"] for s in p1["silos"]] == silo_sids
    assert [set(p1["shards"][sid]["upload_modules"]) for sid in silo_sids] == silo_mod_sets

    # When the library outgrows the budget grid, the fallback dumps the remaining modules into
    # one unbounded last wave and never considers rejoining, even with enough idle time.
    for plan in (init_plan, p0, p1, p2):
        assert plan["chosen_params"]["mode"] == "cp_first_autotune"

    # HSFormal rejoins at Wave 6 exactly when its worker is expected to be done by then. Which
    # machine gets the silo, and so whether that happens, depends on the size of the library when
    # the speeds are mixed; with only fast machines it always happens. Vaught never rejoins.
    rejoined = {s["worker"]: s["rejoin_wave"] for s in p2["silos"] if s.get("rejoin_wave")}
    assert rejoined in ({}, {silo_workers[0]: 6})
    wave6_start = sum(
        max(p2["shards"][sid]["est_wall_s"] for sid in p2["waves"][wi]) + shards.SYNC_OVERHEAD_S
        for wi in range(1, 6)
    )
    slack = wave6_start - (p2["silos"][0]["est_wall_s"] * 0.90 + 25.0)
    if abs(slack) > 2.0:  # the plan's estimates are rounded
        assert bool(rejoined) == (slack > 0)
    if case == "fast":
        assert rejoined == {silo_workers[0]: 6}
    for w, rw in rejoined.items():
        assert rw == 6
        assert shards.main(["worker-rejoin-wave", "--plan", str(out2), "--worker", w]) == 0
        assert int(capsys.readouterr().out.strip()) == rw
        if rw < p2["num_waves"]:
            assert f"w{rw}-{w}" in p2["waves"][rw]
    assert shards.main(["worker-rejoin-wave", "--plan", str(out2), "--worker", wave_w]) == 0
    assert int(capsys.readouterr().out.strip()) == 0
    assert p2_b == p2


def test_merge_pre_and_post_lint_targets_partition(tmp_path: Path, capsys):
    shards = _load_shards_module()
    plan_path = tmp_path / "plan.json"
    plan = {
        "merge": {
            "modules": ["TopologyByExample.OpenProblems.Solutions", "TopologyByExample"],
            "lint_modules": [
                "TopologyByExample.OpenProblems.Solutions",
                "TopologyByExample.Theorems.Foo",
                "TopologyByExample.Theorems.Bar",
            ],
        },
        "shards": {},
    }
    plan_path.write_text(json.dumps(plan), encoding="utf-8")

    assert shards.main(["lint-targets", "--plan", str(plan_path), "--shard", "merge-pre"]) == 0
    pre = set(capsys.readouterr().out.splitlines())
    assert shards.main(["lint-targets", "--plan", str(plan_path), "--shard", "merge-post"]) == 0
    post = set(capsys.readouterr().out.splitlines())
    assert pre == {"TopologyByExample.Theorems.Foo", "TopologyByExample.Theorems.Bar"}
    assert post == {"TopologyByExample.OpenProblems.Solutions"}
    assert pre.isdisjoint(post)
    assert pre | post == set(plan["merge"]["lint_modules"])


def test_header_scan_accepts_a_comment_after_module(tmp_path: Path):
    shards = _load_shards_module()
    source = b"/- licence -/\nmodule -- a note\n\npublic import Foo.Bar\nimport Baz\n\npublic section\n"
    assert shards._scan_header_imports(source) == ({"Foo.Bar", "Baz"}, True)
    assert shards._file_is_lean_module(source)
    if shards._NATIVE_SCAN_HEADERS is not None:
        path = tmp_path / "Header.lean"
        path.write_bytes(source)
        for want_lines in (False, True):
            [(imports, _)] = shards._NATIVE_SCAN_HEADERS([str(path)], [want_lines])
            assert sorted(imports) == ["Baz", "Foo.Bar"]


def test_plan_scans_full_root_imports_past_8kb():
    """Large aggregator files (>8 KiB, e.g. TopologyByExample.lean) must not truncate imports."""
    shards = _load_shards_module()
    lean_dir = REPO_ROOT / "lean"
    plan = _live_plan(shards, lean_dir)
    all_owned = set(plan["merge"]["modules"])
    for shard in plan["shards"].values():
        all_owned.update(shard["upload_modules"])
    # These modules appear past byte 8192 in TopologyByExample.lean and are not imported elsewhere.
    for mod in (
        "TopologyByExample.Slices.FiniteT0.BundlePart06",
        "TopologyByExample.Slices.FiniteT0.BundlePart07",
        "TopologyByExample.Slices.FiniteT0.Witnesses",
        "TopologyByExample.Forcing.Random.AndLargeMA",
    ):
        assert mod in all_owned, f"{mod} missed by import scanner"
        assert mod not in plan["merge"]["modules"], f"{mod} should be built by a wave worker"


def test_silos_ready_and_stop_if_wave(tmp_path: Path, monkeypatch):
    shards = _load_shards_module()
    plan_path = tmp_path / "plan.json"
    plan = {
        "silos": [
            {"shard_id": "silo-0-00", "worker": "00"},
            {"shard_id": "silo-1-16", "worker": "16"},
        ],
        "waves": [["w0-00"], ["w1-01", "w1-02"]],
        "shards": {},
    }
    plan_path.write_text(json.dumps(plan), encoding="utf-8")
    monkeypatch.setenv("GITHUB_REPOSITORY", "org/repo")
    monkeypatch.setenv("GITHUB_RUN_ID", "12345")
    monkeypatch.setenv("GH_TOKEN", "tok")

    # Both silos ready -> exit 0 immediately.
    monkeypatch.setattr(
        shards,
        "_list_run_artifacts",
        lambda *_a, **_kw: ({"lean-out-silo-0-00": 1, "lean-out-silo-1-16": 2}, 4999),
    )
    assert shards.main(["silos-ready", "--plan", str(plan_path)]) == 0

    # Only one silo ready, max-wait 0 -> exit 1 immediately.
    monkeypatch.setattr(
        shards,
        "_list_run_artifacts",
        lambda *_a, **_kw: ({"lean-out-silo-0-00": 1}, 4999),
    )
    assert shards.main(["silos-ready", "--plan", str(plan_path)]) == 1

    # Only one silo ready, but stop-if-wave 1 is already complete -> exit 1 without waiting.
    monkeypatch.setattr(
        shards,
        "_list_run_artifacts",
        lambda *_a, **_kw: (
            {"lean-out-silo-0-00": 1, "lean-out-w1-01": 2, "lean-out-w1-02": 3},
            4999,
        ),
    )
    assert (
        shards.main(
            [
                "silos-ready",
                "--plan",
                str(plan_path),
                "--max-wait",
                "10",
                "--stop-if-wave",
                "1",
            ]
        )
        == 1
    )


def test_lean_worker_job_never_uses_venv():
    """lean-worker jobs unpack only the minimal Lean bundle and have no .venv."""
    import yaml

    wf = yaml.safe_load((REPO_ROOT / ".github/workflows/checks.yml").read_text(encoding="utf-8"))
    plan = wf["jobs"]["lean-plan"]
    assert plan["env"]["LEAN_ARTIFACT_PREFIX"] == "attempt-${{ github.run_attempt }}-"
    for job in ("lean-plan", "lean-worker", "lean"):
        config = wf["jobs"][job]
        if job != "lean-plan":
            assert config["env"]["LEAN_ARTIFACT_PREFIX"] == "${{ needs.lean-plan.outputs.artifact_prefix }}"
        for step in config["steps"]:
            for field in ("name", "pattern"):
                value = step.get("with", {}).get(field, "")
                if "lean-out-" in value or "lean-shard-plan" in value:
                    assert value.startswith("${{ env.LEAN_ARTIFACT_PREFIX }}")
    worker_steps = wf["jobs"]["lean-worker"]["steps"]
    for step in worker_steps:
        run = step.get("run", "")
        assert ".venv" not in run, f"lean-worker step {step.get('name')!r} must not invoke .venv"
        assert "--dump-payload" not in run, (
            f"lean-worker step {step.get('name')!r} must not dump check payloads"
        )
    # Confirm the Merge job's wave-1 step does pre-compute the payloads.
    lean_steps = {s.get("id"): s.get("run", "") for s in wf["jobs"]["lean"]["steps"]}
    assert "--dump-payload" in lean_steps["m_w1"]
    assert "silo_rejoin" in {s.get("id") for s in worker_steps}


@pytest.mark.parametrize(
    ("build", "proofs", "cached", "decided", "cold"),
    [
        ("false", "true", "BASE", False, "false"),  # main saved the base commit's build
        ("false", "true", "OLD", True, "true"),  # only an older build: decide as for a build
        ("false", "true", "", False, "true"),  # no build at all
        ("false", "false", "OLD", False, "false"),  # nothing needs our library
        ("true", "true", "BASE", True, "true"),  # a Lean change always decides
    ],
)
def test_plan_decides_when_base_build_is_not_cached(
    tmp_path: Path, build: str, proofs: str, cached: str, decided: bool, cold: str
):
    """An engine-only pull request may skip building only if main saved the base commit's build."""
    import yaml

    wf = yaml.safe_load((REPO_ROOT / ".github/workflows/checks.yml").read_text(encoding="utf-8"))
    script = next(s["run"] for s in wf["jobs"]["lean-plan"]["steps"] if s.get("id") == "mode")
    prefix, base, old = "lean-build-v1-x-", "b" * 40, "a" * 40
    key = {"BASE": f"{prefix}{base}-1", "OLD": f"{prefix}{old}-1", "": ""}[cached]
    # Stand-ins: `gh` applies the API's prefix match, and `python3` is the `decide-cold` call.
    stubs = {
        "gh": 'q=${2#*key=}; q=${q%%&*}; [ -z "$KEY" ] || [ "${KEY#"$q"}" = "$KEY" ] || echo "$KEY"',
        "git": "exit 0",
        "python3": 'touch "$DECIDED"; echo cold=true >> "$GITHUB_OUTPUT"',
    }
    for name, body in stubs.items():
        stub = tmp_path / name
        stub.write_text(f"#!/bin/bash\n{body}\n", encoding="utf-8")
        stub.chmod(0o755)
    env = {
        "PATH": f"{tmp_path}:{os.environ['PATH']}", "GITHUB_OUTPUT": str(tmp_path / "out"),
        "DECIDED": str(tmp_path / "decided"), "KEY": key, "GH_REPO": "o/r", "CLEAN": "false",
        "BUILD": build, "PROOFS": proofs, "BASE": base, "PREFIX": prefix,
        "CACHE_BASE": f"{prefix}{base}-",
    }
    subprocess.run(["bash", "-e", "-c", script], env=env, check=True, capture_output=True)
    assert (tmp_path / "out").read_text(encoding="utf-8").split() == [f"cold={cold}"]
    assert (tmp_path / "decided").exists() == decided


def test_emitted_proofs_never_use_another_commits_build_as_restored():
    import yaml

    wf = yaml.safe_load((REPO_ROOT / ".github/workflows/checks.yml").read_text(encoding="utf-8"))
    steps = wf["jobs"]["lean"]["steps"]
    names = [s.get("name") for s in steps]
    update = names.index("Bring another commit's build up to date for the emitted proofs")
    assert names.index("Restore our build") < update
    assert update < names.index("Compile the query engine's emitted proofs")
    condition = steps[update]["if"]
    assert "env.PROOFS == 'true' && env.BUILD != 'true'" in condition
    assert "!startsWith(steps.build-cache.outputs.cache-matched-key, env.CACHE_BASE)" in condition
    run = steps[update]["run"]
    assert run.index("prune_lean_cache.py") < run.index("lake build --wfail")


def test_sync_wave_polls_and_unpacks(tmp_path: Path, monkeypatch):
    shards = _load_shards_module()
    plan_path = tmp_path / "plan.json"
    plan = {"waves": [["w0-00", "w0-01"]], "shards": {}}
    plan_path.write_text(json.dumps(plan), encoding="utf-8")
    monkeypatch.setenv("GITHUB_REPOSITORY", "org/repo")
    monkeypatch.setenv("GITHUB_RUN_ID", "99")
    monkeypatch.setenv("GH_TOKEN", "tok")

    calls = 0

    def fake_list(*_a, **_kw):
        nonlocal calls
        calls += 1
        if calls == 1:
            return {"lean-out-w0-00": 1}, 4999
        return {"lean-out-w0-00": 1, "lean-out-w0-01": 2}, 4999

    downloaded: list[tuple[int, str]] = []

    def fake_dl(_repo, aid, name, _tok, _bdir):
        downloaded.append((aid, name))
        return 1024

    monkeypatch.setattr(shards, "_list_run_artifacts", fake_list)
    monkeypatch.setattr(shards, "_download_and_unpack_artifact", fake_dl)
    monkeypatch.setattr(shards.time, "sleep", lambda _s: None)

    shards.sync_wave(plan_path, 0, tmp_path / "build")
    assert calls == 2
    assert sorted(downloaded) == [(1, "lean-out-w0-00"), (2, "lean-out-w0-01")]


def test_check_awards_incremental_state_partition(tmp_path: Path, monkeypatch):
    spec = importlib.util.spec_from_file_location("check_awards", REPO_ROOT / "tools" / "check_awards.py")
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules["check_awards"] = mod
    spec.loader.exec_module(mod)

    claims = [
        {"label": f"P-{i}", "statement": "s", "declaration": "d", "side": "proved",
         "forcing": "", "other": "", "negated": False}
        for i in range(6)
    ]
    claim_modules = [
        ["Mod.A", "Mod.Shared"],
        ["Mod.A", "Mod.Shared"],
        ["Mod.A", "Mod.Shared"],
        ["Mod.B", "Mod.Shared"],
        ["Mod.B", "Mod.Shared"],
        ["Mod.C", "Mod.Shared"],
    ]
    payload_path = tmp_path / "awards.json"
    state_path = tmp_path / "state.json"
    payload_path.write_text(
        json.dumps({"imports": ["Mod.A", "Mod.B", "Mod.C", "Mod.Shared"],
                    "claims": claims, "claim_modules": claim_modules}),
        encoding="utf-8",
    )

    present = {"Mod.Shared", "Mod.A"}
    monkeypatch.setattr(mod, "_olean_exists", lambda m, lean_dir=mod.LEAN_DIR: m in present)
    invocations: list[tuple[list[str], list[str]]] = []

    def fake_run(imps, cls):
        invocations.append((list(imps), [c["label"] for c in cls]))
        return 0

    monkeypatch.setattr(mod, "_run_lean_awards", fake_run)

    # First early pass: only Mod.A (3 claims) is ready.
    rc = mod.main([
        "--use-payload", str(payload_path),
        "--incremental-state", str(state_path),
        "--min-batch", "2",
    ])
    assert rc == 0
    assert invocations == [(["Mod.A", "Mod.Shared"], ["P-0", "P-1", "P-2"])]

    # Second early pass: Mod.B arrives (2 claims), Mod.A claims are NOT re-checked.
    present.add("Mod.B")
    rc = mod.main([
        "--use-payload", str(payload_path),
        "--incremental-state", str(state_path),
        "--min-batch", "2",
    ])
    assert rc == 0
    assert invocations[-1] == (["Mod.B", "Mod.Shared"], ["P-3", "P-4"])

    # Final pass: only P-5 remains; total checked across all passes == all 6 disjointly.
    present.add("Mod.C")
    rc = mod.main([
        "--use-payload", str(payload_path),
        "--incremental-state", str(state_path),
        "--final",
    ])
    assert rc == 0
    assert invocations[-1] == (["Mod.C", "Mod.Shared"], ["P-5"])
    checked_labels = [lbl for _, lbls in invocations for lbl in lbls]
    assert checked_labels == [f"P-{i}" for i in range(6)]


def test_catalogue_incremental_state_partition(tmp_path: Path, monkeypatch):
    from topology_by_example import catalogue as cat

    checks = [{"label": f"C-{i}", "vars": [], "target": "True", "proof": "trivial", "args": []} for i in range(5)]
    mods = [f"Mod.M{i}" for i in range(210)]
    payload_path = tmp_path / "cat.json"
    state_path = tmp_path / "cat_state.json"
    payload_path.write_text(
        json.dumps({"checks": checks, "modules": mods, "dense": None}),
        encoding="utf-8",
    )

    monkeypatch.setattr(cat, "_olean_exists", lambda m, lean_dir=cat.LEAN_DIR: True)
    monkeypatch.setattr(cat, "probe_passed_indices", lambda cls, _imps: [0, 2, 4])
    final_seen: list[str] = []

    def fake_run_checks(cls, _imps, mode="check", lean_dir=cat.LEAN_DIR):
        final_seen.extend(c["label"] for c in cls)
        return {}

    monkeypatch.setattr(cat, "run_checks", fake_run_checks)
    monkeypatch.setattr(
        sys,
        "argv",
        ["catalogue", "--use-payload", str(payload_path), "--incremental-state", str(state_path)],
    )
    cat.main()
    state = json.loads(state_path.read_text(encoding="utf-8"))
    assert state["done"] == [0, 2, 4]

    monkeypatch.setattr(
        sys,
        "argv",
        [
            "catalogue",
            "--use-payload",
            str(payload_path),
            "--incremental-state",
            str(state_path),
            "--final",
        ],
    )
    cat.main()
    assert final_seen == ["C-1", "C-3"]


def test_diff_touches_public_interface_distinguishes_proof_vs_interface():
    shards = _load_shards_module()
    base_src = "\n".join([
        "module",
        "public import Mathlib.Data.Nat.Basic",
        "",
        "public section",
        "",
        "/-- A sample docstring. -/",
        "theorem foo",
        "    (n : Nat) :",
        "    n = n := by",
        "  simp only []",
        "  rfl",
        "",
        "def bar (n : Nat) : Nat :=",
        "  n + 1",
        "",
        "private theorem helper : True := by",
        "  trivial",
        "",
        "end",
    ]) + "\n"

    # 1. Proof-body-only tactic edit (lines 10-11, strictly after `:= by`) -> False.
    proof_diff = "\n".join([
        "@@ -10,2 +10,2 @@ theorem foo",
        "-  simp",
        "+  simp only []",
        "+  rfl",
    ])
    assert shards._diff_touches_public_interface(proof_diff, base_src) is False

    # 2. Pure deletion inside theorem proof body -> False.
    del_diff = "\n".join([
        "@@ -11,1 +10,0 @@ theorem foo",
        "-  have h : True := trivial",
    ])
    assert shards._diff_touches_public_interface(del_diff, base_src) is False

    # 3. Comment-only edit -> False.
    comment_diff = "\n".join([
        "@@ -9,0 +10,1 @@ theorem foo",
        "+  -- explain step",
    ])
    assert shards._diff_touches_public_interface(comment_diff, base_src) is False

    # 4. Removing `private` from a theorem (PR #1002 pattern) -> True.
    unpriv_src = base_src.replace("private theorem helper", "theorem helper")
    unpriv_diff = "\n".join([
        "@@ -16,1 +16,1 @@",
        "-private theorem helper : True := by",
        "+theorem helper : True := by",
    ])
    assert shards._diff_touches_public_interface(unpriv_diff, unpriv_src) is True

    # 5. Editing a multi-line theorem signature (before `:= by`) -> True.
    sig_diff = "\n".join([
        "@@ -8,1 +8,1 @@ theorem foo",
        "-    (m : Nat) :",
        "+    (n : Nat) :",
    ])
    assert shards._diff_touches_public_interface(sig_diff, base_src) is True

    # 6. Editing an indented `def` body -> True.
    def_diff = "\n".join([
        "@@ -14,1 +14,1 @@ def bar",
        "-  n + 2",
        "+  n + 1",
    ])
    assert shards._diff_touches_public_interface(def_diff, base_src) is True

    # 7. Editing a docstring -> True.
    doc_diff = "\n".join([
        "@@ -6,1 +6,1 @@",
        "-/-- Old docstring. -/",
        "+/-- A sample docstring. -/",
    ])
    assert shards._diff_touches_public_interface(doc_diff, base_src) is True


def test_estimate_warm_rebuild_fanout_and_proof_only(_heavy_shard_runs):
    res0, res_proof, res_pub, res_nm = _heavy_shard_runs["warm"]

    # 1. No Lean changes -> warm (0 direct, 0 impacted).
    assert res0["cold"] is False
    assert res0["direct_files"] == 0
    assert res0["impacted_modules"] == 0

    # 2. Proof-body-only edit to Demo.Core -> does NOT fan out to Leaf0..Leaf5,
    #    only rebuilds Demo.Core + its direct `import all` caller ImportAllUser.
    assert res_proof["cold"] is False
    assert res_proof["direct_files"] == 1
    assert res_proof["impacted_modules"] == 2  # Core + ImportAllUser, NOT Leaf0..Leaf5

    # 3. Exposing `private theorem hidden` -> invalidates all 7 downstream modules -> cold!
    assert res_pub["cold"] is True
    assert res_pub["interface_modules"] == 1
    assert res_pub["impacted_modules"] == 8  # Core + ImportAllUser + Leaf0..Leaf5
    assert res_pub["top_fanout"][0] == {"module": "Demo.Core", "downstream": 7}

    # 4. Proof edit in a non-`module` file conservatively invalidates downstream importers.
    assert res_nm["interface_modules"] == 1
    assert res_nm["impacted_modules"] == 2  # NonModule + NonModuleUser


def _run_with_hash_seeds(script: str, seeds: tuple[str, ...] = ("0", "7")) -> dict[str, str]:
    """Run ``script`` concurrently in fresh Python processes under distinct PYTHONHASHSEEDs."""
    return _finish_hash_seed_procs(_start_hash_seed_procs(script, seeds))


def test_sim_4cpu_and_synthetic_plan_independent_of_pythonhashseed(_heavy_shard_runs):
    """_sim_4cpu, compute_plan, and rebalance_plan must not depend on PYTHONHASHSEED."""
    outputs = _heavy_shard_runs["syn"]
    assert outputs["0"] == outputs["7"] == outputs["42"]


def test_live_plan_independent_of_pythonhashseed(_heavy_shard_runs):
    """Live compute_plan (workers=8, issue #1353) must not depend on PYTHONHASHSEED."""
    outputs = _heavy_shard_runs["live"]
    assert outputs["0"] == outputs["7"]


def _queue_run(run_id: int, branch: str = "topic", event: str = "pull_request") -> dict:
    return {"id": run_id, "head_branch": branch, "event": event, "status": "queued"}


def _queue_jobs(plan: str, workers: int = 0, done: int = 0) -> list[dict]:
    jobs = [{"name": "Lean plan", "status": plan, "conclusion": "success"}]
    return jobs + [
        {"name": f"Lean worker {i:02}", "status": "completed" if i < done else "in_progress"}
        for i in range(workers)
    ]


def test_cold_builds_take_turns():
    mod = _load_shards_module()
    waiting = _queue_jobs("in_progress")
    jobs = {1: _queue_jobs("completed", 18), 2: waiting, 3: waiting, 4: waiting}
    runs = [_queue_run(i) for i in jobs]
    can = lambda i: mod.may_start_build(i, runs, jobs.__getitem__)  # noqa: E731
    # The two at the front fit together; the others wait, although they see the same runs.
    assert [can(i) for i in jobs] == [True, True, False, False]
    # As the first finishes, the next in line may start, and not the one after it.
    jobs[1] = _queue_jobs("completed", 18, done=18)
    jobs[2] = _queue_jobs("completed", 18)
    assert [can(i) for i in (3, 4)] == [True, False]


def test_waiting_builds_do_not_use_up_the_runners():
    mod = _load_shards_module()
    jobs = {i: _queue_jobs("in_progress") for i in range(1, 13)}
    jobs[1] = _queue_jobs("completed", 18)
    runs = [_queue_run(i) for i in jobs]
    assert not mod.may_start_build(2, runs, jobs.__getitem__)
    jobs[1] = _queue_jobs("completed", 18, done=10)
    assert mod.may_start_build(2, runs, jobs.__getitem__)
    # The first in line never waits, however many are behind it.
    many = [_queue_run(i) for i in range(1, 60)]
    assert mod.may_start_build(1, many, lambda _: pytest.fail("no request is needed"))


def test_main_builds_before_pull_requests():
    mod = _load_shards_module()
    jobs = {i: _queue_jobs("in_progress") for i in (1, 2, 3, 9)}
    runs = [_queue_run(i) for i in (1, 2, 3)] + [_queue_run(9, "main", "push")]
    assert mod.may_start_build(9, runs, jobs.__getitem__)
    assert not mod.may_start_build(2, runs, jobs.__getitem__)
    # Builds that already have their runners are allowed to finish.
    jobs[1] = jobs[2] = _queue_jobs("completed", 18)
    assert not mod.may_start_build(9, runs, jobs.__getitem__)


def test_wait_turn_never_blocks_on_an_api_error(monkeypatch):
    mod = _load_shards_module()
    monkeypatch.setenv("GITHUB_REPOSITORY", "org/repo")
    monkeypatch.setenv("GITHUB_RUN_ID", "7")
    monkeypatch.setenv("GH_TOKEN", "tok")

    def broken(*_args, **_kwargs):
        raise RuntimeError("no network")

    monkeypatch.setattr(mod, "_github_api_json", broken)
    monkeypatch.setattr(mod.time, "sleep", lambda _: pytest.fail("should not wait"))
    assert mod.wait_turn() < 5
