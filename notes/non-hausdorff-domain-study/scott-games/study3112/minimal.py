"""Upper and lower bounds on the number of rules for the domain extensions.

Run check.py as well. This finite check uses the resulting profile sets.
Nothing is assumed about which implications a shorter list would use.
"""

import csv
import json
from collections import Counter, defaultdict
from itertools import combinations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
NAMES = (HERE / "properties.txt").read_text().split()
assert len(NAMES) == 28
(TD, T1, KC, T2, D, WF, SOBER, ALEX, SCOTT, B, C, CORE, COMPACT, LOCAL,
 CB, COHERENT, NOETH, ZERO, FINITE, COUNT, FIRST, SECOND, BAIRE, Q, M, G, P, W) = range(28)
FIVE = {"0000", "1000", "0010", "1110", "1111"}
ALL = {format(i, "04b") for i in range(16)}

# Every rule is a list of premises followed by one conclusion.
CHOQUET = (FIRST, D, SCOTT, LOCAL, G)
SPECIAL = (FIRST, CB, SCOTT, D, G)
BASIS = (W, SCOTT, CB, FIRST)
LOCAL_GAME = (W, SCOTT, CORE, FIRST)

FOUR_RULES = [(M, Q), (M, G), (Q, G, M), (P, M)]
PR_RULES = [
    (ALEX, Q), (SECOND, Q), (C, D, G), SPECIAL, (Q, FIRST), (COMPACT, T1, Q, SECOND),
    (LOCAL, WF, Q, G), (G, BAIRE), (G, TD, FIRST), (G, TD, SOBER), (D, G, SOBER),
    (CORE, G, LOCAL), (COUNT, G, FIRST), (COMPACT, T1, G, SECOND), (M, SOBER),
    (SECOND, G, P), (P, SECOND)
]
W_RULES = [
    (FIRST, W), (W, COUNT, FIRST), (W, C, FIRST), (W, G, FIRST),
    BASIS, (W, WF, SOBER), (W, CORE, COHERENT, D, LOCAL), (W, WF, T1, COHERENT, T2)
]


def profile_sets():
    recipes = json.loads((HERE / "extended.json").read_text())["witnesses"]
    zfc = {e["pattern"] for e in recipes}
    other = set()
    with (HERE / "decisions.tsv").open() as f:
        for r in csv.DictReader(f, delimiter="\t"):
            if r["status"] == "ZFC":
                zfc.add(r["pattern"])
            elif r["status"] == "independent":
                other.add(r["pattern"])
    assert (len(zfc), len(other)) == (2200, 32)
    return zfc, zfc | other


def load_certificates():
    bad = defaultdict(set)
    with (HERE / "lower.tsv").open() as f:
        for r in csv.DictReader(f, delimiter="\t"):
            key = (r["case"], r["kind"], r["suffix"])
            bad[key].add(r["pattern"])
    return bad


def fails(x, rule):
    return x[rule[-1]] == "0" and all(x[i] == "1" for i in rule[:-1])


def lower_bound(rows, kind, zfc):
    # The matrices are tiny. Represent a set of coordinates by a bit mask.
    goods = tuple(int(t, 2) for t in zfc)
    for x, y in combinations(map(lambda w: int(w, 2), rows), 2):
        shared = x & y
        if kind == "clause":
            # A clause false on x and y must be false on all words between them.
            assert any((t & shared) == shared and (t | (x | y)) == (x | y) for t in goods)
        else:
            # If the common positive bits are premises, the strongest possible
            # conclusion is the intersection of all positive extensions.
            forced = -1
            for t in goods:
                if (t & shared) == shared:
                    forced &= t
            assert (forced & x) == forced or (forced & y) == forced


def verify(title, universe, goal, zfc, rules, bad, kind):
    assert zfc <= goal <= universe
    assert {x for x in universe if not any(fails(x, r) for r in rules)} == goal
    number = len(rules) if kind == "clause" else len({frozenset(r[:-1]) for r in rules})
    assert len(bad) == number and bad <= universe - goal
    lower_bound(bad, kind, zfc)
    print(f"{title:<22} {kind:<9} {len(universe):5} inputs  {len(goal):4} outputs  min {number}")


def main():
    assert __debug__, "Run without -O"
    zfc, admissible = profile_sets()
    z27 = {p[:27] for p in zfc}
    a27 = {p[:27] for p in admissible}
    base = {p[:23] for p in a27}
    assert (len(z27), len(a27), len(base)) == (1969, 1973, 1494)
    certs = load_certificates()
    w_trial = {u + w for u in a27 for w in "01"}
    violations = Counter(tuple(i for i, r in enumerate(W_RULES) if fails(p, r)) for p in w_trial)
    assert [violations[i,] for i in range(8)] == [1293, 191, 26, 42, 15, 28, 12, 8]
    assert violations[()] == 2232
    assert {p for p in w_trial if all(not fails(p, r) for i, r in enumerate(W_RULES)
                                       if i not in (3, 4))} == (
        set((HERE / "pending.txt").read_text().split()) |
        {e["pattern"] for e in json.loads((HERE / "extended.json").read_text())["witnesses"]}
    )
    assert Counter((fails(p, LOCAL_GAME), fails(p, CHOQUET)) for p in admissible) == {
        (False, False): 2200, (True, False): 28, (False, True): 4,
    }
    for case in ("not-S", "S"):
        goal = zfc if case == "S" else admissible
        goal27 = {p[:27] for p in goal}
        wr = list(W_RULES)
        pr = list(PR_RULES)
        if case == "S":
            wr.remove(BASIS)
            wr.append(LOCAL_GAME)
            pr.remove(SPECIAL)
            pr.append(CHOQUET)
        for kind in ("clause", "positive"):
            cert = certs[case, kind, "all"]
            # Start from the 1,973 profiles, including the four conditional ones.
            wbad = {p for p in cert if p[:-1] in a27}
            verify(f"{case} W only", w_trial, goal, zfc, wr + ([CHOQUET] if case == "S" else []),
                   wbad, kind)
            for suffix, choices in (("five", FIVE), ("all", ALL)):
                trial = {b + v for b, v in product(base, choices)}
                extra = FOUR_RULES if suffix == "all" else []
                if kind == "positive":
                    bad = certs[case, kind, suffix]
                else:
                    bad = {p for p in cert if p[23:27] in choices}
                bad27 = {p[:27] for p in bad} - goal27
                verify(f"{case} 27 {suffix}", trial, goal27, z27, pr + extra, bad27, kind)
                verify(f"{case} 28 {suffix}", {p + w for p in trial for w in "01"},
                       goal, zfc, pr + extra + wr, bad, kind)


if __name__ == "__main__":
    main()
