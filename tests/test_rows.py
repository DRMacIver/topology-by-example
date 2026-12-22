"""Synthetic unit and differential tests for the Rust-backed row query engine."""

from __future__ import annotations

from dataclasses import replace
import importlib.util
import json
import math
from pathlib import Path
import re
import shutil

import pytest
import yaml

from topology_by_example import sparse_studies as sparse
from topology_by_example.content import expr_str, load_content
from topology_by_example.rows import RowEngine, main as rows_cli, open_engine
from topology_by_example.slices import Witness, decide

_BUNDLE_SPEC = importlib.util.spec_from_file_location(
    "rows_test_bundle", Path(__file__).parents[1] / "tools/study_certificate_bundle.py"
)
_BUNDLE = importlib.util.module_from_spec(_BUNDLE_SPEC)
_BUNDLE_SPEC.loader.exec_module(_BUNDLE)


def _build_synthetic_sparse_content(tmp_path: Path, monkeypatch):
    """Build a synthetic content/ tree with ZFC witnesses, independent rows, one-sided
    conditional witness, one-sided conditional refutation, truly unresolved rows, and open problems."""
    root = tmp_path / "content"
    shutil.copytree(Path(__file__).parent / "fixtures/content", root)
    from study_fixtures import conditional_study

    conditional_study(root)
    for f in root.rglob("*.md"):
        text = f.read_text().replace("lean: null", "lean: {type: Toy, module: Toy}")
        text = re.sub(r"^status: (proved|claimed)$", "status: lean\nlean: Toy.decl", text, flags=re.M)
        text = re.sub(r"status: (proved|claimed)\}", "status: lean, lean: Toy.decl}", text)
        f.write_text(text)

    c = load_content(root)
    s = c.slices["toy"]
    # Keep only row 3 ("110") as ZFC witness so the other 5 candidates exercise all 4 non-ZFC states.
    rows = []
    for r in range(8):
        res = decide(c, s, r)
        if isinstance(res, Witness) and r == 3:
            rows.append({
                "pattern": "".join(str((r >> i) & 1) for i in range(3)),
                "verified_witnesses": [expr_str(res.expression)],
            })
    sources, manifest = _BUNDLE.generate(
        c, list(s.properties), {"properties": list(s.properties), "rows": rows},
        module_prefix="TopologyByExample.Slices.SparseToy",
    )
    lean = tmp_path / "lean"
    monkeypatch.setattr(sparse, "LEAN_DIR", lean)
    dest = lean.joinpath(*manifest["module_prefix"].split("."))
    _BUNDLE.write_bundle(sources, manifest, dest)
    (root / "certificates").mkdir()
    (root / "certificates/toy.json").write_text(json.dumps(manifest))

    # Add conditional refutation under ~toy-axiom: ~alpha => beta (forbids alpha=0, beta=0 -> rows 000 and 001).
    # Row 001 is witnessed under toy-axiom -> INDEPENDENT!
    # Row 000 has no witness -> COND_REFUTED_ONLY!
    # Add a second conditional witness for 010 (s011 & s110? Use s010? Let's use sum(s001, s011) under toy-axiom if needed,
    # or check which rows exist: candidate rows are 000, 001, 010, 011, 110, 111).
    (root / "theorems/cond-refute.md").write_text(
        "---\n"
        "name: Under negation of toy axiom, not alpha implies beta\n"
        "kind: implication\n"
        "hypotheses: ['~alpha']\n"
        "conclusion: beta\n"
        "axioms: ['~toy-axiom']\n"
        "status: lean\n"
        "lean: Toy.decl\n"
        "---\n"
        "Proof.\n"
    )
    # Replace any fixture problems with a single open problem covering (beta=1, gamma=1) -> rows 011 and 111.
    probs_dir = root / "problems"
    if probs_dir.exists():
        shutil.rmtree(probs_dir)
    probs_dir.mkdir()
    (probs_dir / "toy-prob.md").write_text(
        "---\n"
        "name: Toy open problem\n"
        "origin: here\n"
        "status: open\n"
        "studies: [toy]\n"
        "properties: [beta, gamma]\n"
        "combinations:\n"
        "  - [beta, gamma]\n"
        "---\n"
        "Question.\n"
    )
    metadata = {
        "name": "Toy sparse study",
        "properties": list(s.properties),
        "sparse": {
            "certificate": "certificates/toy.json",
            "allow_unresolved": True,
            "conditional_recipes": [
                {"recipe": "s001", "axioms": ["toy-axiom"]},
                {"recipe": "s011", "axioms": ["toy-axiom"]},
            ],
        },
        "lean": manifest["lean"],
    }
    (root / "slices/toy.md").write_text("---\n" + yaml.safe_dump(metadata) + "---\nStudy.\n")
    # Update input_sha256 in manifest to match the added conditional theorem.
    c2 = load_content(root)
    manifest["input_sha256"] = sparse.input_digest(c2)
    (root / "certificates/toy.json").write_text(json.dumps(manifest))
    return root, load_content(root)


def test_five_way_status_partition_and_presets(tmp_path, monkeypatch):
    _, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    eng = RowEngine.from_content(c)
    st = eng.study("toy")

    # Candidates: 000, 001, 010, 011, 110, 111 (6 total; 100 and 101 refuted by alpha => beta).
    # 110: zfc_witness
    # 001: cond witness (s001 under toy-axiom) + cond refutation (~toy-axiom) -> independent!
    # 000: cond refutation (~toy-axiom) only -> cond_refuted_only!
    # 011: cond witness (s011 under toy-axiom) only -> cond_witness_only! (+ open_problem toy-prob)
    # 010: truly unresolved
    # 111: truly unresolved (+ open_problem toy-prob)
    counts = st.counts()
    assert counts == {
        "total": 6,
        "zfc_witness": 1,
        "independent": 1,
        "cond_witness_only": 1,
        "cond_refuted_only": 1,
        "unresolved": 2,
        "open_problem": 2,
    }
    assert st.unresolved().patterns() == ["010", "111"]
    assert st.independent().patterns() == ["001"]
    assert st.zfc_witnesses().patterns() == ["110"]
    assert st.rows("cond_witness_only").patterns() == ["011"]
    assert st.rows("cond_refuted_only").patterns() == ["000"]
    # zfc_open excludes BOTH zfc_witness and independent!
    assert st.zfc_open().patterns() == ["000", "010", "011", "111"]
    assert st.one_sided().patterns() == ["000", "011"]
    assert st.rows("unwitnessed").patterns() == ["000", "010", "111"]
    assert st.rows("unrefuted").patterns() == ["010", "011", "111"]
    assert st.rows("witnessed").patterns() == ["001", "011", "110"]
    assert st.rows("open_problem").patterns() == ["011", "111"]
    assert st.rows("unresolved | cond_refuted_only").patterns() == ["000", "010", "111"]


def test_filter_dsl_and_set_algebra(tmp_path, monkeypatch):
    _, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    st = RowEngine.from_content(c).study("toy")
    all_c = st.candidates()

    assert all_c.where("alpha & gamma").patterns() == ["111"]
    assert all_c.where("alpha, ~gamma").patterns() == ["110"]
    assert all_c.where("alpha -> gamma").patterns() == ["000", "001", "010", "011", "111"]
    assert all_c.where("open_problem & status:unresolved").patterns() == ["111"]
    assert all_c.where("problem:toy-prob & ~status:unresolved").patterns() == ["011"]
    assert all_c.where("witness_axiom:toy-axiom").patterns() == ["001", "011"]
    assert all_c.where("refute_axiom:~toy-axiom").patterns() == ["000", "001"]
    assert all_c.where("axiom:~toy-axiom & axiom:toy-axiom").patterns() == ["001"]

    # Set algebra
    u = st.unresolved()
    op = st.rows("open_problem")
    assert (u & op).patterns() == ["111"]
    assert (u - op).patterns() == ["010"]
    assert (u | op).patterns() == ["010", "011", "111"]
    assert (~st.rows("resolved")).patterns() == ["010", "111"]

    with pytest.raises(ValueError, match="unknown property"):
        all_c.where("nonexistent_prop")


def test_marginals_pairs_groupby_splits_gaps_and_projection(tmp_path, monkeypatch):
    _, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    st = RowEngine.from_content(c).study("toy")

    # Unresolved rows: 010, 111
    u = st.unresolved()
    ms = u.marginals(sort="index")
    assert [m["property"] for m in ms] == ["alpha", "beta", "gamma"]
    # alpha: 1/2, beta: 2/2 (forced True!), gamma: 1/2
    assert ms[0]["true_count"] == 1 and ms[0]["true_frac"] == pytest.approx(0.5)
    assert ms[1]["true_count"] == 2 and ms[1]["forced"] is True
    assert ms[2]["true_count"] == 1 and ms[2]["entropy"] == pytest.approx(1.0)
    assert u.forced_literals() == [("beta", True)]

    # Pairs on unresolved {010, 111}:
    # (alpha, gamma): TT=1(111), TF=0, FT=0, FF=1(010) -> MI = 1.0 bit, zero_cells = 2!
    ps = { (p["prop_a"], p["prop_b"]): p for p in u.pairs(sort="index") }
    ag = ps[("alpha", "gamma")]
    assert (ag["tt"], ag["tf"], ag["ft"], ag["ff"]) == (1, 0, 0, 1)
    assert ag["zero_cells"] == 2
    assert ag["mutual_info"] == pytest.approx(1.0)
    # Witnessed rows are {001, 011, 110}: (alpha=1, gamma=1) has 0 witnesses!
    assert ag["ref_tt"] == 0
    assert ag["max_missing_witness_count"] == 1
    assert ag["max_missing_witness_cell"] == (True, True)

    # Group-by across candidates
    gb = st.unresolved().group_by(["alpha", "gamma"])
    by_label = {g["label"]: g for g in gb}
    assert by_label["alpha, gamma"]["selected_count"] == 1
    assert by_label["alpha, gamma"]["breakdown"]["unresolved"] == 1
    assert by_label["~alpha, gamma"]["selected_count"] == 0
    assert by_label["~alpha, gamma"]["breakdown"]["independent"] == 1
    assert by_label["~alpha, gamma"]["breakdown"]["cond_witness_only"] == 1

    # Splits
    sp = u.best_splits(k=1, metric="entropy")
    assert len(sp) == 2  # beta is constant so excluded
    assert sp[0]["branch_counts"] == [1, 1]

    # Minimal gaps on unresolved vs witnessed {001, 011, 110}:
    # (alpha=1, gamma=1) and (beta=1, gamma=0, alpha=0) = (~alpha, ~gamma)?
    # Wait: 001 has (~alpha, gamma), 011 has (~alpha, gamma), 110 has (alpha, ~gamma).
    # So (~alpha, ~gamma) has 0 witnesses too! Both size-2 gaps cover 1 unresolved row each.
    gaps = u.minimal_gaps(max_size=3, witness_status="witnessed")
    gap_lits = {tuple(g["literals"]) for g in gaps}
    assert (("alpha", True), ("gamma", True)) in gap_lits
    assert (("alpha", False), ("gamma", False)) in gap_lits
    assert all(g["all_witnesses_safe"] for g in gaps)

    # Project onto subset of study properties
    proj = u.project_onto(["alpha", "gamma"], witness_status="witnessed")
    assert {r["pattern"]: (r["target_count"], r["witness_count"]) for r in proj} == {
        "11": (1, 0),
        "00": (1, 0),
    }


def test_ambient_and_secondary_conditional_refutations(tmp_path, monkeypatch):
    """Verify ambient properties and multi-step secondary-property chains are caught."""
    root, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    # Add a secondary property 'aux' and ZFC implication beta => aux, plus conditional ~toy-axiom: aux => ~gamma.
    # Together with beta => aux, under ~toy-axiom every row with beta=1 and gamma=1 (011, 111) is refuted!
    (root / "properties/aux.md").write_text(
        "---\n"
        "name: Aux\n"
        "role: secondary\n"
        "lean: Toy.Aux X\n"
        "forms:\n"
        "  adjective: auxiliary\n"
        "  predicate: is auxiliary\n"
        "  negation: is not auxiliary\n"
        "  plural: are auxiliary\n"
        "  plural_negation: are not auxiliary\n"
        "---\n"
        "Secondary property.\n"
    )
    (root / "theorems/beta-implies-aux.md").write_text(
        "---\n"
        "name: Beta implies aux\n"
        "kind: implication\n"
        "hypotheses: [beta]\n"
        "conclusion: aux\n"
        "status: lean\n"
        "lean: Toy.decl\n"
        "---\n"
        "Proof.\n"
    )
    (root / "theorems/cond-aux-implies-not-gamma.md").write_text(
        "---\n"
        "name: Under not toy axiom, aux implies not gamma\n"
        "kind: implication\n"
        "hypotheses: [aux]\n"
        "conclusion: '~gamma'\n"
        "axioms: ['~toy-axiom']\n"
        "status: lean\n"
        "lean: Toy.decl\n"
        "---\n"
        "Proof.\n"
    )
    c2 = load_content(root)
    m = c2.slices["toy"].sparse.manifest
    m["input_sha256"] = sparse.input_digest(c2)
    (root / "certificates/toy.json").write_text(json.dumps(m))
    c2 = load_content(root)

    refs = sparse.conditional_refutations(c2, c2.slices["toy"])
    # Row 011 (word 6) and 111 (word 7) are now refuted through secondary property aux!
    assert sparse.word("011") in refs
    assert sparse.word("111") in refs

    eng = RowEngine.from_content(c2)
    st = eng.study("toy")
    # 011 was cond_witness_only (under toy-axiom) -> now INDEPENDENT!
    # 111 was unresolved -> now COND_REFUTED_ONLY!
    assert st.independent().patterns() == ["001", "011"]
    assert st.rows("cond_refuted_only").patterns() == ["000", "111"]
    assert st.unresolved().patterns() == ["010"]


def test_adhoc_rust_projection_and_sharp_sat(tmp_path, monkeypatch):
    _, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    eng = RowEngine.from_content(c)

    # Ad-hoc projection onto [alpha, beta, gamma] should match the 6 candidates and find independence!
    proj = eng.project(["alpha", "beta", "gamma"])
    assert proj.num_rows == 6
    assert proj.counts()["independent"] >= 1

    # Exact projected #SAT without materializing
    cnt = eng.count_projected(["alpha", "beta", "gamma"])
    assert cnt["count"] == 6
    cnt_a = eng.count_projected(["alpha", "beta", "gamma"], assumptions=[("alpha", True)])
    assert cnt_a["count"] == 2  # 110, 111 (since alpha => beta)


def test_snapshot_cache_hit_and_invalidation(tmp_path, monkeypatch):
    root, _ = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    cache_file = tmp_path / "cache" / "snapshot.bin"

    eng1 = open_engine(content_dir=root, cache_path=cache_file)
    assert not eng1.cache_hit
    assert cache_file.is_file()

    eng2 = open_engine(content_dir=root, cache_path=cache_file)
    assert eng2.cache_hit
    assert eng2.content_fingerprint == eng1.content_fingerprint
    assert eng2.study("toy").counts() == eng1.study("toy").counts()

    # Modifying any file in content/ invalidates the cache automatically!
    p = root / "problems/toy-prob.md"
    p.write_text(p.read_text() + "\nUpdated note.\n")
    eng3 = open_engine(content_dir=root, cache_path=cache_file)
    assert not eng3.cache_hit
    assert eng3.content_fingerprint != eng1.content_fingerprint


def test_cli_subcommands_and_formats(tmp_path, monkeypatch, capsys):
    root, _ = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    cache_file = tmp_path / "cache" / "snapshot.bin"
    base = ["--content", str(root), "--cache", str(cache_file)]

    assert rows_cli([*base, "summary", "--format", "json"]) == 0
    data = json.loads(capsys.readouterr().out)
    assert len(data) == 1 and data[0]["id"] == "toy" and data[0]["unresolved"] == 2

    assert rows_cli([*base, "marginals", "toy", "--format", "json"]) == 0
    ms = json.loads(capsys.readouterr().out)
    assert len(ms) == 3

    assert rows_cli([*base, "pairs", "toy", "--format", "csv"]) == 0
    assert "prop_a,prop_b" in capsys.readouterr().out

    assert rows_cli([*base, "group-by", "toy", "alpha,gamma", "--format", "md"]) == 0
    assert "| assignment |" in capsys.readouterr().out

    assert rows_cli([*base, "splits", "toy", "--k", "1"]) == 0
    assert "properties" in capsys.readouterr().out

    assert rows_cli([*base, "gaps", "toy", "--max-size", "2"]) == 0
    assert "alpha" in capsys.readouterr().out

    assert rows_cli([*base, "implications", "toy", "--max-premises", "2"]) == 0
    assert "eliminates" in capsys.readouterr().out

    assert rows_cli([*base, "list", "toy", "--status", "independent"]) == 0
    assert "001" in capsys.readouterr().out

    assert rows_cli([*base, "project", "--properties", "alpha,beta,gamma", "--count-only", "--format", "json"]) == 0
    assert json.loads(capsys.readouterr().out)["count"] == 6
