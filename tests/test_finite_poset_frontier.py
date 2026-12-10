"""Check that an undecided coordinate cannot certify or refute a candidate."""

from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
from types import SimpleNamespace

from pysat.solvers import Solver

_SPEC = spec_from_file_location(
    "finite_poset_frontier", Path(__file__).parents[1] / "tools" / "finite_poset_frontier.py"
)
frontier = module_from_spec(_SPEC)
_SPEC.loader.exec_module(frontier)


def test_partial_witness_needs_a_compatible_complete_profile():
    props, rows = frontier.read_profiles({
        "properties": ["a", "b"],
        "witnesses": [
            {"n": 1, "values": {"a": True, "b": None}},
            {"n": 2, "values": {"a": False, "b": False}},
        ],
    })
    known = frontier.Search.build(props, rows)
    compatible = frontier.compatible_index(known)
    variables = {"a": 1, "b": 2}
    with Solver(name="g4") as solver:
        theory = SimpleNamespace(solver=solver, _v=variables.__getitem__)
        candidates, complete = frontier.candidate_rows(known, compatible, theory, 4)
    assert complete
    assert set(candidates["compatible-with-unknown"]) == {"10", "11"}
    assert candidates["witnessed"] == ["00"]
    assert candidates["no-compatible-bounded-poset"] == ["01"]


def test_lean_export_requires_all_named_inputs():
    document = {
        "format": "finite-t0-lean-clauses-v1",
        "groups": [
            {"inputs": [], "rules": [{"reason": "proved", "clause": ["a"]}]},
            {"inputs": ["cover", "graph"], "rules": [{"reason": "comparison", "clause": ["~b"]}]},
        ],
    }
    assert [r["reason"] for r in frontier.read_lean_rules(document, set(), ["a", "b"])] == ["proved"]
    assert [r["reason"] for r in frontier.read_lean_rules(document, {"cover"}, ["a", "b"])] == ["proved"]
    assert frontier.read_lean_rules(document, {"cover", "graph"}, ["a", "b"]) == [
        {"reason": "proved", "clause": ["a"], "inputs": []},
        {"reason": "comparison", "clause": ["~b"], "inputs": ["cover", "graph"]},
    ]
