"""Signs, assumptions and source selection for the bounds-only evidence."""

from types import SimpleNamespace

import pytest

from topology_by_example import open_problems, reuse_evidence as reuse
from topology_by_example.content import Content


@pytest.fixture
def example(monkeypatch, tmp_path):
    monkeypatch.setattr(reuse, "CONTENT_DIR", tmp_path)
    monkeypatch.setattr(reuse, "_NAMED", {"Source": ((1234, "s", "~a"),)})
    monkeypatch.setattr(reuse, "_FORBIDDEN", {"Source": ((1235, "a ~b ~c"),)})
    monkeypatch.setattr(reuse, "_RULES", (("SomeModule", "rule", "a ~b", "~c"),))
    monkeypatch.setattr(reuse, "_solution", lambda key, truth: f"proof_{key}_{truth}")
    c = Content(tmp_path)
    c.properties = {p: SimpleNamespace(lean=p.upper() + " X") for p in "abc"}
    c.spaces["s"] = SimpleNamespace(lean={"type": "Space"}, requires=(), args=())
    return c


def test_sat_and_checker_use_the_same_signed_terms(example):
    assert list(reuse.named_facts(example)) == [("s", "a", False)]
    assert list(reuse.clauses(example)) == [
        (("a", False), ("b", True), ("c", True)),
        (("a", False), ("b", True), ("c", False)),
    ]
    fact, exclusion, rule = reuse.claims(example)
    assert fact["proof"] == "proof_TBE-OP-1234_False"
    assert fact["target"] == ["not", ["at", "A X", "Space"]]
    assert exclusion["proof"] == "proof_TBE-OP-1235_False"
    assert exclusion["target"] == [
        "not", ["existsSpace", ["and", "A X", ["and", ["not", "B X"], ["not", "C X"]]]]
    ]
    assert rule["vars"] == [
        ["hyp", "X", "Type"], ["inst", "t", ["topology", "X"]],
        ["hyp", "h0", "A X"], ["hyp", "h1", ["not", "B X"]],
    ]
    assert rule["args"] == ["X", "t", "h0", "h1"]
    assert rule["target"] == ["not", "C X"]


def test_reject_transitively_conditional_named_input(example):
    example.spaces["s"].args = ("t",)
    example.spaces["t"] = SimpleNamespace(requires=("ch",), args=())
    with pytest.raises(ValueError, match="conditional space"):
        list(reuse.named_facts(example))
    with pytest.raises(ValueError, match="conditional space"):
        list(reuse.claims(example))


def test_other_catalogues_do_not_inherit_claims(tmp_path):
    c = Content(tmp_path)
    assert not list(reuse.named_facts(c))
    assert not list(reuse.clauses(c))
    assert not list(reuse.claims(c))


@pytest.mark.parametrize("side,resolution", [
    ("proved", "proved"), ("consistent_not", "consistent"),
    ("equivalent", "equivalent"), ("disproved", "literature_resolution"),
])
def test_wrong_or_unsupported_award_cannot_be_used(monkeypatch, tmp_path, side, resolution):
    monkeypatch.setattr(open_problems, "DEFAULT_SOLUTIONS_PATH", tmp_path)
    (tmp_path / "TBE-OP-1234.yaml").write_text("{}")
    record = SimpleNamespace(side=side, resolution=resolution, lean_declaration="result")
    monkeypatch.setattr(open_problems, "parse_solution_file", lambda *a, **kw: [record])
    with pytest.raises(ValueError, match="expected one disproved"):
        reuse._solution("TBE-OP-1234", False)


def test_named_witness_requires_exact_carrier_and_polarity(example, monkeypatch):
    from topology_by_example.content import Row
    from topology_by_example.site import publish

    monkeypatch.setattr(publish, "evaluate", lambda *args: Row("s"))
    assert publish.witness_verified(example, {"s"}, ("a",), "0", "s")
    assert not publish.witness_verified(example, {"s"}, ("a",), "1", "s")
    assert not publish.witness_verified(example, {"s"}, ("b",), "0", "s")
    assert not publish.witness_verified(example, set(), ("a",), "0", "s")
    assert list(reuse.named_support(example, "s", {"a"})) == [("TBE-OP-1234", "a", False)]
    assert not list(reuse.named_support(example, "other", {"a"}))
