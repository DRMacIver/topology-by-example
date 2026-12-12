"""Structural dispatch and evidence for parameterized applications."""
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import theorem_applications as applications


def test_outer_constructor_ignores_nested_operators():
    shape = applications.carrier_shape
    assert shape("(X × (Y ⊕ Z))") == "Prod"
    assert shape("(X × Y) ⊕ Z") == "Sum"
    assert shape("OnePoint (X × Y)") == "OnePoint"
    assert shape("ℕ → (X × Y)") == "Function"
    assert shape("(((X)))") == "*"


def test_harvest_direct_and_equivalence_both_signs(tmp_path, monkeypatch):
    monkeypatch.setattr(applications, "ROOT", tmp_path)
    folder = tmp_path / "lean/TopologyByExample/OpenProblems/Solutions"
    folder.mkdir(parents=True)
    (folder / "Examples.lean").write_text(
        "variable {X Y : Type}\n"
        "theorem exclude [Nonempty X] : ¬P (X ⊕ Y) := proof\n"
        "theorem reflect : P (X × Y) ↔ P X ∧ P Y := proof\n"
        "private theorem hidden : P X := proof\n"
    )
    matches = applications.harvest({"P"})
    assert [(d.short_name, m) for d, m in matches["P", False, "Sum"]] == [("exclude", "apply")]
    for sign in (False, True):
        assert [(d.short_name, m) for d, m in matches["P", sign, "Prod"]] == [("reflect", "iff")]
    assert not matches["P", True, "*"]


def test_candidate_traces_are_rechecked_as_closed_axiom_audited_proofs(tmp_path, monkeypatch):
    from subprocess import CompletedProcess

    keys = [("r", "p", "Library.valid"), ("r", "~p", "Library.invalid")]
    examples = {key: applications.probe("P X", key[-1], "apply", [], True) for key in keys}
    seen = {}

    def lean(argv, **kwargs):
        source = Path(argv[-1]).read_text()
        assert "Library.invalid" in source and "PROVED_APPLICATION_1" in source
        return CompletedProcess(argv, 0, "PROVED_APPLICATION_0\n", "")

    def audit(root, imports, certificates):
        seen.update(certificates)
        return set(certificates)

    monkeypatch.setattr(applications.subprocess, "run", lean)
    monkeypatch.setattr(applications, "check_batch", audit)
    assert applications.check_applications({"Library"}, examples, tmp_path / "Probe.lean") == {keys[0]}
    assert "private theorem checkedApplication0 : P X" in seen[keys[0]]
    assert "assert_standard_axioms checkedApplication0" in seen[keys[0]]


def test_combine_distinct_methods_only_on_the_same_recipe_and_keep_negative_hits():
    rows = [("x", ("p", "~q"), ["a", "b"]), ("y", ("p", "~q"), ["b"])]
    outcomes = applications.coverage(rows, {("x", "p", "one"), ("x", "~q", "two"),
                                           ("y", "q", "three")})
    assert outcomes[0]["remaining"] == []
    assert outcomes[0]["found"] == {"p": ["one"], "~q": ["two"]}
    assert outcomes[1]["remaining"] == ["p", "~q"]
    assert outcomes[1]["refuted"] == {"~q": ["three"]}


def test_previous_reports_preserve_a_checked_proof_when_mixed_with_failed_attempts(tmp_path):
    import json

    def write(name, checked):
        file = tmp_path / name
        file.write_text(json.dumps({"applications": [
            {"recipe": "r", "literal": "~p", "theorem": "A.t", "checked": checked}
        ]}))
        return file
    passed, failed = write("ok.json", True), write("failed.json", False)
    for paths in ([passed, failed], [failed, passed]):
        pool = applications.previous_applications(paths)
        assert pool["r", "~p"]["A.t"]["checked"]


def test_chains_use_proved_conjuncts_on_same_carrier_and_map_both_polarities(monkeypatch):
    from collections import defaultdict
    from types import SimpleNamespace as NS

    content = NS(properties={"p": NS(lean="P X"), "q": NS(lean="Q X")},
                 spaces={"a": NS(lean={"type": "A"})})
    rule = NS(name="Lib.q_of_p", module="Lib.Other", context_variables=(), hypotheses_text="[P X]")
    index = defaultdict(list, {("Q", True, "*"): [(rule, "apply")]})
    monkeypatch.setattr(applications, "harvest", lambda *_: index)
    first = {"theorem": "Lib.p", "module": "Lib", "code": "open TopologyByExample TopologicalSpace in\n"
             "example : P (A) := by\n  exact Lib.p"}
    source = {("a", "p", "Lib.p"): first}
    rows = [("a", ("p", "q"), ["positive"]), ("a", ("~q",), ["negative"])]
    result = applications.dependent_probes(content, applications.coverage(rows, source), source, None)
    app = result["a", "q", "Lib.p then Lib.q_of_p"]
    assert app["targets"] == {"positive", "negative"}
    assert app["wanted_by"] == {"positive"}
    assert "  have h0" in app["code"] and "    exact Lib.p" in app["code"]
