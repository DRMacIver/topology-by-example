"""Synthetic tests for frontier_dataset, deterministic tarballs, and equiv3 query packing."""
from __future__ import annotations

import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import subprocess
import sys
import tarfile
from types import SimpleNamespace

from pysat.solvers import Glucose4

from topology_by_example import REPO_ROOT
from topology_by_example.evaluations import (
    EvaluationError,
    check_releases_immutable,
    discover_evaluations,
    parse_semver,
)
from topology_by_example.frontier_dataset import pack_deterministic_tarball

BIN_PATH = REPO_ROOT / "rust" / "target" / "release" / "tbe-frontier"


def _load_frontier_closure():
    spec = importlib.util.spec_from_file_location(
        "frontier_closure_testmod", REPO_ROOT / "tools" / "frontier_closure.py"
    )
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_deterministic_tarball_identical_hashes(tmp_path: Path) -> None:
    src = tmp_path / "bundle"
    src.mkdir()
    (src / "b.txt").write_text("second\n", encoding="utf-8")
    (src / "a.txt").write_text("first\n", encoding="utf-8")
    out1 = tmp_path / "r1.tar.gz"
    out2 = tmp_path / "r2.tar.gz"
    d1 = pack_deterministic_tarball(src, out1, archive_root="pkg-v1.0.0")
    d2 = pack_deterministic_tarball(src, out2, archive_root="pkg-v1.0.0")
    assert d1 == d2
    assert d1 == hashlib.sha256(out1.read_bytes()).hexdigest()
    assert out1.read_bytes() == out2.read_bytes()
    with tarfile.open(out1, "r:gz") as tf:
        assert tf.getnames() == ["pkg-v1.0.0/a.txt", "pkg-v1.0.0/b.txt"]
        for m in tf.getmembers():
            assert m.mtime == 0 and m.uid == 0 and m.gid == 0


def test_pack_equiv3_queries_layout() -> None:
    fc = _load_frontier_closure()
    props = ["p0", "p1", "p2", "p3"]
    # p0 -> p1 (clause: ~p0 v p1)
    solver = Glucose4(bootstrap_with=[[-1, 2]])
    fake_content = SimpleNamespace(
        conditions={
            "nonempty": SimpleNamespace(implied_by=(("p1", True),)),
            "nontrivial": SimpleNamespace(implied_by=()),
        }
    )
    meta = {"conds": ["nonempty", "nontrivial"], "condition_sets": [[], ["nonempty"], ["nontrivial"], ["nonempty", "nontrivial"]]}
    # Query 1 (size 2): (p0, p2) -> forces p1 & nonempty
    # Query 2 (size 3): (~p1, p2, p3) -> forces ~p0 & no cond
    blob = fc.pack_equiv3_queries([(0, 4)], [(3, 4, 6)], props, solver, fake_content, meta)
    solver.delete()

    nq, n2, n3 = struct.unpack_from("<3I", blob, 0)
    assert (nq, n2, n3) == (2, 1, 1)
    off = 12
    assert struct.unpack_from("<2H", blob, off) == (0, 4)
    off += 4
    assert struct.unpack_from("<3H", blob, off) == (3, 4, 6)
    off += 6
    _w, _nw_lits, nw, _llm, last_mask = fc.state_layout(len(props))
    assert nw == 1
    (s0,) = struct.unpack_from("<Q", blob, off)
    (s1,) = struct.unpack_from("<Q", blob, off + 8)
    # s0 must have lits 0 (p0), 2 (p1), 4 (p2) and condition code 1 (nonempty).
    assert (s0 & last_mask) == ((1 << 0) | (1 << 2) | (1 << 4))
    assert (s0 >> fc.CM_SHIFT) == 1
    # s1 must have lits 1 (~p0), 3 (~p1), 4 (p2), 6 (p3) and condition code 0.
    assert (s1 & last_mask) == ((1 << 1) | (1 << 3) | (1 << 4) | (1 << 6))
    assert (s1 >> fc.CM_SHIFT) == 0


def test_tbe_frontier_end_to_end_synthetic(tmp_path: Path) -> None:
    assert BIN_PATH.is_file(), f"missing release binary {BIN_PATH}"
    props = [
        {"id": f"p{i}", "name": f"Prop {i}", "aliases": [], "role": "main", "lean": None, "is_class": False, "lean_invariant": None, "lean_modules": [], "forms": {"predicate": f"is p{i}", "negation": f"is not p{i}", "plural": f"are p{i}", "plural_negation": f"are not p{i}", "adjective": None, "noun": None}}
        for i in range(6)
    ]
    def sp(sid, pos, neg):
        return {
            "id": sid, "name": sid, "aliases": [], "subject": sid, "family": None,
            "family_hypothesis": [], "construction": None, "requires": [],
            "lean_type": "Unit", "lean_module": None, "lean_modules": [],
            "needs_shrink": False, "simplicity_rank": 1, "conditions": [],
            "facts": [], "pos_props": pos, "neg_props": neg,
            "independent_cases": [], "cardinals": [],
        }
    kb = {
        "version": 1, "fingerprint": "syn-e2e", "properties": props,
        "conditions": [], "axioms": [], "axiom_implications": [], "consistency_regimes": [],
        "operators": [], "families": [],
        "spaces": [
            sp("s0", [0, 1], [2]), sp("s1", [0, 2], [1]), sp("s2", [1, 2], [0]),
            sp("s3", [3, 4], [5]), sp("s4", [3, 5], [4]), sp("s5", [4, 5], [3]),
        ],
        "implications": [], "transfers": [], "characterisations": [],
        "cardinal_bridges": [], "cardinal_rules": [], "construction_cardinal_laws": [],
        "relational_cardinal_laws": [], "operator_relations": [], "universal_relations": [],
        "relational_transfers": [], "concrete_relations": [], "open_problems": [], "problem_links": [],
    }
    kb_p = tmp_path / "kb.json"
    kb_p.write_text(json.dumps(kb), encoding="utf-8")
    pool_p = tmp_path / "pool.bin"
    mined_p = tmp_path / "mined.bin"
    res_p = tmp_path / "reserve.bin"
    dag_p = tmp_path / "dag.bin"
    sel_p = tmp_path / "sel.json"
    exp_dir = tmp_path / "export"
    pmeta_p = tmp_path / "pmeta.json"
    pmeta_p.write_text(json.dumps({
        f"p{i}": {
            "id": f"p{i}", "name": f"Prop {i}", "definition_prose": f"Def {i}",
            "lean_expr": f"P{i}", "lean_pos": f"P{i} X", "lean_neg": f"¬ P{i} X",
            "lean_modules": [], "phrase_pos": f"is p{i}", "phrase_neg": f"is not p{i}", "role": "main",
        }
        for i in range(6)
    }), encoding="utf-8")

    subprocess.run([str(BIN_PATH), "build-pool", "--kb", str(kb_p), "--out", str(pool_p)], check=True)
    subprocess.run([str(BIN_PATH), "mine", "--pool", str(pool_p), "--out", str(mined_p)], check=True)
    subprocess.run([str(BIN_PATH), "screen", "--kb", str(kb_p), "--pool", str(pool_p), "--mined", str(mined_p), "--out", str(res_p), "--skip-query"], check=True)
    subprocess.run([str(BIN_PATH), "dag", "--kb", str(kb_p), "--pool", str(pool_p), "--reserve", str(res_p), "--out", str(dag_p)], check=True)
    subprocess.run([str(BIN_PATH), "select", "--pool", str(pool_p), "--reserve", str(res_p), "--dag", str(dag_p), "--out", str(sel_p), "--target", "2"], check=True)
    sel = json.loads(sel_p.read_text(encoding="utf-8"))
    assert sel["metrics"]["comparable_pairs"] == 0
    assert sel["zero_shadow"] is True
    assert len(sel["items"]) == 2
    subprocess.run([
        str(BIN_PATH), "export", "--pool", str(pool_p), "--portfolio", str(sel_p),
        "--prop-meta", str(pmeta_p), "--out-dir", str(exp_dir), "--git-commit", "abc123",
    ], check=True)
    subprocess.run([str(BIN_PATH), "verify", "--dir", str(exp_dir)], check=True)
    # Must contain ONLY the clean standalone bundle files.
    assert sorted(p.name for p in exp_dir.iterdir()) == [
        "CANARY.txt", "CITATION.bib", "LICENSE", "README.md",
        "manifest.json", "properties.json", "questions.csv", "questions.jsonl",
    ]


def _make_eval_fixture(tmp_path: Path, *, sha_override: str | None = None, version: str = "1.0.0") -> tuple[Path, Path]:
    evals_dir = tmp_path / "evaluations"
    ds_dir = evals_dir / "sample-eval"
    rel_dir = ds_dir / "releases"
    rel_dir.mkdir(parents=True)
    src = tmp_path / "src"
    src.mkdir()
    (src / "README.md").write_text("hello\n", encoding="utf-8")
    tar_path = rel_dir / f"tbe-eval-sample-eval-v{version}.tar.gz"
    digest = pack_deterministic_tarball(src, tar_path, archive_root=f"tbe-eval-sample-eval-v{version}")
    (ds_dir / "page.md").write_text("Overview paragraph.\n", encoding="utf-8")
    (ds_dir / "dataset.yaml").write_text(
        f"slug: sample-eval\n"
        f"title: Sample Evaluation\n"
        f"short_title: Sample\n"
        f"version: \"{version}\"\n"
        f"date: \"2026-12-25\"\n"
        f"summary: A test evaluation dataset.\n"
        f"zero_shadow: true\n"
        f"canary_guid: \"00000000-0000-0000-0000-000000000000\"\n"
        f"license: CC-BY-4.0 / Apache-2.0\n"
        f"versions:\n"
        f"  - version: \"{version}\"\n"
        f"    date: \"2026-12-25\"\n"
        f"    summary: Initial release.\n"
        f"    tarball: releases/{tar_path.name}\n"
        f"    sha256: \"{sha_override or digest}\"\n"
        f"    size_bytes: {tar_path.stat().st_size}\n"
        f"    question_count: 1\n",
        encoding="utf-8",
    )
    return evals_dir, tar_path


def test_evaluations_manifest_and_sha_verification(tmp_path: Path) -> None:
    import pytest

    assert parse_semver("1.2.3") == (1, 2, 3)
    with pytest.raises(EvaluationError):
        parse_semver("v1.0")

    evals_dir, tar_path = _make_eval_fixture(tmp_path)
    ds = discover_evaluations(evals_dir, require_tarballs=True)
    assert len(ds) == 1
    assert ds[0].slug == "sample-eval"
    assert ds[0].zero_shadow is True
    assert ds[0].latest_release.question_count == 1
    assert ds[0].tarball_href == f"evaluations/sample-eval/{tar_path.name}"

    bad_dir, _ = _make_eval_fixture(tmp_path / "bad", sha_override="0" * 64)
    with pytest.raises(EvaluationError, match="sha256 mismatch"):
        discover_evaluations(bad_dir, require_tarballs=True)


def test_evaluations_release_immutability_check(tmp_path: Path) -> None:
    import pytest

    repo = tmp_path / "repo"
    rel = repo / "evaluations" / "demo" / "releases"
    rel.mkdir(parents=True)
    tar = rel / "tbe-eval-demo-v1.0.0.tar.gz"
    tar.write_bytes(b"v1-original")
    env = {"GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@e", "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@e"}
    subprocess.run(["git", "init", "-b", "main"], cwd=repo, check=True, capture_output=True)
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "commit", "-m", "base"], cwd=repo, check=True, env=env, capture_output=True)
    subprocess.run(["git", "checkout", "-b", "add-v2"], cwd=repo, check=True, capture_output=True)

    # Adding a new release tarball is allowed.
    (rel / "tbe-eval-demo-v2.0.0.tar.gz").write_bytes(b"v2-new")
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "commit", "-m", "add v2"], cwd=repo, check=True, env=env, capture_output=True)
    check_releases_immutable(repo, "main")

    # Modifying an existing release tarball must fail.
    tar.write_bytes(b"v1-tampered")
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "commit", "-m", "tamper v1"], cwd=repo, check=True, env=env, capture_output=True)
    with pytest.raises(EvaluationError, match="Immutable evaluation release"):
        check_releases_immutable(repo, "main")
