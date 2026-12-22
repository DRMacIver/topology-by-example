"""Compare the projection bound with direct enumeration on small theories."""

from itertools import combinations, product
import json
from pathlib import Path
from random import Random
import sys

import pytest
import yaml

from topology_by_example.content import load_content
from topology_by_example.cube_bound import Projections, denied_regime, pair_supports
from topology_by_example.profile_dag import TheoryCNF

PROPS = tuple("abcdefg")


def theory(clauses):
    return TheoryCNF(PROPS, {p: i for i, p in enumerate(PROPS, 1)}, tuple(clauses), {})


def full_sets(regimes):
    """All projections onto which every clause set maps surjectively."""
    n = len(PROPS)
    models = [[m for m in product((False, True), repeat=n)
               if all(any(m[abs(x) - 1] == (x > 0) for x in c) for c in clauses)]
              for _, clauses in regimes]
    return {axes for k in range(n + 1) for axes in combinations(range(1, n + 1), k)
            if all(len({tuple(m[i - 1] for i in axes) for m in ms}) == 1 << k for ms in models)}


def random_regimes(seed):
    rng = Random(seed)

    def clause():
        return tuple(v * rng.choice((1, -1)) for v in rng.sample(range(1, 8), rng.choice((2, 3, 3, 4))))

    base = [clause() for _ in range(rng.randrange(1, 8))]
    # Appending the all-positive or all-negative row keeps every regime consistent.
    sign = rng.choice((1, -1))
    base = [c if any(x * sign > 0 for x in c) else tuple(-x for x in c) for c in base]
    extra = clause()
    extra = extra if any(x * sign > 0 for x in extra) else tuple(-x for x in extra)
    return [((), tuple(base)), (("h",), (*base, extra))]


@pytest.mark.parametrize("seed", range(40))
def test_maximum_matches_enumeration(seed):
    regimes = random_regimes(seed)
    t = theory(regimes[0][1])
    full = full_sets(regimes)
    best = max(map(len, full))
    index = {p: i for i, p in enumerate(PROPS, 1)}
    with Projections(t, regimes) as search:
        r = search.maximum(common=True, seed=seed)
        assert (r.upper, r.proved, r.complete) == (best, True, True)
        assert all(tuple(sorted(index[p] for p in axes)) in full for axes in r.full)
        largest = [set(axes) for axes in full if len(axes) == best]
        assert ({index[p] for p in set(r.full[0]).intersection(*r.full)}
                == largest[0].intersection(*largest))
        # Every recorded row really fails in its own clause set.
        clauses = dict(regimes)
        for row in search.rows.values():
            signs = {index[p]: v for p, v in row["forbidden"].items()}
            assert not any(all(m[i - 1] == v for i, v in signs.items())
                           and all(any(m[abs(x) - 1] == (x > 0) for x in c)
                                   for c in clauses[tuple(row["assumptions"])])
                           for m in product((False, True), repeat=len(PROPS)))


@pytest.mark.parametrize("seed", range(20))
def test_prefix_and_starting_size(seed):
    regimes = random_regimes(seed)
    full = full_sets(regimes)
    allowed = {2, 3, 5, 6, 7}
    inside = [len(s) for s in full if 1 in s and set(s) <= allowed | {1}]
    best = max(inside, default=-1)
    with Projections(theory(regimes[0][1]), regimes) as search:
        r = search.maximum(prefix=["a"], allowed=[PROPS[i - 1] for i in allowed])
        assert r.upper == best and r.proved
        if best > 1:
            low = search.maximum(prefix=["a"], allowed=[PROPS[i - 1] for i in allowed], below=best)
            assert low.upper == best - 1 and not low.proved
            high = search.maximum(prefix=["a"], allowed=[PROPS[i - 1] for i in allowed], below=best + 2)
            assert high.upper == best and high.proved
            assert search.maximum(prefix=["a"], allowed=[PROPS[i - 1] for i in allowed],
                                  above=best).upper <= best


def test_supports_need_every_context():
    # b is fixed only under the extra assumption, and a forces c.
    regimes = [((), ((-1, 3),)), (("h",), ((-1, 3), (2,)))]
    supports = pair_supports(theory(regimes[0][1]), regimes)
    assert supports == {frozenset([2]), frozenset([1, 3])}


def test_denied_patterns_form_one_extra_model():
    t = theory([(1, 2)])
    names = {v: p for p, v in t.var.items()}
    regime = denied_regime(t, [f"+{names[1]} -{names[3]}"])
    assert regime == (("denied",), ((1, 2), (-1, 3)))
    free = Projections(t, [((), t.zfc_clauses)]).maximum()
    denied = Projections(t, [((), t.zfc_clauses), regime]).maximum()
    assert denied.upper == free.upper - 1
    with pytest.raises(ValueError):
        denied_regime(t, ["+missing"])


def test_tools_choose_axes_among_the_counted_properties(tmp_path, monkeypatch, capsys):
    """An uncounted property restricts the others but is never an axis or part of "all"."""
    sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
    import cube_bound as cube_tool
    import profile_dag as dag_tool

    for folder in ("properties", "theorems"):
        (tmp_path / folder).mkdir()
    for pid in "abc":
        forms = dict.fromkeys(("adjective", "predicate", "negation", "plural", "plural_negation"), pid)
        meta = dict(name=pid, lean=f"{pid.upper()} X", forms=forms)
        if pid == "c":
            meta |= dict(role="secondary", counted=False)
        (tmp_path / "properties" / f"{pid}.md").write_text("---\n" + yaml.safe_dump(meta) + "---\n")
    for a, b in ("ac", "cb"):
        meta = dict(name=a + b, kind="implication", hypotheses=[a], conclusion=b, status="lean", lean="test")
        (tmp_path / "theorems" / f"{a}{b}.md").write_text("---\n" + yaml.safe_dump(meta) + "---\n")
    c = load_content(tmp_path)
    assert not c.problems

    monkeypatch.setattr(cube_tool, "load_content", lambda **_: c)
    monkeypatch.setattr(sys, "argv", ["cube_bound.py"])
    cube_tool.main()
    report = json.loads(capsys.readouterr().out)
    assert report["properties"] == 2
    # a -> c -> b leaves no full square on a and b.
    (branch,) = report["branches"]
    assert branch["allowed"] == 2 and branch["upper"] == 1

    monkeypatch.setattr(dag_tool, "load_content", lambda **_: c)
    for props in ("all", "main"):
        assert dag_tool.main(["--json", "region", "--props", props]) == 0
        assert json.loads(capsys.readouterr().out)["u_zfc"] == 3
