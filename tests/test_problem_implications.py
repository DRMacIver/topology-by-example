"""Hypothesis inclusion candidates and checked positive/negative transfers."""

import json
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import problem_implications as mining


def test_universal_subset_renaming_and_reordering():
    shapes = {
        "a": mining.shape("∀ (X : Type) [Space X], A X → (B X → D X) → C X"),
        "b": mining.shape("∀ (K : Type) [Space K], (B K → D K) → E K → A K → C K"),
        "c": mining.shape("∀ (X : Type) [Space X], A X → (B X → D X) → Z X"),
    }
    assert list(mining.discover(shapes)) == [("a", "b")]
    assert mining.projection_indices(shapes["a"], shapes["b"]) == (2, 0)


def test_existentials_project_in_the_other_direction():
    x = mining.shape("∃ (K : Type) (_ : Space K), A K ∧ (B K ∧ D K) ∧ C K")
    y = mining.shape("∃ (X : Type) (_ : Space X), C X ∧ A X")
    assert list(mining.discover({"x": x, "y": y})) == [("x", "y")]
    assert mining.projection_indices(x, y) == (2, 0)


def test_nested_binder_stays_intact_and_unrecognized_syntax_skips():
    x = mining.shape("∀ (X : Type), H X → ∃ f : X → X, ∀ x, f x = x")
    assert x.terminal == "∃ f : «bound0» → «bound0», ∀ x, f x = x"
    assert mining.shape("A → B") is None
    assert mining.shape("∀ (X : Type], H X → C X") is None
    assert mining.shape("∀ (X : Type), A X /- weird → comment -/ → B X") is None


def test_dual_literal_inclusion_has_two_distinct_directions():
    u = mining.shape("∀ (X : Type) [Space X], A X → B X")
    same = mining.shape("∃ (K : Type) (_ : Space K), (A K ∧ ¬ B K)")
    special = mining.shape("∃ (K : Type) (_ : Space K), A K ∧ ¬ B K ∧ C K")
    broad = mining.shape("∃ (K : Type) (_ : Space K), A K")
    links = set(mining.duals({"u": u, "e": same, "s": special, "b": broad}))
    assert links == {
        ("u", "e", "incompatible"), ("u", "e", "exhaustive"),
        ("u", "s", "incompatible"), ("u", "b", "exhaustive"),
    }


def test_negated_conclusion_splits_disjunction_and_preserves_quantifier_scope():
    assert mining.literals("¬ (P ∨ ¬ Q)", True) == {(False, "P"), (True, "Q")}
    assert mining.literals("(P → Q)", False) == {(True, "P"), (False, "Q")}
    assert mining.literals("(P ∨ Q)", True) == {(True, "P ∨ Q")}
    assert mining.literals("∀ p, P p ∧ Q p", True) == {(True, "∀ p, P p ∧ Q p")}


def test_named_frontier_implications_include_import_and_respect_exclusions(tmp_path, capsys):
    source = "TBE-OP-5697"
    target = "TBE-OP-5382"
    excluded = "TBE-OP-5586"
    catalogue = tmp_path / "notes/open-problems-survey/catalogue.json"
    catalogue.parent.mkdir(parents=True)
    catalogue.write_text(json.dumps({"problems": [
        {"id": pid, "logical_type": "Type A", "provenance": "frontier",
         "lean_module": "Example.FrontierMined.Questions", "lean_name": "Example.op" + pid[-4:]}
        for pid in (source, target, excluded)
    ]}))
    omit = tmp_path / "exclusions.txt"
    omit.write_text(excluded)
    args = ["--root", str(tmp_path), "--exclude-file", str(omit)]
    mining.main(args)
    report = json.loads(capsys.readouterr().out)
    assert report["literature_zfc"] == report["parsed"] == 0
    assert [(e["from"], e["to"], e["hypotheses"]) for e in report["edges"]] == [
        (source, target, "named theorem")
    ]
    assert not report["checked"]
    with pytest.raises(SystemExit):
        mining.main([*args, "--lean"])
