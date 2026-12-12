"""The executable catalogue must match the certified construction plan."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_catalogue as catalogue  # noqa: E402


def test_concrete_catalogue():
    gen = catalogue.compact
    plan = gen.plan()
    recipes = catalogue.recipes(plan)
    assert catalogue.OUTPUT.read_text() == catalogue.generate(plan)
    assert recipes.keys() <= gen.doubles.allowed()
    seen = set()
    kinds = Counter()
    for w, term in recipes.items():
        if w in plan.direct:
            assert term == ".ofCode " + gen.row(plan.direct[w])
            kinds["code"] += 1
        elif w in plan.pairs:
            x, y = plan.pairs[w]
            assert x in seen and y in seen
            assert term.startswith(f"Certified.pair (t := {w})")
            assert gen.row(plan.direct[x]) in term and gen.row(plan.direct[y]) in term
            kinds["pair"] += 1
        else:
            op, x = next((op, edges[w]) for op, edges in (
                ("cap", plan.caps), ("double", plan.copies), ("twins", plan.twins)) if w in edges)
            assert x in seen
            assert term == f".{op} row{x} {gen.CHECK}"
            kinds[op] += 1
        seen.add(w)
    assert kinds == dict(code=144, pair=139, double=199, twins=290, cap=660)
    for edges in (plan.caps, plan.copies, plan.twins):
        assert all(target in seen for target, source in edges.items() if source in seen)
