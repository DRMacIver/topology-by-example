"""Tests for lean_index, textbook_import, neighborhood, sharpness, mine_conjectures, and field_guides."""

from __future__ import annotations

from dataclasses import replace
from pathlib import Path

import pytest
import yaml

from topology_by_example.content import load_content
from topology_by_example.lean_index import (
    ConceptRegistry,
    LeanIndex,
    harvest_implications,
    module_digest,
    parse_lean_file,
    search_decls,
)
from topology_by_example.mine_conjectures import (
    mine_implication_conjectures,
)
from topology_by_example.neighborhood import (
    cross_join_target,
    find_nearest_spaces,
    parse_implication_text,
    parse_transfer_text,
    what_if_implication,
    what_if_transfer,
)
from topology_by_example.sharpness import (
    analyze_sharpness,
    check_external_implication_sharpness,
)
from topology_by_example.textbook_import import (
    audit_textbook,
    check_manifest,
    list_textbooks,
    scaffold_textbook,
)

FIXTURE = Path(__file__).parent / "fixtures" / "content"


@pytest.fixture
def toy_content():
    """Synthetic 3-property content with Lean-status spaces and theorems."""
    c = load_content(FIXTURE)
    # Give properties clean Lean expressions for harvesting/bridging tests
    for pid, pred in (("alpha", "AlphaSpace X"), ("beta", "BetaSpace X"), ("gamma", "GammaSpace X")):
        if pid in c.properties:
            c.properties[pid] = replace(c.properties[pid], lean=pred)
    for sp in c.spaces.values():
        for pid, val in list(sp.values.items()):
            if val.value in ("true", "false"):
                sp.values[pid] = replace(val, status="lean")
    for tid, thm in list(c.theorems.items()):
        c.theorems[tid] = replace(thm, status="lean")
    return c


# ---------------------------------------------------------------------------
# 1. lean_index tests
# ---------------------------------------------------------------------------

SAMPLE_LEAN = """/-
Copyright (c) 2026 David R. MacIver.
-/
/-!
# Sample topology module

First paragraph of module documentation.
-/

namespace SampleNS

variable {X : Type u} [TopologicalSpace X]

/-- Alpha and gamma imply beta. -/
theorem alpha_gamma_beta [AlphaSpace X] [GammaSpace X] : BetaSpace X := by
  exact sorry

/-- Gamma implies alpha (novel in fixture). -/
theorem gamma_implies_alpha [GammaSpace X] : AlphaSpace X := by
  trivial

/-- Concrete space theorem must NOT be harvested as a universal implication. -/
theorem concrete_real_gamma : GammaSpace ConcreteReal := by
  trivial

private lemma helper_pinned (Y : Type) [TopologicalSpace Y] : BetaSpace Y := by
  trivial

end SampleNS
"""


def test_local_omit_filters_only_the_next_declaration(tmp_path):
    path = tmp_path / "Example.lean"
    path.write_text("""variable [Alpha X] [Beta X] [Gamma X]
omit [Beta X] in
/-- A weaker hypothesis suffices here. -/
theorem first : Delta X := by sorry
theorem second : Delta X := by sorry
""")
    first, second = parse_lean_file(path, lean_root=tmp_path).decls
    assert first.context_variables == ("[Alpha X] [Gamma X]",)
    assert second.context_variables == ("[Alpha X] [Beta X] [Gamma X]",)


def test_parse_lean_file_closes_part_of_a_compound_namespace(tmp_path):
    path = tmp_path / "Example.lean"
    path.write_text("namespace A.B.C\n\ntheorem one : True := trivial\n\nend C\n\nnamespace D\n\n"
                    "theorem two : True := trivial\n\nend D\n\nend A.B\n\ntheorem three : True := trivial\n")
    assert [d.name for d in parse_lean_file(path, lean_root=tmp_path).decls] == ["A.B.C.one", "A.B.D.two", "three"]


def test_parse_lean_file_extracts_signatures_scopes_and_flags(tmp_path):
    lean_root = tmp_path / "lean"
    mod_file = lean_root / "TopologyByExample" / "Theorems" / "Sample.lean"
    mod_file.parent.mkdir(parents=True)
    mod_file.write_text(SAMPLE_LEAN, encoding="utf-8")

    entry = parse_lean_file(mod_file, lean_root=lean_root, repo_root=tmp_path)
    assert entry.tier == "canonical"
    assert entry.module == "TopologyByExample.Theorems.Sample"
    assert "Sample topology module" in entry.module_doc
    by_short = {d.short_name: d for d in entry.decls}
    assert set(by_short) == {"alpha_gamma_beta", "gamma_implies_alpha", "concrete_real_gamma", "helper_pinned"}

    d1 = by_short["alpha_gamma_beta"]
    assert d1.name == "SampleNS.alpha_gamma_beta"
    assert d1.has_sorry is True
    assert d1.pinned_type0 is False
    assert d1.conclusion_text == "BetaSpace X"
    assert "AlphaSpace X" in d1.hypotheses_text
    assert "{X : Type u} [TopologicalSpace X]" in " ".join(d1.context_variables)
    assert "Alpha and gamma imply beta" in d1.docstring

    d_priv = by_short["helper_pinned"]
    assert d_priv.visibility == "private"
    assert d_priv.pinned_type0 is True
    assert d_priv.has_sorry is False


def test_lean_index_cache_search_digest_and_harvest(tmp_path, toy_content):
    lean_root = tmp_path / "lean"
    mod_file = lean_root / "TopologyByExample" / "Theorems" / "Sample.lean"
    mod_file.parent.mkdir(parents=True)
    mod_file.write_text(SAMPLE_LEAN, encoding="utf-8")

    cache = tmp_path / "cache.json"
    idx1 = LeanIndex.build(lean_root=lean_root, repo_root=tmp_path, cache_path=cache)
    assert cache.is_file()
    idx2 = LeanIndex.build(lean_root=lean_root, repo_root=tmp_path, cache_path=cache)
    assert idx1.stats()["declarations"] == idx2.stats()["declarations"] == 4

    registry = ConceptRegistry.load(content=toy_content, lean_root=lean_root)
    assert any(e.id == "beta" for e in registry.resolve("BetaSpace"))

    hits = search_decls(idx2, registry=registry, concludes=["beta"], exclude_private=True)
    assert [h.short_name for h in hits] == ["alpha_gamma_beta"]

    dig = module_digest(idx2, "TopologyByExample.Theorems.Sample")
    assert "SampleNS.gamma_implies_alpha" in dig
    assert "helper_pinned" not in dig  # private excluded by default
    assert "trivial" not in dig  # proof bodies stripped

    # Harvest: fixture already has alpha => beta, so alpha_gamma_beta is entailed,
    # gamma_implies_alpha is novel, and concrete_real_gamma is ignored!
    novel = harvest_implications(idx2, content=toy_content, registry=registry, only_novel=True)
    assert [h.decl_name for h in novel] == ["SampleNS.gamma_implies_alpha"]
    assert novel[0].clause_str() == "gamma => alpha"

    all_h = harvest_implications(idx2, content=toy_content, registry=registry, only_novel=False)
    names = {h.decl_name: h.already_entailed for h in all_h}
    assert names == {
        "SampleNS.alpha_gamma_beta": True,
        "SampleNS.gamma_implies_alpha": False,
    }


def test_harvest_reads_axiom_hypotheses_and_private_lemmas(tmp_path, toy_content):
    from topology_by_example.content import Axiom

    toy_content.axioms["ch"] = Axiom("ch", "CH", None, "", "", tmp_path / "ch.md",
                                     lean="Cardinal.continuum.{0} = Cardinal.aleph 1")
    lean_root = tmp_path / "lean"
    mod_file = lean_root / "TopologyByExample" / "Theorems" / "Conditional.lean"
    mod_file.parent.mkdir(parents=True)
    mod_file.write_text("""theorem under_ch {X : Type} [TopologicalSpace X] [BetaSpace X] (h : 𝔠 = ℵ₁) :
    GammaSpace X := by trivial
private theorem under_not_ch {X : Type} [TopologicalSpace X] [BetaSpace X] (h : 𝔠 ≠ ℵ₁) :
    AlphaSpace X := by trivial
theorem unknown_hypothesis {X : Type} [TopologicalSpace X] [BetaSpace X] (h : 𝔠 = ℵ₂) :
    AlphaSpace X := by trivial
""", encoding="utf-8")
    index = LeanIndex.build(lean_root=lean_root, repo_root=tmp_path, cache_path=tmp_path / "cache.json")
    registry = ConceptRegistry.load(content=toy_content, lean_root=lean_root)
    found = harvest_implications(index, content=toy_content, registry=registry, include_private=True)
    assert {(h.clause_str(), h.visibility) for h in found} == {
        ("[ch] beta => gamma", "public"), ("[~ch] beta => alpha", "private")}


def test_harvest_operator_laws(tmp_path, toy_content):
    from topology_by_example.lean_index import harvest_operator_laws

    lean_root = tmp_path / "lean"
    mod_file = lean_root / "TopologyByExample" / "Theorems" / "Laws.lean"
    mod_file.parent.mkdir(parents=True)
    mod_file.write_text("""variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
theorem known [AlphaSpace X] [AlphaSpace Y] : AlphaSpace (X ⊕ Y) := by trivial
theorem one_sided [AlphaSpace X] : GammaSpace (X ⊕ Y) := by trivial
theorem concrete [AlphaSpace X] : GammaSpace (X ⊕ Unit × Unit) := by trivial
""", encoding="utf-8")
    index = LeanIndex.build(lean_root=lean_root, repo_root=tmp_path, cache_path=tmp_path / "cache.json")
    registry = ConceptRegistry.load(content=toy_content, lean_root=lean_root)
    laws = harvest_operator_laws(index, content=toy_content, registry=registry)
    assert [(r["hypotheses"], r["conclusion"]) for r in laws] == [([["alpha", True, 1]], ["gamma", True])]


# ---------------------------------------------------------------------------
# 2. textbook_import tests
# ---------------------------------------------------------------------------

RAW_TEXTBOOK_LEAN = """
namespace RawBook

class IsAlpha (X : Type u) [TopologicalSpace X] : Prop where
  ok : True

/-- Raw theorem using canonical predicates directly. -/
theorem gamma_not_alpha {X : Type u} [TopologicalSpace X] [GammaSpace X] : ¬ AlphaSpace X := by
  sorry

theorem pinned_example (X : Type) [TopologicalSpace X] : True := trivial

end RawBook
"""


def test_textbook_audit_scaffold_and_manifest_check(tmp_path, toy_content):
    raw_dir = tmp_path / "raw_book"
    raw_dir.mkdir()
    (raw_dir / "Ch1.lean").write_text(RAW_TEXTBOOK_LEAN, encoding="utf-8")

    registry = ConceptRegistry.load(content=toy_content, lean_root=tmp_path / "lean")
    rep = audit_textbook(raw_dir, content=toy_content, registry=registry)
    assert rep.files == 1
    assert len(rep.sorry_or_axiom) == 1
    assert rep.sorry_or_axiom[0]["name"] == "RawBook.gamma_not_alpha"
    assert rep.pinned_type0_count >= 1
    assert any(b.raw_decl == "RawBook.IsAlpha" and b.canonical_id == "alpha" for b in rep.bridge_suggestions)
    assert any(h["clause"] == "gamma => ~alpha" for h in rep.novel_harvestable_implications)

    lean_root = tmp_path / "lean"
    info = scaffold_textbook(
        "toy-book",
        name="Toy Topology Book",
        lean_root=lean_root,
        suggestions=rep.bridge_suggestions,
    )
    manifest_path = Path(info["manifest"])
    assert manifest_path.is_file()
    bridge = Path(info["bridge"])
    assert bridge.is_file()
    bridge.write_text("-- Work in progress\n")
    scaffold_textbook("toy-book", name="Toy Topology Book", lean_root=lean_root,
                      suggestions=rep.bridge_suggestions, overwrite=True)
    assert bridge.read_text() == "-- Work in progress\n"
    assert 'name = "ToyBook"' in info["lakefile_stanza"]
    assert "lean/Textbooks/lakefile.toml" in info["lakefile_stanza"]

    # Manifest validates cleanly against toy_content
    assert check_manifest(manifest_path, content=toy_content) == []

    # Marking a bridge proved without declaring it in Bridge.lean must be caught
    mdata = yaml.safe_load(manifest_path.read_text(encoding="utf-8"))
    mdata["bridges"][0]["status"] = "proved"
    manifest_path.write_text(yaml.safe_dump(mdata), encoding="utf-8")
    errs = check_manifest(manifest_path, content=toy_content)
    assert any("not found in Bridge.lean" in e for e in errs)

    books = list_textbooks(lean_root)
    assert len(books) == 1
    assert books[0]["book"] == "ToyBook"


def test_bundled_textbook_bridge_expands_hypotheses_soundly(tmp_path, toy_content):
    """A textbook predicate with `bundles: [gamma]` expands hypotheses to both properties."""
    lean_root = tmp_path / "lean"
    book_dir = lean_root / "Textbooks" / "ToyBook"
    book_dir.mkdir(parents=True)
    (book_dir / "manifest.yaml").write_text(
        yaml.safe_dump(
            {
                "id": "toybook",
                "name": "Toy Book",
                "lean_lib": "ToyBook",
                "tier": "textbook",
                "bridges": [
                    {
                        "canonical": "beta",
                        "kind": "property",
                        "raw_lean": "ToyBook.IsBundledBeta",
                        "bundles": ["gamma"],
                        "status": "pending",
                    },
                    {
                        "canonical": "alpha",
                        "kind": "property",
                        "raw_lean": "ToyBook.IsNonemptyAlpha",
                        "extra_conditions": ["nonempty"],
                        "status": "pending",
                    },
                ],
            }
        ),
        encoding="utf-8",
    )
    (book_dir / "Ch1.lean").write_text(
        """
namespace ToyBook
theorem bundled_beta_implies_alpha {X : Type u} [TopologicalSpace X] (h : IsBundledBeta X) :
    AlphaSpace X := by trivial
theorem nonempty_alpha_ignored {X : Type u} [TopologicalSpace X] (h : IsNonemptyAlpha X) :
    GammaSpace X := by trivial
end ToyBook
""",
        encoding="utf-8",
    )

    idx = LeanIndex.build(lean_root=lean_root, repo_root=tmp_path)
    reg = ConceptRegistry.load(content=toy_content, lean_root=lean_root)
    harvested = harvest_implications(idx, content=toy_content, registry=reg, tiers=("textbook",), only_novel=True)
    # `IsBundledBeta X -> AlphaSpace X` becomes `beta, gamma => alpha` (never `beta => alpha`!)
    # and `IsNonemptyAlpha` (extra_conditions: [nonempty]) is safely skipped.
    assert [(h.decl_name, h.clause_str()) for h in harvested] == [
        ("ToyBook.bundled_beta_implies_alpha", "beta, gamma => alpha")
    ]


# ---------------------------------------------------------------------------
# 3. neighborhood tests
# ---------------------------------------------------------------------------

def test_neighborhood_nearest_what_if_and_cross_join(tmp_path, toy_content):
    # Nearest to {alpha: True, beta: True, gamma: False} should find s110 at distance 0
    near = find_nearest_spaces(
        toy_content, {"alpha": True, "beta": True, "gamma": False}, scope=("alpha", "beta", "gamma")
    )
    assert near[0].space_id == "s110"
    assert near[0].hamming_distance == 0

    # What-if: alpha => beta is already entailed by fixture theorem
    hyps, concl = parse_implication_text(toy_content, "alpha => beta")
    res_ent = what_if_implication(toy_content, hyps, concl)
    assert res_ent["verdict"] == "already_entailed"
    assert res_ent["entailment_core"]

    # What-if: beta => gamma is refuted by s110 (alpha=T, beta=T, gamma=F)
    hyps2, concl2 = parse_implication_text(toy_content, "beta => gamma")
    res_ref = what_if_implication(toy_content, hyps2, concl2)
    assert res_ref["verdict"] == "refuted"
    assert any(c["space"] == "s110" for c in res_ref["counterexamples"])

    # What-if: gamma, ~beta => ~alpha is consistent & entailed (contrapositive of alpha => beta),
    # whereas removing a value and testing an unrefuted rule yields newly deduced cells
    toy2 = load_content(FIXTURE)
    for sp in toy2.spaces.values():
        for pid, val in list(sp.values.items()):
            if val.value in ("true", "false"):
                sp.values[pid] = replace(val, status="lean")
    for tid, thm in list(toy2.theorems.items()):
        toy2.theorems[tid] = replace(thm, status="lean")
    # Make gamma unknown on s110; then `alpha => ~gamma` is unrefuted and unlocks s110.gamma!
    del toy2.spaces["s110"].values["gamma"]
    # Also remove any space with alpha=T and gamma=T
    for sid in list(toy2.spaces):
        if sid not in ("s001", "s011", "s110"):
            del toy2.spaces[sid]
    hyps3, concl3 = parse_implication_text(toy2, "alpha => ~gamma")
    res_nov = what_if_implication(toy2, hyps3, concl3)
    assert res_nov["verdict"] == "consistent_and_novel"
    assert res_nov["newly_deduced_space_cells_count"] == 1
    assert res_nov["newly_deduced_space_cells"][0] == {
        "space": "s110",
        "property": "gamma",
        "implied_value": False,
    }

    # Transfer parsing
    op_id, prems, tconcl = parse_transfer_text(toy_content, "sum: all=alpha => result=alpha")
    assert op_id == "sum"
    assert prems == (("arg1", "alpha", True), ("arg2", "alpha", True))
    assert tconcl == ("result", "alpha", True)
    tres = what_if_transfer(toy_content, op_id, prems, tconcl)
    assert tres["verdict"] in ("supported", "untested_consistent")

    # Cross-join with synthetic literature entry
    cj = cross_join_target(
        toy_content,
        [("alpha", True), ("gamma", False)],
        lean_index=None,
        lit_entries=[],
    )
    assert cj["nearest_spaces"][0]["space_id"] == "s110"


# ---------------------------------------------------------------------------
# 4. sharpness tests
# ---------------------------------------------------------------------------

def test_sharpness_detects_redundant_sharp_and_candidate(toy_content):
    # Add a redundant 2-hypothesis theorem: `alpha, gamma => beta` (gamma is redundant because `alpha => beta`!)
    base_thm = toy_content.theorems["alpha-implies-beta"]
    toy_content.theorems["alpha-gamma-implies-beta"] = replace(
        base_thm,
        id="alpha-gamma-implies-beta",
        name="Alpha and gamma imply beta",
        hypotheses=(("alpha", True), ("gamma", True)),
        conclusion=("beta", True),
    )

    rep = analyze_sharpness(toy_content, theorem_ids=["alpha-gamma-implies-beta"])
    by_drop = {c["dropped_hypothesis"]: c for c in rep["redundant"] + rep["sharp"] + rep["candidate_sharpenings"]}
    # Dropping gamma yields `alpha => beta`, which is SAT-entailed -> redundant!
    assert by_drop["gamma"]["status"] == "redundant"
    # Dropping alpha yields `gamma => beta`; s001 has alpha=F, beta=F, gamma=T -> sharp!
    assert by_drop["alpha"]["status"] == "sharp"
    assert by_drop["alpha"]["witness_space"] == "s001"

    ext = check_external_implication_sharpness(toy_content, "alpha, gamma => beta")
    assert len(ext["checks"]) == 2


# ---------------------------------------------------------------------------
# 5. mine_conjectures tests
# ---------------------------------------------------------------------------

def test_mine_implications_and_lakatosian_refutation():
    # Setup: 3 base spaces from test_construct (s001: T,F,T; s011: F,T,T; s110: T,T,F)
    # No space has (~alpha, ~beta, ~gamma), so `~alpha, ~beta => gamma` holds on all base spaces,
    # BUT `sum(sum(s001, s011), s110)` refutes it via ConstructionSearch!
    c = load_content(FIXTURE)
    c.spaces = {sid: c.spaces[sid] for sid in ("s001", "s011", "s110")}
    c.theorems = {tid: t for tid, t in c.theorems.items() if t.kind == "transfer"}
    template = next(v for s in c.spaces.values() for v in s.values.values())
    rows = {
        "s001": (True, False, True),
        "s011": (False, True, True),
        "s110": (True, True, False),
    }
    for sid, vals in rows.items():
        for p, v in zip(("alpha", "beta", "gamma"), vals):
            c.spaces[sid].values[p] = replace(template, space=sid, property=p, value=str(v).lower(), status="lean")
    for t in c.theorems.values():
        t.status = "lean"

    # Notice: every base space with `~alpha` (s011) has `beta` AND `gamma`!
    # So `~alpha => beta` is unrefuted by base spaces, but `sum(s001, s011)` has (~alpha, ~beta, gamma)
    # and therefore AUTO-REFUTES `~alpha => beta`!
    res = mine_implication_conjectures(
        c,
        properties=("alpha", "beta", "gamma"),
        max_premises=1,
        min_support=1,
        include_negated_premises=True,
        try_refute=True,
        refute_steps=200,
    )
    auto_stmts = {item["statement"]: item["refutation_recipe"] for item in res["auto_refuted"]}
    assert "~alpha => beta" in auto_stmts
    assert auto_stmts["~alpha => beta"] is not None


# ---------------------------------------------------------------------------
# 6. field_guides tests
# ---------------------------------------------------------------------------


# ---------------------------------------------------------------------------
# 7. Real-repository integration smoke tests
# ---------------------------------------------------------------------------

@pytest.mark.integration
def test_real_textbook_manifest_is_valid_and_registered(real_content):
    content = real_content
    registry = ConceptRegistry.load(content=content)
    assert any(e.id == "paracompact" for e in registry.resolve("P000030"))
    # Engelking Tier-2 manifest validates cleanly and wires into the dialect registry
    engelking_manifest = Path(__file__).parents[1] / "lean/Textbooks/Engelking/manifest.yaml"
    assert check_manifest(engelking_manifest, content=content) == []
    assert any(e.id == "paracompact" for e in registry.resolve("Engelking.IsParacompact"))
