"""Regressions in payoff counting and in positive/negative logical propagation."""
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from problem_consequences import consequences
from rank_reuse import score


def test_same_witness_for_a_pair_and_deduplicated_payoff():
    leads = [{"recipe": r, "missing": gap, "targets": ids} for r, gap, ids in [
        ("x", ["p", "q"], ["A", "B"]), ("y", ["p", "q"], ["A", "C"]),
        ("z", ["q"], ["A"]), ("w", ["p", "q"], ["D"])]]
    facts = {("x", "p"): {"P"}, ("x", "q"): {"Q"}, ("y", "p"): {"P"},
             ("z", "q"): {"Q"}, ("w", "q"): {"Q"}}
    ret = score(leads, facts, 10)
    assert ret["single_rules"] == [{"rule": "Q", "distinct_targets": 1, "witnesses": {"A": "z"}}]
    assert ret["complementary_pairs"] == [{"rules": ["P", "Q"], "additional_targets": 1,
                                           "witnesses": {"B": "x"}, "total_distinct_targets": 2}]


def test_contrapositive_chain_and_branch_contradiction():
    report = {"checked": True, "edges": [{"from": "a", "to": "b"}, {"from": "b", "to": "c"},
                                         {"from": "x", "to": "y"}],
              "dual_relations": [{"universal": "x", "existential": "y", "relation": "incompatible"}]}
    found = consequences(report, {"c": "disproved"})["new_consequences"]
    assert found["~a"]["from_record"] == ["~c", "~b", "~a"]
    assert found["~x"]["by_contradiction"][0] == "x"
    assert "y" not in found
    with pytest.raises(ValueError):
        consequences({**report, "checked": False}, {})
    with pytest.raises(ValueError):
        consequences(report, {"a": "proved", "c": "disproved"})


def test_semantic_entailment_has_opposite_premise_directions(monkeypatch):
    from types import SimpleNamespace

    import semantic_implications as semantic
    from problem_implications import shape

    class TinyTheory:
        def __init__(self, content):
            pass

        def consistent(self, facts):
            return True

        def entails(self, facts, wanted):
            return wanted[0] in facts or (("strong", True) in facts and wanted == [("weak", True)])

        def close(self):
            pass

    monkeypatch.setattr(semantic, "Theory", TinyTheory)
    props = {s.lower(): SimpleNamespace(lean=f"{s} X") for s in ("Strong", "Weak")}
    shapes = {s: shape(f"∀ (X : Type), {s} X → Opaque X") for s in ("Strong", "Weak")}
    shapes.update({f"some{s}": shape(f"∃ (X : Type), {s} X ∧ Opaque X") for s in ("Strong", "Weak")})
    edges = set(semantic.semantic_edges(SimpleNamespace(properties=props), shapes))
    assert edges == {("Weak", "Strong"), ("someStrong", "someWeak")}


def test_generated_row_transfers_preserve_signed_direction(tmp_path):
    from topology_by_example.content import Content

    from row_transfers import transfers

    content = Content(tmp_path, properties=dict.fromkeys(("p", "q")))
    rows = {"positive": [("p", True), ("q", False)], "negative": [("p", False)],
            "weaker": [("q", False)], "stronger": [("p", False), ("q", True)]}
    result = transfers(content, rows, {"positive": "proved", "negative": "disproved"})
    assert result["transfers"] == [
        {"source": "positive", "target": "weaker", "resolution": "proved"},
        {"source": "negative", "target": "stronger", "resolution": "disproved"},
    ]
