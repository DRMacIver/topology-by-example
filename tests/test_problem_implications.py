"""Hypothesis inclusion candidates and checked positive/negative transfers."""

import json
from pathlib import Path
from subprocess import CompletedProcess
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
    assert mining.proof(shapes["a"], shapes["b"]) == (
        "fun source x0 x1 h0 _ h2 ↦ @source x0 x1 h2 h0"
    )


def test_existentials_project_in_the_other_direction():
    x = mining.shape("∃ (K : Type) (_ : Space K), A K ∧ (B K ∧ D K) ∧ C K")
    y = mining.shape("∃ (X : Type) (_ : Space X), C X ∧ A X")
    assert list(mining.discover({"x": x, "y": y})) == [("x", "y")]
    assert mining.proof(x, y) == (
        "by\n  rintro ⟨x0, x1, h0, -, h2⟩\n  exact ⟨x0, x1, h2, h0⟩"
    )


def test_nested_binder_stays_intact_and_unrecognized_syntax_skips():
    x = mining.shape("∀ (X : Type), H X → ∃ f : X → X, ∀ x, f x = x")
    assert x.terminal == "∃ f : «bound0» → «bound0», ∀ x, f x = x"
    assert mining.shape("A → B") is None
    assert mining.shape("∀ (X : Type], H X → C X") is None
    assert mining.shape("∀ (X : Type), A X /- weird → comment -/ → B X") is None


def test_rejected_terms_are_omitted_and_remaining_batch_is_checked_again(tmp_path, monkeypatch):
    a, b = ("a", "b"), ("b", "c")
    examples = {a: "example : A → B := bad", b: "example : B → C := good"}
    calls = []

    def fake_run(argv, **kwargs):
        source = Path(argv[-1]).read_text()
        calls.append(source)
        if "bad" not in source:
            return CompletedProcess(argv, 0, "", "")
        line = next(i for i, s in enumerate(source.splitlines(), 1) if "bad" in s)
        msg = {"severity": "error", "data": "type mismatch", "pos": {"line": line}}
        return CompletedProcess(argv, 1, json.dumps(msg), "")

    monkeypatch.setattr(mining.subprocess, "run", fake_run)
    assert mining.check_batch(tmp_path, {"M"}, examples) == {b}
    assert len(calls) == 2


def test_import_failure_is_a_blocker(tmp_path, monkeypatch):
    msg = {"severity": "error", "data": "unknown import", "pos": {"line": 1}}
    monkeypatch.setattr(mining.subprocess, "run",
                        lambda *a, **k: CompletedProcess([], 1, json.dumps(msg), ""))
    with pytest.raises(RuntimeError, match="outside an example"):
        mining.check_batch(tmp_path, {"Missing"}, {("a", "b"): "example : A → B := f"})


def test_reuse_uses_correct_variance_without_reading_polarity_from_name(tmp_path, monkeypatch):
    solutions = tmp_path / "data/open-problems/solutions"
    solutions.mkdir(parents=True)
    (solutions / "a.yaml").write_text('lean_declaration: Library.result\n')
    (tmp_path / "lean").mkdir()
    (tmp_path / "lean/Library.lean").touch()
    problems = {p: {"lean_name": p.upper(), "lean_module": "Statements"} for p in "abc"}
    shapes = {p: mining.shape("∀ (X : Type), P X → Q X") for p in problems}
    def check(_root, imports, examples):
        assert imports == {"Statements", "Library"}
        assert "exact edge Library.result" in examples["a", "b", "positive"]
        assert "exact fun h ↦ Library.result (edge h)" in examples["a", "c", "negative"]
        return {("a", "b", "positive")}
    monkeypatch.setattr(mining, "check_batch", check)
    assert mining.reuse(tmp_path, problems, shapes, [("a", "b"), ("c", "a")], {"a"}) == [
        ("a", "b", "positive")
    ]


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


def test_signed_dual_transfer_emission(tmp_path, monkeypatch):
    solutions = tmp_path / "data/open-problems/solutions"
    solutions.mkdir(parents=True)
    (solutions / "u.yaml").write_text('lean_declaration: M.result\n')
    (tmp_path / "lean").mkdir()
    (tmp_path / "lean/M.lean").touch()
    problems = {p: {"lean_name": p.upper(), "lean_module": "M"} for p in ["u", "e"]}
    shapes = {"u": mining.shape("∀ x : Nat, A x → B x"),
              "e": mining.shape("∃ x : Nat, A x ∧ ¬ B x")}

    def check(root, modules, terms):
        assert "fun h ↦ edge ⟨M.result, h⟩" in terms["u", "e", "negative"]
        assert "edge.resolve_left M.result" in terms["u", "e", "positive"]
        return {("u", "e", "negative")}

    monkeypatch.setattr(mining, "check_batch", check)
    assert mining.reuse(tmp_path, problems, shapes, [], {"u"}, [
        ("u", "e", "exhaustive"), ("u", "e", "incompatible")
    ]) == [("u", "e", "negative")]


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
    mining.main([*args, "--lean"])
    code = capsys.readouterr().out
    assert "import " + mining.PSEUDO_ARC_SWAPS in code
    assert mining.PSEUDO_ARC_SWAPS + ".polish_witness" in code
