"""Check the SMT encodings against direct evaluation on small finite posets."""

import importlib
from pathlib import Path

import pytest


@pytest.fixture
def search(monkeypatch):
    pytest.importorskip("z3")
    monkeypatch.syspath_prepend(str(Path(__file__).parents[1] / "tools"))
    return importlib.import_module("finite_poset_z3")


@pytest.mark.parametrize("solver", ("smt", "bitvector", "bitblast"))
def test_all_encodings_agree_on_small_posets(search, solver):
    from finite_poset_search import evaluate, posets_by_size

    for n, layer in enumerate(posets_by_size(4)):
        encoding = search.PosetEncoding(n, solver=solver)
        formulas = {p: f(encoding) for p, f in search.ENCODINGS.items()}
        for order in layer:
            expected = evaluate(order)
            encoding.solver.push()
            encoding.solver.add(*(var == bool(order[j] & (1 << i))
                                  for (i, j), var in encoding.less.items()))
            assert encoding.solver.check() == search.z3.sat
            for prop, formula in formulas.items():
                assert encoding.solver.check(formula != expected[prop]) == search.z3.unsat, (prop, order)
            encoding.solver.pop()


@pytest.mark.parametrize("solver", ("smt", "bitvector", "bitblast"))
def test_map_obstructions_and_beat_point_certificates_agree_with_evaluator(search, solver):
    from finite_poset_search import evaluate, posets_by_size, upper_sets

    for n, layer in enumerate(posets_by_size(4)):
        for prop in sorted(search.MAP_PROPERTIES | {"h-space"}):
            encoding = search.PosetEncoding(n, solver=solver)
            if prop in search.MAP_PROPERTIES:
                encoding.solver.add(encoding.map_obstruction(prop))
            else:
                encoding.solver.add(encoding.h_space_certificate(True))
                negative = search.PosetEncoding(n, solver=solver)
                negative.solver.add(negative.h_space_certificate(False))
            for order in layer:
                expected = evaluate(order)[prop]
                pins = [var == bool(order[j] & (1 << i)) for (i, j), var in encoding.less.items()]
                actual = encoding.solver.check(*pins)
                if prop in search.MAP_PROPERTIES:
                    maps = search.find_obstruction(prop, order, upper_sets(order), lambda: None)
                    assert (maps is None) == expected
                    assert actual == (search.z3.unsat if expected else search.z3.sat)
                    if maps is not None:
                        refinement = search.PosetEncoding(n)
                        refinement.exclude_obstruction(prop, maps)
                        pins = [var == bool(order[j] & (1 << i))
                                for (i, j), var in refinement.less.items()]
                        assert refinement.solver.check(*pins) == search.z3.unsat
                else:
                    assert actual == (search.z3.sat if expected else search.z3.unsat)
                    assert negative.solver.check(*pins) == (search.z3.unsat if expected else search.z3.sat)


@pytest.mark.parametrize("solver", ("smt", "bitvector", "bitblast"))
def test_search_postchecks_novelty_and_bounded_exhaustion(search, solver):
    from finite_poset_search import evaluate

    required = search.parse_assignment(["connected", "euler-characteristic-zero", "~fixed-point-property"])
    report = search.search(required=required, sizes=range(3, 5), known=set(), solver=solver,
                           height=2, min_relations=3)
    assert [r["status"] for r in report["runs"]] == ["exhausted", "solution-limit"]
    witness, = report["witnesses"]
    assert witness["n"] == 4
    assert witness["values"] == evaluate(search.order_from_witness(witness))
    assert all(witness["values"][p] is v for p, v in required.items())

    blocked = search.search(required=required, sizes=range(4, 5),
                            known={search.signature(witness["values"])}, solver=solver)
    assert not blocked["witnesses"]
    assert blocked["runs"][0]["status"] == "exhausted"


def test_seed_filter_and_order_loader(search):
    from finite_poset_search import evaluate

    seed = search.order_from_witness({"n": 3, "covers": [[1, 2], [0, 1]]})
    assert seed == (1, 3, 7)
    report = search.search(required={"hereditarily-connected": True}, sizes=range(4, 5),
                           known={search.signature(evaluate(seed))}, seed=seed, placement="filter")
    witness, = report["witnesses"]
    assert search.order_from_witness(witness) == (1, 3, 7, 15)
    with pytest.raises(ValueError, match="contradictory"):
        search.parse_assignment(["connected", "~connected"])


def test_beat_filter_preserves_core_and_can_refine_rigidity(search):
    from finite_poset_search import beat_core, upper_sets

    # Lower beat points can mark petals of the four-element circle model.
    seed = (1, 2, 7, 11)
    report = search.search(required={"rigid": True}, sizes=range(5, 7), known=set(),
                           seed=seed, placement="beat-filter")
    witness, = report["witnesses"]
    order = search.order_from_witness(witness)
    core = beat_core((1 << len(order)) - 1, order, upper_sets(order))
    assert core.bit_count() == len(seed)
    assert witness["values"]["rigid"]
    assert sum(r["learned_map_exclusions"] for r in report["runs"]) > 0


def test_h_space_certificate_can_select_an_isolated_component(search):
    circle = (1, 2, 7, 11)
    report = search.search(required={"h-space": True}, sizes=range(4, 6), known=set(),
                           seed=circle, placement="disjoint")
    assert [r["status"] for r in report["runs"]] == ["exhausted", "solution-limit"]
    witness, = report["witnesses"]
    assert search.order_from_witness(witness) == (*circle, 16)


def test_reports_verified_partial_target_without_claiming_a_complete_row(search, monkeypatch):
    original = search.evaluate

    def partial(order, **kwargs):
        return {**original(order, **kwargs), "aspherical": None}

    monkeypatch.setattr(search, "evaluate", partial)
    report = search.search(required={"connected": True}, sizes=range(1, 2), known=set())
    assert not report["witnesses"]
    witness, = report["partial_witnesses"]
    assert witness["values"]["connected"] is True
    assert witness["values"]["aspherical"] is None
