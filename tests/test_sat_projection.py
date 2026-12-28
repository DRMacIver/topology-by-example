"""Exact projection, including free coordinates and contradictions."""

from itertools import product
from random import Random

import pytest

from topology_by_example.profile_dag import TheoryCNF
from topology_by_example.sat_projection import checked_slice, eliminate, project_zfc, write_cnf


def _models(clauses, size):
    return [set(row) for row in product(*[(x, -x) for x in range(1, size + 1)])
            if all(set(row).intersection(clause) for clause in clauses)]


def test_projection_matches_truth_tables_and_clauses_are_essential():
    rng = Random(71903)
    for size in range(1, 7):
        for _ in range(40):
            universe = range(1, size + 1)
            clauses = [tuple(rng.choice((-1, 1)) * rng.choice(universe)
                             for _ in range(rng.randrange(1, 5))) for _ in range(rng.randrange(14))]
            keep = set(rng.sample(list(universe), rng.randrange(size + 1)))
            projected = eliminate(clauses, keep)
            assert all(abs(x) in keep for clause in projected for x in clause)
            models = _models(clauses, size)
            expected = {frozenset(x for x in row if abs(x) in keep) for row in models}
            actual = {frozenset(x for x in row if abs(x) in keep)
                      for row in _models(projected, size)}
            assert actual == expected
            # Deleting a whole clause weakens this CNF, and deleting even
            # one literal strengthens it.
            for i, clause in enumerate(projected):
                others = projected[:i] + projected[i + 1:]
                assert any(not row.intersection(clause) for row in _models(others, size))
                for x in clause:
                    assert any(row.intersection(clause) == {x} for row in models)


def test_projection_ignores_guarded_clauses_and_renumbers_free_variables(tmp_path):
    t = TheoryCNF(("a", "b", "c", "d"), {"a": 1, "b": 2, "c": 3, "d": 4},
                  ((-1, 2), (-2, 3)), {("ch",): ((4,),)})
    u = project_zfc(t, ["d", "c", "a"])
    assert u.var == {"d": 1, "c": 2, "a": 3}
    assert u.zfc_clauses == ((-3, 2),)
    assert not u.conditional_clauses
    assert checked_slice(t, u, ["a"], 2) == [2, 3]
    assert checked_slice(t, u, ["~c"], 2) == [0, 1]
    with pytest.raises(ValueError, match="More than"):
        checked_slice(t, u, [], 5)
    with pytest.raises(ValueError, match="outside"):
        checked_slice(t, u, ["b"], 2)
    with pytest.raises(ValueError, match="Repeated"):
        project_zfc(t, ["d", "d"])
    wrong = TheoryCNF(u.all_props, u.var, ((3,),), {})
    with pytest.raises(RuntimeError, match="disagree"):
        checked_slice(t, wrong, [], 10)
    write_cnf(u, tmp_path / "u.cnf")
    assert (tmp_path / "u.cnf").read_text().splitlines() == [
        "c 1 d", "c 2 c", "c 3 a", "p cnf 3 1", "-3 2 0",
    ]


def test_empty_projection_and_invalid_literals():
    assert eliminate([(-1, 2), (1,)], []) == ()
    assert eliminate([(1,), (-1,)], []) == ((),)
    assert eliminate([(), (2,)], [2]) == ((),)
    assert eliminate([(2, -2)], [2]) == ()
    with pytest.raises(ValueError):
        eliminate([(0,)], [1])
    with pytest.raises(ValueError):
        eliminate([], [-1])
