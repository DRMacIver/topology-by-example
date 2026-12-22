"""Rank the smallest signed combinations that no recorded T0 space realises. See README.md.

Run from the repository root:

    uv run python notes/compactness-selection-games-study/obligations.py [COUNT]

Every pair or triple of signs listed is consistent with the recorded theorems, and holds in no
ZFC space of the catalogue, no recorded compound example and no finite sum of these (partial rows
included). The two counts are the candidates without a selected witness that it occurs in, first
those not covered by the earlier lines. The choice is greedy. Each line asks for a theorem or an
example. A combination realised only by spaces with unknown values is not listed, so the last
line also counts the candidates that wait for such values or for a wider combination.
"""

from itertools import combinations
import sys

from topology_by_example.content import load_content
from topology_by_example.finite_sums import sum_laws
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf
from topology_by_example.profile_seeds import compound_rows, named_rows

STUDY = "compactness-selection-games"


def main(count):
    c = load_content()
    s = c.slices[STUDY]
    props = s.properties
    n = len(props)
    full = (1 << n) - 1
    witnessed = {int(w["pattern"][::-1], 2) for w in s.sparse.manifest["witnesses"]}
    missing = sorted(set(s.sparse.candidates) - witnessed)
    # Literal i is property i, literal n + i its negation.
    rows = [w | (~w & full) << n for w in missing]
    known = [v for _, zfc, v in named_rows(c) if zfc] + [v for _, v in compound_rows(c)]
    spaces = {
        sum(1 << (i if v[p] else n + i) for i, p in enumerate(props) if p in v)
        for v in known if all(v.get(a) for a in s.ambient)
    }

    def columns(masks):
        return [int("".join("1" if m >> i & 1 else "0" for m in masks), 2) for i in range(2 * n)]

    rows_known = sorted(spaces)
    spaces, live = columns(rows_known), columns(rows)
    # A nonempty sum has the conjunctive properties exactly when both summands do. T0 is one of
    # them. For the reflected ones the sum still fails when a summand does.
    with OperatorEngine(c, extract_theory_cnf(c), only={"sum"}) as engine:
        conjunctive = {p for p, law in sum_laws(engine, (*props, *s.ambient)).items() if law}
        op, var, sat = engine.operators["sum"], engine.theory.var, engine._solver("sum")
        nonempty = [-op.var_for(a, var["empty-space-property"]) for a in ("arg1", "arg2")]
        reflected = {
            p for p in props
            if not any(sat.solve(assumptions=[*nonempty, op.var_for("result", var[p]), -op.var_for(a, var[p])])
                       for a in ("arg1", "arg2"))
        }
    assert conjunctive >= set(s.ambient)

    def realised(q):
        common = -1
        for i in q:
            common &= spaces[i]
        if common:
            return True
        # Every summand has the positive signs, and each negative sign needs one summand.
        if any(props[i % n] not in (conjunctive if i < n else reflected) for i in q):
            return False
        common = (1 << len(rows_known)) - 1
        for i in q:
            if i < n:
                common &= spaces[i]
        return all(common & spaces[i] for i in q if i >= n)

    print("not known to pass to sums:", ", ".join(p for p in props if p not in conjunctive))
    print("not known to pass to summands:", ", ".join(p for p in props if p not in reflected) or "none")
    pairs = [q for q in combinations(range(2 * n), 2) if not realised(q)]
    paired = set(pairs)
    triples = [
        q for q in combinations(range(2 * n), 3)
        if not any(e in paired for e in combinations(q, 2)) and not realised(q)
    ]
    supports = {}
    for q in pairs + triples:
        m = live[q[0]] & live[q[1]] & (live[q[2]] if len(q) == 3 else live[q[0]])
        if m:
            supports[q] = m
    print(f"{len(s.sparse.candidates)} candidates, {len(witnessed)} realised, {len(missing)} without an example")
    left = (1 << len(rows)) - 1
    for _ in range(count):
        q = max(supports, key=lambda k: (supports[k] & left).bit_count(), default=None)
        if q is None or not supports[q] & left:
            break
        signs = ", ".join(props[i] if i < n else "not " + props[i - n] for i in q)
        print(f"{(supports[q] & left).bit_count():6} {supports[q].bit_count():6}  {signs}")
        left &= ~supports[q]
    print(f"{left.bit_count()} without any unrealised pair or triple left")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 20)
