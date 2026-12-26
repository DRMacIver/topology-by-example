"""Synthetic unit and differential tests for the Rust-backed row query engine."""

from __future__ import annotations

from dataclasses import replace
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
    witnesses = []
    for r in range(8):
        res = decide(c, s, r)
        if isinstance(res, Witness) and r == 3:
            witnesses.append({
                "pattern": "".join(str((r >> i) & 1) for i in range(3)),
                "recipe": expr_str(res.expression),
            })
    sparse.write_witnesses_config(
        root / "certificates/toy.json",
        {"format": sparse.WITNESSES_FORMAT, "witnesses": witnesses},
    )

    # Add conditional refutation under ~toy-axiom: ~alpha => beta (forbids alpha=0, beta=0 -> rows 000 and 001).
    # Row 001 is witnessed under toy-axiom -> INDEPENDENT!
    # Row 000 has no witness -> COND_REFUTED_ONLY!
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
            "witnesses": "certificates/toy.json",
            "allow_unresolved": True,
            "conditional_recipes": [
                {"recipe": "s001", "axioms": ["toy-axiom"]},
                {"recipe": "s011", "axioms": ["toy-axiom"]},
            ],
        },
    }
    (root / "slices/toy.md").write_text("---\n" + yaml.safe_dump(metadata) + "---\nStudy.\n")
    return root, load_content(root)


def test_snapshot_packs_only_checked_signs_on_shared_sum_recipes(tmp_path, monkeypatch):
    from topology_by_example import content, rows

    root, _ = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    (root / "spaces/s110/delta.md").write_text("---\nvalue: true\nstatus: proved\n---\nToy.\n")
    expr = "sum(sum(s110, top), s011)"
    sparse.write_witnesses_config(root / "certificates/toy.json", {
        "format": sparse.WITNESSES_FORMAT,
        "witnesses": [
            {"pattern": "110", "recipe": "sum(s110, top)"},
            {"pattern": "010", "recipe": expr},
        ],
    })
    packed = rows._compile_theory(load_content(root))
    signs = {name: (pos, neg) for name, pos, neg in packed["zfc_spaces"]}
    idx = packed["properties"].index
    assert signs[expr] == ([idx("beta")], [idx("alpha"), idx("gamma")])
    assert idx("delta") not in signs["s110"][0]
    # Only beta on s001 is conditional. It must stay out of both ZFC sign lists.
    assert all(idx("beta") not in side for side in signs["s001"])
    assert any(name == "s001" and idx("beta") in neg for _, name, _, neg in packed["cond_spaces"])

    monkeypatch.setattr(content, "BATCH_ROWS", False)
    monkeypatch.setattr(content, "LAZY_ROWS", False)
    assert rows._compile_theory(load_content(root)) == packed


def test_six_way_status_partition_and_presets(tmp_path, monkeypatch):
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
        "pending": 0,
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
    out_list = capsys.readouterr().out
    assert "gamma" in out_list and "s001" in out_list

    assert rows_cli([*base, "list", "toy", "--status", "independent", "--bits", "--nearest"]) == 0
    out_bits = capsys.readouterr().out
    assert "001" in out_bits and "nearest_witness" in out_bits

    assert rows_cli([*base, "project", "--properties", "alpha,beta,gamma", "--count-only", "--format", "json"]) == 0
    assert json.loads(capsys.readouterr().out)["count"] == 6


def test_ergonomic_queries_api_and_cli(tmp_path, monkeypatch, capsys):
    """Exercise all 8 ergonomic query upgrades: dedup/cover/auto gaps, readable list+diff+nearest,
    check/check_all, axioms breakdown, neighbors, witness-targets, generators, pairs --with,
    marginals --hide-forced."""
    root, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    eng = RowEngine.from_content(c)
    st = eng.study("toy")
    u = st.unresolved()  # 010 (beta) and 111 (alpha, beta, gamma)

    # 1. marginals(hide_forced=True) drops beta (forced True across {010, 111}).
    ms_all = u.marginals()
    ms_free = u.marginals(hide_forced=True)
    assert [m["property"] for m in ms_all] == ["alpha", "beta", "gamma"]
    assert [m["property"] for m in ms_free] == ["alpha", "gamma"]

    # 2. pairs(with_props=...) filters to pairs touching at least one listed property.
    ps_with_alpha = u.pairs(with_props=["alpha"])
    assert len(ps_with_alpha) == 2
    assert all("alpha" in (p["prop_a"], p["prop_b"]) for p in ps_with_alpha)

    # 3. minimal_gaps: dedup, greedy cover, and auto_size.
    # On unresolved {010, 111} vs witnessed {001, 011, 110}:
    # (~alpha, ~gamma) hits {010}; (alpha, gamma) hits {111}.
    gaps_cover = u.minimal_gaps(max_size=2, dedup=True, cover=True)
    assert len(gaps_cover) == 2
    assert gaps_cover[0]["marginal_count"] == 1
    assert gaps_cover[1]["cumulative_count"] == 2
    assert gaps_cover[1]["cumulative_frac"] == pytest.approx(1.0)
    # auto_size steps from max_size=1 (no size-1 gap) up to size 2.
    gaps_empty = u.minimal_gaps(max_size=1, auto_size=False)
    assert gaps_empty == []
    gaps_auto, eff_size, _ = u._minimal_gaps_meta(max_size=1, auto_size=True)
    assert eff_size == 2 and len(gaps_auto) == 2

    # 4. list_rows with true_props, diff_props, and nearest_status.
    listed = u.list_rows(nearest_status="zfc_witness")  # ZFC witness is 110 (alpha, beta)
    by_pat = {r["pattern"]: r for r in listed}
    assert by_pat["010"]["true_props"] == ["beta"]
    assert by_pat["111"]["true_props"] == ["alpha", "beta", "gamma"]
    # beta is forced True across {010, 111}, so diff_props omits beta!
    assert by_pat["010"]["diff_props"] == [("alpha", False), ("gamma", False)]
    assert by_pat["111"]["diff_props"] == [("alpha", True), ("gamma", True)]
    # Both 010 and 111 are Hamming distance 1 from ZFC witness 110!
    assert by_pat["010"]["nearest_witness_dist"] == 1
    assert by_pat["010"]["nearest_witness_flips"] == [("alpha", False)]
    assert by_pat["111"]["nearest_witness_dist"] == 1
    assert by_pat["111"]["nearest_witness_flips"] == [("gamma", True)]

    # 5. check() and check_all() what-if analysis.
    chk_safe = st.check("alpha & gamma")
    assert chk_safe["zfc_safe"] is True
    assert chk_safe["all_witnesses_safe"] is True
    assert chk_safe["counts"]["unresolved"] == 1
    assert chk_safe["unresolved_frac"] == pytest.approx(0.5)
    assert chk_safe["zfc_counterexamples"] == []

    chk_unsafe = st.check("alpha & beta")
    assert chk_unsafe["zfc_safe"] is False
    assert chk_unsafe["counts"]["zfc_witness"] == 1
    assert len(chk_unsafe["zfc_counterexamples"]) == 1

    all_chk = eng.check_all("alpha & gamma")
    assert len(all_chk) == 1 and all_chk[0]["study"] == "toy"

    # 6. axioms() exact per-context breakdown.
    ax = st.axioms()
    by_ax = {tuple(a["axioms"]): a for a in ax}
    assert by_ax[("toy-axiom",)]["witness_total"] == 2
    assert by_ax[("toy-axiom",)]["witness_only"] == 1
    assert by_ax[("toy-axiom",)]["witness_independent"] == 1
    assert by_ax[("toy-axiom",)]["witness_exclusive"] == 2
    assert by_ax[("~toy-axiom",)]["refute_total"] == 2
    assert by_ax[("~toy-axiom",)]["refute_only"] == 1
    assert by_ax[("~toy-axiom",)]["refute_independent"] == 1
    assert by_ax[("~toy-axiom",)]["refute_exclusive"] == 2

    # 7. neighbors() Hamming frontier & 1-flips.
    nb = u.neighbors(ref_status="zfc_witness", max_dist=1)
    assert nb["total_target"] == 2
    assert nb["within_max_dist"] == 2
    assert nb["distance_histogram"] == [(1, 2)]
    flip_keys = {(f["property"], f["target_value"]) for f in nb["by_flip"]}
    assert flip_keys == {("alpha", False), ("gamma", True)}

    # 8. witness_targets() and generators().
    wt = u.witness_targets(max_gap_size=2, cover=True)
    assert len(wt) == 2
    assert wt[-1]["cumulative_gaps_closed"] == wt[-1]["total_gaps"] == 2

    # Bitwise AND over {010, 111} + base {110}:
    # 111 AND 110 = 110 (already in base), 010 is meet-irreducible, 111 is meet-irreducible.
    gen = u.generators(base_status="zfc_witness", op="and", cover=True)
    assert gen["irreducible_count"] == 2
    assert gen["rows"][-1]["cumulative_unlock"] == 2

    # CLI smoke tests for all new subcommands & flags.
    cache_file = tmp_path / "cache" / "snapshot.bin"
    base = ["--content", str(root), "--cache", str(cache_file)]

    assert rows_cli([*base, "marginals", "toy", "--hide-forced"]) == 0
    out = capsys.readouterr().out
    assert "1 forced: beta" in out and "beta" in out.splitlines()[0]

    assert rows_cli([*base, "pairs", "toy", "--with", "alpha", "--top", "1"]) == 0
    assert "showing 1 of 2 pairs" in capsys.readouterr().out

    assert rows_cli([*base, "gaps", "toy", "--max-size", "1"]) == 0
    assert "Try --max-size 2 (or --auto)" in capsys.readouterr().out

    assert rows_cli([*base, "gaps", "toy", "--max-size", "1", "--auto", "--cover"]) == 0
    out_auto = capsys.readouterr().out
    assert "auto-increased" in out_auto and "cum%" in out_auto

    assert rows_cli([*base, "check", "toy", "alpha & beta"]) == 0
    assert "ZFC counterexamples:" in capsys.readouterr().out

    assert rows_cli([*base, "check", "--all", "alpha & gamma", "--format", "json"]) == 0
    assert json.loads(capsys.readouterr().out)[0]["zfc_safe"] is True

    assert rows_cli([*base, "axioms", "toy"]) == 0
    assert "toy-axiom" in capsys.readouterr().out

    assert rows_cli([*base, "neighbors", "toy"]) == 0
    assert "Min-distance histogram: d=1: 2" in capsys.readouterr().out

    assert rows_cli([*base, "witness-targets", "toy", "--diff"]) == 0
    assert "d_wit" in capsys.readouterr().out

    assert rows_cli([*base, "generators", "toy", "--diff"]) == 0
    assert "Bitwise AND closure" in capsys.readouterr().out

    # 9. pockets (single-study + --all), pairs --sort min_cell, list --diff newly-forced, check open_pr.
    pks = u.pockets(max_size=2, max_rows=5)
    assert len(pks) >= 1
    assert pks[0]["target_count"] == 1
    assert len(pks[0]["new_forced"]) >= 2  # removing 010 or 111 leaves 1 row, forcing both alpha and gamma!

    pks_all, pks_total = eng.pockets_all(max_size=2, max_rows=5)
    assert pks_total == len(pks_all) and len(pks_all) >= 1
    assert pks_all[0]["study"] == "toy"

    ps_min = u.pairs(sort="min_cell", max_cell_count=1)
    assert all(0 < p["min_nonzero_count"] <= 1 for p in ps_min)

    assert rows_cli([*base, "pockets", "toy", "--max-rows", "5"]) == 0
    assert "+vars" in capsys.readouterr().out

    assert rows_cli([*base, "pockets", "--all", "--exclude-open-problems", "--max-rows", "5"]) == 0
    # Excluding open_problem leaves only 1 unresolved row (010), so 0 pockets remain.
    assert "No simplifying pockets" in capsys.readouterr().out

    assert rows_cli([*base, "pairs", "toy", "--sort", "min_cell", "--max-cell-count", "1"]) == 0
    assert "mcell" in capsys.readouterr().out

    assert rows_cli([*base, "list", "toy", "--where", "alpha", "--diff"]) == 0
    out_nf = capsys.readouterr().out
    assert "Newly forced" in out_nf and "baseline forced" in out_nf

    assert rows_cli([*base, "check", "toy", "beta & gamma"]) == 0
    assert "open_pr" in capsys.readouterr().out


def test_discover_near_misses_and_eval_synthetic(tmp_path, monkeypatch, capsys):
    """Exercise Rust parallel `discover`, `near_misses`, and `eval_recipe` (API + CLI + timeout)."""
    from topology_by_example.rows import open_query_engine

    def write(path: Path, text: str) -> None:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")

    root, c = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    # Add a space s002 that has beta=True, alpha=False, gamma=UNKNOWN (1-fact near-miss for 010!)
    write(
        root / "spaces/s002/index.md",
        "---\nname: S002\nconstruction: base\nlean:\n  type: S002\n  module: Toy\n---\nSpace 2.\n",
    )
    write(root / "spaces/s002/alpha.md", "---\nvalue: false\nstatus: lean\nlean: Toy.h_s002_na\n---\nNo.\n")
    write(root / "spaces/s002/beta.md", "---\nvalue: true\nstatus: lean\nlean: Toy.h_s002_b\n---\nYes.\n")
    # Add a space s003 that completely realizes 010 (alpha=F, beta=T, gamma=F) so `discover` finds it!
    write(
        root / "spaces/s003/index.md",
        "---\nname: S003\nconstruction: base\nlean:\n  type: S003\n  module: Toy\n---\nSpace 3.\n",
    )
    write(root / "spaces/s003/alpha.md", "---\nvalue: false\nstatus: lean\nlean: Toy.h_s003_na\n---\nNo.\n")
    write(root / "spaces/s003/beta.md", "---\nvalue: true\nstatus: lean\nlean: Toy.h_s003_b\n---\nYes.\n")
    write(root / "spaces/s003/gamma.md", "---\nvalue: false\nstatus: lean\nlean: Toy.h_s003_ng\n---\nNo.\n")

    c2 = load_content(root)
    eng = RowEngine.from_content(c2)
    qe = open_query_engine(content_dir=root, use_cache=False)
    st = eng.study("toy")
    u = st.unresolved()  # 010 and 111

    # 1. discover finds s003 for unresolved row 010 cleanly within timeout.
    disc = u.discover(qe, timeout_ms=2000, backward_limit=4)
    assert disc["study"] == "toy"
    assert disc["timed_out"] is False
    hits = {h["pattern"]: h for h in disc["hits"]}
    assert "010" in hits and hits["010"]["recipe"] == "s003" and hits["010"]["source"] == "named"

    # 2. near_misses finds s002 as a 1-fact near-miss for 010 (missing ~gamma),
    # and reports flip_status='cond_witness_only' with raw_unknown_count=1.
    nm = u.near_misses(qe, max_unknown=1, timeout_ms=2000)
    assert nm["study"] == "toy" and nm["timed_out"] is False
    obligs = {(o["recipe"], tuple(o["missing_facts"])): o for o in nm["obligations"]}
    assert ("s002", ("~gamma",)) in obligs
    assert obligs[("s002", ("~gamma",))]["unlock_count"] == 1
    assert obligs[("s002", ("~gamma",))]["flip_status"] == "cond_witness_only"
    assert obligs[("s002", ("~gamma",))]["raw_unknown_count"] == 1

    # 2b. near_misses with include_binary=True finds sum(s001, s003) as a 1-fact binary near-miss for 010 (missing beta).
    nm_bin = u.near_misses(qe, max_unknown=1, include_binary=True, binary_seed_limit=10, timeout_ms=2000)
    assert nm_bin["timed_out"] is False
    assert nm_bin["binary_seeds"] >= 1 and nm_bin["binary_evaluated"] >= 1
    bin_obligs = {(o["recipe"], tuple(o["missing_facts"])): o for o in nm_bin["obligations"]}
    assert ("sum(s001, s003)", ("beta",)) in bin_obligs
    assert bin_obligs[("sum(s001, s003)", ("beta",))]["raw_unknown_count"] == 1
    assert nm_bin["binary_seed_pool"] >= nm_bin["binary_seeds"]
    # Binary recipes are added to the other candidates and never replace one of them.
    for constructions in (False, True):
        without, with_binary = (
            {(m["pattern"], m["recipe"])
             for m in u.near_misses(qe, max_unknown=2, per_row_limit=0, include_constructions=constructions,
                                    include_binary=binary, timeout_ms=10000)["row_matches"]}
            for binary in (False, True)
        )
        assert without <= with_binary

    # 3. eval_recipe reports exact status, nearest target diff, and 2^k completions for incomplete recipes.
    ev_hit = st.eval_recipe(qe, "s003")
    assert ev_hit["complete"] is True
    assert ev_hit["hits_selection"] is True
    assert ev_hit["study_status"] == "unresolved"
    assert ev_hit["completions"] == []

    ev_inc = st.eval_recipe(qe, "s002")
    assert ev_inc["complete"] is False
    assert ev_inc["unknown_props"] == ["gamma"]
    assert ev_inc["nearest_target_dist"] == 1
    comp_map = {tuple(c["assignment"]): c["status"] for c in ev_inc["completions"]}
    assert comp_map[(("gamma", False),)] == "unresolved"
    assert comp_map[(("gamma", True),)] == "cond_witness_only"

    # 4. CLI smoke tests for discover, near-misses, eval, and --sweep-axioms.
    cache_file = tmp_path / "cache" / "snapshot.bin"
    base = ["--content", str(root), "--cache", str(cache_file)]

    assert rows_cli([*base, "discover", "toy", "--timeout-ms", "2000", "--format", "json"]) == 0
    disc_json = json.loads(capsys.readouterr().out)
    assert any(h["recipe"] == "s003" for h in disc_json["hits"])

    assert rows_cli([*base, "discover", "toy", "--sweep-axioms", "--timeout-ms", "1000", "--sweep-timeout-ms", "3000"]) == 0
    capsys.readouterr()

    assert rows_cli([*base, "near-misses", "--all", "--max-unknown", "1", "--per-study", "5", "--timeout-ms", "2000"]) == 0
    out_nm = capsys.readouterr().out
    assert "s002" in out_nm and "~gamma" in out_nm and "cond_witness_only" in out_nm

    assert rows_cli([*base, "near-misses", "toy", "--max-unknown", "1", "--include-binary", "--binary-seed-limit", "10", "--binary-operators", "all", "--timeout-ms", "2000"]) == 0
    out_nm_bin = capsys.readouterr().out
    assert "sum(s001, s003)" in out_nm_bin and "binary pairs" in out_nm_bin

    # Transfer-theorem gap aggregation (Python API + CLI subcommand + --axioms / --sweep-axioms).
    nm_tg = st.unresolved().near_misses(
        qe, max_unknown=1, include_binary=True, binary_seed_limit=10, binary_operators=["all"], timeout_ms=2000
    )
    assert any(g["operator"] == "sum" and g["missing_facts"] == ["beta"] for g in nm_tg["transfer_gaps"])
    nm_ax = st.unresolved().near_misses(qe, max_unknown=1, axioms=["toy-axiom"], timeout_ms=2000)
    assert nm_ax["timed_out"] is False
    assert rows_cli([*base, "transfer-gaps", "toy", "--max-unknown", "1", "--binary-seed-limit", "10", "--timeout-ms", "2000"]) == 0
    out_tg = capsys.readouterr().out
    assert "sum" in out_tg and "beta" in out_tg
    assert rows_cli([*base, "near-misses", "toy", "--max-unknown", "1", "--sweep-axioms", "--timeout-ms", "1000", "--sweep-timeout-ms", "3000"]) == 0
    capsys.readouterr()

    assert rows_cli([*base, "eval", "toy", "s002"]) == 0
    out_ev = capsys.readouterr().out
    assert "incomplete" in out_ev and "Candidate completions" in out_ev and "cond_witness_only" in out_ev

    # 5. --axioms ... --apply does not record an example that holds in ZFC as a conditional one.
    slice_md = root / "slices/toy.md"
    before = slice_md.read_text(encoding="utf-8")
    assert rows_cli([*base, "discover", "toy", "--axioms", "toy-axiom", "--apply", "--format", "json"]) == 0
    applied = json.loads(capsys.readouterr().out)
    assert applied["applied"] == {"toy": 0}
    assert any("s003" in note and "holds in ZFC" in note for note in applied["rejected"]["toy"])
    assert slice_md.read_text(encoding="utf-8") == before

    # ... nor does a sweep, which also says on standard error when its limits cut it short.
    sweep = [*base, "discover", "toy", "--sweep-axioms", "--apply", "--format", "json"]
    assert rows_cli(sweep) == 0
    swept = json.loads(capsys.readouterr().out)
    assert swept["applied"] == {"toy": 0}
    assert slice_md.read_text(encoding="utf-8") == before
    assert rows_cli([*sweep, "--sweep-timeout-ms", "1"]) == 0
    assert "sweep cut short" in capsys.readouterr().err


def _add_axiom_and_order_cases(root: Path) -> None:
    """Three spaces that differ from row 010 only by an unknown gamma, needing no axiom, the toy axiom
    (for alpha) and the strong axiom (to exist), and two operators with a law for one order each."""
    from study_fixtures import TOY_AXIOM

    def write(name: str, *lines: str) -> None:
        path = root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text("\n".join(["---", *lines, "---", "Toy.", ""]), encoding="utf-8")

    lean = ["status: lean", "lean: Toy.decl"]
    (root / "axioms/strong-axiom.md").write_text(TOY_AXIOM.replace("Toy axiom", "Strong axiom"), encoding="utf-8")
    write("theorems/strong-implies-toy.md", "name: Strong implies toy", "kind: general", *lean,
          "axiom_implication: {hypothesis: strong-axiom, conclusion: toy-axiom}")
    for sid, extra in (("s002", []), ("s000", []), ("s005", ["requires: [strong-axiom]"])):
        write(f"spaces/{sid}/index.md", f"name: {sid}", "construction: base", *extra, "lean: {type: Toy, module: Toy}")
        write(f"spaces/{sid}/beta.md", "value: true", *lean)
        write(f"spaces/{sid}/alpha.md", "value: false", *lean)
    write("spaces/s000/alpha.md", "value: independent", "cases:",
          "  - {axioms: [toy-axiom], value: false, status: lean, lean: Toy.decl}",
          "  - {axioms: [~toy-axiom], value: true, status: lean, lean: Toy.decl}")
    for op, x, y in (("left", "arg1", "arg2"), ("right", "arg2", "arg1")):
        write(f"operators/{op}.md", f"name: {op}", "arity: 2", 'lean: "{arg1} × {arg2}"')
        for p in ("alpha", "gamma"):
            write(f"theorems/{op}-{p}.md", f"name: {op} {p}", "kind: transfer", f"operator: {op}", "clauses:",
                  f"  - [{x}.alpha, ~{x}.beta, ~{y}.alpha, ~result.{p}]", *lean)


def test_near_misses_name_the_axioms_they_need(tmp_path, monkeypatch, capsys):
    from topology_by_example.rows import open_query_engine

    root, _ = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    _add_axiom_and_order_cases(root)
    qe = open_query_engine(content_dir=root, use_cache=False)
    u = RowEngine.from_content(load_content(root)).study("toy").unresolved()

    def named(axioms, **kw):
        rep = u.near_misses(qe, max_unknown=1, axioms=axioms, timeout_ms=20000, **kw)
        assert rep["timed_out"] is False
        return rep, {m["recipe"]: m["requires"] for m in rep["row_matches"] if m["pattern"] == "010"}

    # Not all active axioms are named, nor only those that the space needs to exist.
    assert named(None)[1] == {"s002": []}
    assert named(["toy-axiom"])[1] == {"s002": [], "s000": ["toy-axiom"]}
    for active in (["strong-axiom"], ["strong-axiom", "toy-axiom"]):
        assert named(active)[1] == {"s002": [], "s000": ["toy-axiom"], "s005": ["strong-axiom"]}
    with pytest.raises(ValueError, match="contradictory"):
        named(["strong-axiom", "~toy-axiom"])

    # Both orders of a pair are tried, and a recipe is in the order that its law needs. The gaps have
    # every operator although `left` and `right` give the same facts, and s002 stands for s000, whose
    # facts are the same but need an axiom.
    every = dict(include_binary=True, binary_seed_limit=0, binary_operators=["all"])
    rep = named(["strong-axiom"], per_row_limit=0, **every)[0]
    gaps = {(g["operator"], *g["requires"]): g for g in rep["transfer_gaps"] if g["operator"] != "sum"}
    assert set(gaps) == {("left",), ("right",), ("left", "strong-axiom"), ("right", "strong-axiom")}
    for (op, *req), g in gaps.items():
        for recipe in g["sample_recipes"]:
            x, y = re.fullmatch(rf"{op}\((\w+), (\w+)\)", recipe).groups()
            assert (x if op == "left" else y) == ("s005" if req else "s002")
    assert all(g["missing_facts"] == ["beta"] and g["patterns"] == ["010"] for g in gaps.values())
    assert named(["strong-axiom"], per_row_limit=1, **every)[0]["transfer_gaps"] == rep["transfer_gaps"]
    with pytest.raises(ValueError, match="unknown or non-Lean binary operator `nope`"):
        named(None, include_binary=True, binary_operators=["all", "nope"])

    base = ["--content", str(root), "--cache", str(tmp_path / "cache/snapshot.bin")]
    assert rows_cli([*base, "transfer-gaps", "toy", "--axioms", "toy-axiom", "--timeout-ms", "20000"]) == 0
    out = capsys.readouterr()
    assert "open cases, not a law" in out.out and "note:" not in out.err
    # (one row for each gap although the sweep meets it under several axioms)
    assert rows_cli([*base, "transfer-gaps", "toy", "--sweep-axioms", "--timeout-ms", "20000",
                     "--sweep-timeout-ms", "0", "--format", "csv"]) == 0
    rows = [r.split(",") for r in capsys.readouterr().out.splitlines()]
    assert sorted(r[6] for r in rows if r[4] == "left") == ["", "strong-axiom"]
    # A sweep that its limits cut short says so, whether or not it found anything.
    assert rows_cli([*base, "near-misses", "toy", "--sweep-axioms", "--sweep-timeout-ms", "1"]) == 0
    assert "sweep cut short" in capsys.readouterr().err
    for axioms, message in (("nope", "unknown axiom"), ("strong-axiom,~toy-axiom", "contradict each other")):
        with pytest.raises(SystemExit):
            rows_cli([*base, "near-misses", "toy", "--axioms", axioms])
        assert message in capsys.readouterr().err


def test_ambient_aware_where_and_check_all(tmp_path, monkeypatch):
    """Ambient properties evaluate as True in where/check and allow check_all to match studies."""
    root, _ = _build_synthetic_sparse_content(tmp_path, monkeypatch)
    # Add an ambient property 'amb' to the toy slice (beta => amb or simply an ambient property).
    (root / "properties/amb.md").write_text(
        "---\n"
        "name: Ambient\n"
        "role: secondary\n"
        "lean: Toy.Amb X\n"
        "forms:\n"
        "  adjective: ambient\n"
        "  predicate: is ambient\n"
        "  negation: is not ambient\n"
        "  plural: are ambient\n"
        "  plural_negation: are not ambient\n"
        "---\n"
        "Ambient property.\n"
    )
    for sp_dir in (root / "spaces").iterdir():
        if sp_dir.is_dir():
            (sp_dir / "amb.md").write_text("---\nvalue: true\nstatus: lean\nlean: Toy.decl\n---\nYes.\n")
    slice_path = root / "slices/toy.md"
    raw = slice_path.read_text()
    meta_str, body = raw.split("---", 2)[1:]
    meta = yaml.safe_load(meta_str)
    meta["ambient"] = ["amb"]
    slice_path.write_text("---\n" + yaml.safe_dump(meta) + "---" + body)

    eng = RowEngine.from_content(load_content(root))
    st = eng.study("toy")
    assert st.candidates().where("amb & alpha & gamma").patterns() == ["111"]
    assert st.candidates().where("~amb").patterns() == []
    # check_all matches studies where every referenced prop is in properties U ambient
    # (and at least one is a study property).
    hits = eng.check_all("amb & alpha & gamma")
    assert [h["study"] for h in hits] == ["toy"]
    assert hits[0]["counts"]["unresolved"] == 1
    # Purely ambient-only queries do not trivially match.
    with pytest.raises(ValueError, match="no canonical study"):
        eng.check_all("amb")

