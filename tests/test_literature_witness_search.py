"""Check which propositions and proof directions the literature miner attempts."""
import importlib.util
from pathlib import Path

spec = importlib.util.spec_from_file_location(
    "literature_witness_search", Path(__file__).parents[1] / "tools/literature_witness_search.py")
miner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(miner)


def test_arity_preserves_nested_hypotheses_and_conclusion_binders():
    assert miner.shape("∀ (X : Type) [TopologicalSpace X], T X → (∀ U : Set X, B U → A U) → "
                       "∀ n : ℕ, (R n → S n) → S n") == ("forall", 2)
    assert miner.shape("∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), P G") == ("exists", 2)
    assert miner.shape("∀ (X Y : Type) [TopologicalSpace X], P X → Q Y") is None
    assert miner.shape("∀ (G : Type) [Group G] (t : TopologicalSpace G), P G") is None


def test_only_unclaimed_zfc_literature_goals_with_supported_shape(tmp_path):
    (tmp_path / "Questions.lean").write_text("def Question : Prop :=\n"
        "  ∀ (X : Type) [TopologicalSpace X], LindelofSpace (CpSpace X) → LindelofSpace X\n")
    base = dict(domain="cp-theory-function-spaces", provenance="literature",
                logical_type="Type A (ZFC)", lean_file="Questions.lean", lean_name="N.Question")
    queries, scope = miner.catalogue_queries(
        [dict(base, id="live"), dict(base, id="claimed"), dict(base, id="mined", provenance="project"),
         dict(base, id="conditional", logical_type="Type C (Consistency)")], {"claimed"}, tmp_path)
    assert scope["cp", "remaining_literature"] == 2
    assert scope["cp", "matched"] == 1
    assert {(i["id"], w.label, s) for i, w, s in queries} == {
        ("live", w, ("forall", 1)) for w in ("sakai", "ordinal-compactification")}


def test_proof_markers_require_the_whole_goal():
    item = dict(id="TBE-OP-0000", lean_name="Questions.Q")
    witness = next(w for w in miner.WITNESSES if w.label == "sakai")
    neg = miner.probe(item, witness, ("forall", 1))
    assert "example (h : Questions.Q)" in neg
    assert neg.index("have _refuted : False") < neg.index("REFUTED") < neg.index("SPECIALIZED")
    pos = miner.probe(item, witness, ("exists", 1))
    assert pos.index("have _proof : Questions.Q") < pos.index("refine ⟨") < pos.index("PROVED")
    assert "SPECIALIZED" not in pos


def test_existential_extraction_keeps_normality_conditional():
    witness = next(w for w in miner.WITNESSES if w.label == "countable-support-extension")
    item = dict(id="TBE-OP-4957", lean_name="Questions.NormalGroup")
    attempt = miner.probe(item, witness, ("exists", 2))
    assert "CountableSupportExtension.op4956" in attempt
    assert "have _conditional : NormalSpace G → Questions.NormalGroup" in attempt
    assert attempt.index('"PROVED ') < attempt.index("intro extra") < attempt.index('"CONDITIONAL ')
    assert "NormalSpace G →" not in miner.certificate(item, witness, ("exists", 2))
