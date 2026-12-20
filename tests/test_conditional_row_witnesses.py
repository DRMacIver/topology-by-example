"""Tests of topology_by_example.conditional_row_witnesses: matching on synthetic rows, and the
candidate rows of synthetic toy content (written into tmp_path), plus a cheap real-data run."""

from pathlib import Path

import pytest

from topology_by_example import conditional_row_witnesses as W
from topology_by_example.content import load_content

TOY_AXIOM = """---
name: Toy axiom
consistency: cited
lean: "True"
---
Toy.
"""


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def prop(root: Path, pid: str) -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\nlean: \"Toy{pid.title()} X\"\n"
          f"forms: {{adjective: {pid}, predicate: is {pid}, negation: is not {pid}, plural: are {pid}, "
          f"plural_negation: are not {pid}}}\n---\nToy property {pid}.\n")


def space(root: Path, sid: str, values: dict, requires: str = "") -> None:
    write(root / "spaces" / sid / "index.md",
          f"---\nname: {sid}\nconstruction: base\n{requires}lean: null\n---\nToy.\n")
    for pid, v in values.items():
        if v == "independent":
            write(root / "spaces" / sid / f"{pid}.md",
                  "---\nvalue: independent\ncases:\n  - {axioms: [toy-axiom], value: true, status: lean}\n"
                  "  - {axioms: [~toy-axiom], value: false, status: lean}\n---\nIndependent.\n")
        else:
            write(root / "spaces" / sid / f"{pid}.md",
                  f"---\nvalue: {'true' if v else 'false'}\nstatus: lean\n---\nToy value.\n")


ROWS = {"P1": [("a", True), ("b", False)], "P2": [("a", True), ("b", True)], "P3": [("a", False)]}
STATES = {"P1": "open", "P2": "half", "P3": "solved"}


def test_open_rows_keep_open_and_half():
    assert set(W.open_rows(ROWS, STATES)) == {"P1", "P2"}
    assert set(W.open_rows(ROWS, {})) == {"P1", "P2", "P3"}  # unknown to the catalogue: open


def test_match_rows_prefers_the_first_requirements_of_a_name():
    rows = W.open_rows(ROWS, STATES)
    found = W.match_rows(rows, STATES, [
        ("x", {"a": True, "b": False}, ()),
        ("y", {"a": True}, ()),
        ("y", {"a": True, "b": True}, ("ch",)),
        ("x", {"a": True, "b": False}, ("ch",)),
    ])
    assert [(w.problem, w.witness, w.requires, w.state, w.zfc) for w in found] == [
        ("P1", "x", (), "open", True),
        ("P2", "y", ("ch",), "half", False),
    ]
    assert found[0].literals == ("a", "~b")
    text = W.report(rows, found)
    assert "  P1 [open] x" in text and "lead, not a proof" in text
    assert "P2" not in text  # half solved, conditional only: counted, listed with --verbose
    assert "  P2 [half] y (requires ch)" in W.report(rows, found, verbose=True)


def test_candidate_rows_on_toy_content(tmp_path):
    for p in ("a", "b"):
        prop(tmp_path, p)
    write(tmp_path / "axioms" / "toy-axiom.md", TOY_AXIOM)
    space(tmp_path, "plain", {"a": True, "b": False})
    space(tmp_path, "needs", {"a": True, "b": True}, requires="requires: [toy-axiom]\n")
    space(tmp_path, "indep", {"a": True, "b": "independent"})
    c = load_content(tmp_path)
    rows = {"P1": [("a", True), ("b", False)], "P2": [("a", True), ("b", True)]}
    zfc = W.match_rows(rows, {}, W.candidate_rows(c))
    assert [(w.problem, w.witness, w.requires) for w in zfc] == [
        ("P1", "plain", ()), ("P2", "needs", ("toy-axiom",))]
    under = W.match_rows(rows, {}, W.candidate_rows(c, assume=["toy-axiom"]))
    assert ("P2", "indep", ("toy-axiom",)) in [(w.problem, w.witness, w.requires) for w in under]


@pytest.mark.integration
def test_real_rows_are_open_or_half(real_content):
    rows, found = W.search(real_content)
    assert rows
    assert {w.state for w in found} <= set(W.REPORTED_STATES)
    assert all(set(w.literals) and w.problem in rows for w in found)
