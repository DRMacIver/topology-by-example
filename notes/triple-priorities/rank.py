"""Rank triple gaps, replay the previous interval and measure joint coverage.

Run after prepare.py. Only the optional --exact pass needs pyganak.
"""

import argparse
import csv
import heapq
import itertools
import json
from collections import Counter
from functools import cache
from pathlib import Path

import numpy as np
from pysat.solvers import Solver
from sklearn.ensemble import HistGradientBoostingClassifier

r = Path("work/triples")


def read(k):
    return json.loads((r / k).read_text())


@cache
def signed_names():
    return [sign + prop for prop in read("props") for sign in ("", "~")]


def label(q):
    names = signed_names()
    return " ".join(names[i] for i in q)


def encode(x):
    return 2 * (abs(x) - 1) + (x < 0)


def bits(data):
    m = [0] * 610
    for j, row in enumerate(data):
        bit = 1 << j
        for l in row:
            m[encode(l)] |= bit
    return m


def sample(path, n=32768, skip=0):
    a = np.fromfile(path, dtype=np.uint8, count=n * 305, offset=skip * 305).reshape(-1, 305)
    assert len(a) == n
    s = np.empty((610, len(a)), dtype=bool)
    s[::2] = a.T
    s[1::2] = ~s[::2]
    return s


def cover(Q, S):
    hits = np.zeros(S.shape[1], bool)
    for a, b, c in Q:
        hits |= S[a] & S[b] & S[c]
    return hits.mean()


def features(prefix, rows):
    """Symmetric statistics of a signed gap, using only its own date’s data."""
    records = read(prefix + "named")
    support = bits(records.values())
    n = len(records)
    # Incidence of property pairs in short rules of the SAT theory.
    adj = np.zeros((305, 305))
    for cl in read(prefix + "base"):
        for a, b in itertools.permutations(cl, 2):
            adj[abs(a) - 1, abs(b) - 1] += 1 / (len(cl) - 1)
    d = adj.sum(axis=1)
    norm = adj / (np.linalg.norm(adj, axis=1, keepdims=True) + 1e-9)
    near = norm @ norm.T
    u = np.array([x.bit_count() for x in support])
    both = np.array([[(x & y).bit_count() for y in support] for x in support])
    out = {}

    def stats(name, t):
        a, b, c = np.sort(t, axis=1).T
        out.update({name + "Low": a, name + "Mid": b, name + "High": c})

    out["negative"] = (rows % 2).sum(axis=1)
    a = rows
    b, c = np.roll(a, 1, axis=1), np.roll(a, 2, axis=1)
    single = u[a]
    pair = both[b, c]
    missing = np.array(
        [
            [
                ((support[j] & support[k]) & ~(support[i] | support[i ^ 1])).bit_count()
                for i, j, k in ((x, y, z), (y, x, z), (z, x, y))
            ]
            for x, y, z in rows.tolist()
        ]
    )
    opp = pair - missing
    odds = (single + 1) / (u[a ^ 1] + 1)
    stats("freq", np.log(single / n))
    stats("odds", np.log(odds))
    stats("unknown", np.log1p(n - single - u[a ^ 1]))
    stats("pairs", np.log(pair / n))
    stats("known-opposite", np.log1p(opp))
    stats("miss", np.log1p(missing))
    stats("miss-rate", np.log((missing + 1) / (pair + 2)))
    stats("lift", np.log(pair * n / u[b] / u[c]))
    stats("subset", np.log((pair + 1) / (np.minimum(u[b], u[c]) + 2)))
    stats("expect", np.log(pair * single / n))
    stats("direct", np.log1p(adj[b // 2, c // 2]))
    stats("indirect", near[b // 2, c // 2])
    stats("degree", np.log1p(d[a // 2]))
    out["kirkwood"] = np.log(pair / single).sum(axis=1) + np.log(n)
    out["gap"] = missing.sum(axis=1) / (pair.min(axis=1) + missing.sum(axis=1))
    return np.column_stack(list(out.values())), pair.min(axis=1)


def extra(X, q, ms, path):
    """Add estimated ZFC model frequencies and their conditional ratios."""
    arr = np.fromfile(path, dtype=np.uint8, count=32768 * 305).reshape(-1, 305)
    u = np.zeros((610, len(arr)), dtype=np.float32)
    u[::2] = arr.T
    u[1::2] = 1 - arr.T
    pair = (u @ u.T) / len(arr)
    marginal = np.diag(pair)
    p = marginal[q]
    both = pair[np.roll(q, 1, axis=1), np.roll(q, 2, axis=1)]

    def log(x):
        return np.log(x + 1 / 32768)

    return np.column_stack(
        (
            X,
            log(ms),
            np.sort(log(p), axis=1),
            np.sort(log(both), axis=1),
            np.sort(log(ms[:, None]) - log(both), axis=1),
            np.sort(log(ms[:, None]) - log(p) - log(both), axis=1),
        )
    )


def booster():
    return HistGradientBoostingClassifier(
        max_iter=75,
        max_leaf_nodes=9,
        min_samples_leaf=160,
        l2_regularization=12,
        random_state=43,
        early_stopping=False,
    )


def literals(q):
    return [int(i // 2 + 1) * (-1 if i % 2 else 1) for i in q]


def same_chain(s, qs, marks, q, mask):
    def implies(a, b):
        return all(x in a or not s.solve(assumptions=a + [-x]) for x in b)

    for prev, m in zip(qs, marks):
        shared = m & mask
        if (shared == m and implies(prev, q)) or (shared == mask and implies(q, prev)):
            return True
    return False


def pick(S, Q, w, mass, clauses, k=1000, discount=0.5):
    """Lazy greedy selection. Both the marginal and the pair discount only decrease.

    A sample can disprove inclusion. Consult SAT for all remaining possible
    inclusions so a selected conjunction never entails a second one.
    """
    s = Solver(name="m22", bootstrap_with=clauses)
    remaining = np.ones(S.shape[1])
    heap = [(-wt * frac, i, 0) for i, (wt, frac) in enumerate(zip(w, mass))]
    heapq.heapify(heap)
    pairs = np.zeros((610, 610), int)
    qs, marks = [], []
    taken = []
    skips = 0
    while len(taken) < k:
        _neg, i, t = heapq.heappop(heap)
        a, b, c = Q[i]
        matches = S[a] & S[b] & S[c]
        if t < len(taken):
            penalty = discount ** int(pairs[a, b] + pairs[a, c] + pairs[b, c])
            gain = w[i] * np.sum(remaining * matches) / len(remaining)
            heapq.heappush(heap, (-gain * penalty, i, len(taken)))
            continue
        q = literals(Q[i])
        marker = int.from_bytes(np.packbits(matches[:32768]), "little")
        if same_chain(s, qs, marks, q, marker):
            skips += 1
            continue
        qs.append(q)
        marks.append(marker)
        remaining[matches] *= 1 - w[i]
        pairs[a, b] += 1
        pairs[a, c] += 1
        pairs[b, c] += 1
        taken.append(i)
    print("skipped", skips, "scenario", round(1 - remaining.mean(), 5))
    s.delete()
    return np.array(taken)


def select_and_write(Q, M, counts, w, destination):
    readnamed = read("named")
    adj = w * counts / (counts + 20)
    S = np.hstack([sample(r / (k + "samples")) for k in "zc"])
    ix = pick(S, Q, adj * 0.1, M.mean(axis=1), read("base"))
    Q, adj, w, counts = Q[ix], adj[ix], w[ix], counts[ix]
    labels = [label(q).split() for q in Q]
    print(
        "fewest named pair",
        np.quantile(counts, [0, 0.1, 0.5, 0.9, 1]),
        "mean score",
        w.mean(),
        "sum",
        adj.sum(),
    )
    print(
        "properties",
        len(set(Q.ravel() // 2)),
        Counter(x for row in labels for x in row).most_common(10),
    )
    # Keep independent holdout rows for reporting.
    out = []
    for key in "zc":
        A = sample(r / (key + "samples"), 167232, 32768)
        mass = []
        survival = np.ones((3, A.shape[1]))
        for j, (a, b, c) in enumerate(Q):
            hits = A[a] & A[b] & A[c]
            marginal = 100 * (survival[1] * hits).mean() * adj[j] * 0.1
            survival[:, hits] *= 1 - np.array([0.035, 0.1, 0.2])[:, None] * adj[j]
            mass.append([hits.mean() * 100, marginal])
            if j + 1 in (1, 10, 25, 50, 100, 250, 500, 1000):
                print(key, j + 1, ((1 - survival.mean(axis=1)) * 100).round(4))
        print("standalone %", np.quantile(np.array(mass)[:, 0], [0, 0.5, 1]))
        out.append(np.array(mass))
    named = bits(readnamed.values())
    known = read("zall")
    keys = sorted(known, key=lambda k: (k not in readnamed, k.startswith("TBE-"), len(k), k))
    m = bits([known[k] for k in keys])

    def witness(i, j):
        hits = m[i] & m[j]
        assert hits
        return keys[(hits & -hits).bit_length() - 1]

    with destination.open("w", newline="") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(
            [
                "rank",
                "a",
                "b",
                "c",
                "zfc_pct",
                "cons_pct",
                "exclusion_score",
                "adjusted_score",
                "zfc_marginal_pp",
                "cons_marginal_pp",
                "min_pair_support",
                "one_unknown",
                "ab",
                "ac",
                "bc",
            ]
        )
        for j, (a, b, c) in enumerate(Q):
            gaps = sum(
                (named[i] & named[k] & ~(named[l] | named[l ^ 1])).bit_count()
                for i, k, l in [(a, b, c), (a, c, b), (b, c, a)]
            )
            writer.writerow(
                [
                    j + 1,
                    *labels[j],
                    *(
                        f"{x:.6f}"
                        for x in [
                            out[0][j, 0],
                            out[1][j, 0],
                            w[j],
                            adj[j],
                            out[0][j, 1],
                            out[1][j, 1],
                        ]
                    ),
                    counts[j],
                    gaps,
                    witness(a, b),
                    witness(a, c),
                    witness(b, c),
                ]
            )
    return Q


def informal_leads():
    """Withhold likely construction targets. These are guesses, never SAT rules."""
    names = signed_names()
    known = read("zall")

    def extend(space, *guesses):
        """Screen consequences of the guesses without adding them to the theory."""
        assumptions = known[space] + literals([names.index(g) for g in guesses])
        with Solver(name="m22", bootstrap_with=read("base")) as solver:
            assert solver.solve(assumptions=assumptions)
            model = solver.get_model()
            return {
                names[encode(x)] for x in model if not solver.solve(assumptions=assumptions + [-x])
            }

    circles = extend("descending-circles", "path-connected", "first-countable")
    quotient = extend("antipodal-sequences", "locally-contractible", "semilocally-simply-connected")
    arms = {"path-connected", "semi-hausdorff", "~arc-connected", "~injectively-path-connected"}
    return circles, quotient, arms


def keep(q, leads):
    signs = set(label(q).split())
    if any(signs <= lead for lead in leads):
        return False
    # Additional groups with plausible routes to constructions.
    alg = {
        "abelian-fundamental-group",
        "torsion-free-fundamental-group",
        "finite-fundamental-group",
        "trivial-first-homology",
        "aspherical",
        "rationally-acyclic",
        "acyclic",
        "torsion-free-homology",
        "finitely-generated-homology",
        "finitely-generated-fundamental-group",
    }
    if all(s.lstrip("~") in alg for s in signs):
        return False
    if {"baire", "~strongly-choquet"} <= signs:
        return False
    return not (
        any("k-menger" in s or "k-rothberger" in s for s in signs)
        and "has-nontrivial-convergent-sequence" in signs
    )


def triples(file):
    return np.fromfile(r / file, dtype=np.uint16).reshape(-1, 3).astype(int)


def frequencies(Q, S):
    cols = [int.from_bytes(x, "little") for x in np.packbits(S, axis=1)]
    return (
        np.array([(cols[i] & cols[j] & cols[k]).bit_count() for i, j, k in Q.tolist()]) / S.shape[1]
    )


def training(rev):
    y = np.fromfile(r / rev / "outcomes", dtype=np.int16)
    Q = triples(rev + "/gaps")[y >= 0]
    X, _ = features(rev + "/", Q)
    path = r / rev / "train"
    m = frequencies(Q, sample(path))
    return extra(X, Q, m, path), y[y >= 0]


def count(clauses):
    import pyganak

    solver = pyganak.Counter(verbose=0)
    solver.new_vars(305)
    solver.add_clauses(clauses)
    return int(solver.count())


def replay(rev, model, exact):
    # At the earlier date, only named gaps and the ZFC formula are used.
    S = sample(r / rev / "train")
    T = sample(r / rev / "eval", 100000)
    Q = triples(rev + "/gaps")
    Y = np.fromfile(r / rev / "outcomes", dtype=np.int16)
    mass = frequencies(Q, S)
    ix = mass >= 25 / 32768
    Q, Y, mass = Q[ix], Y[ix], mass[ix]
    assert (Y != -2).all()
    X, n = features(rev + "/", Q)
    w = model.predict_proba(extra(X, Q, mass, r / rev / "train"))[:, 1]

    def report(name, indices):
        resolved = Q[indices][Y[indices] == 1]
        print(name, Counter(Y[indices].tolist()), "measured", cover(resolved, T))
        return resolved

    def best(score):
        return np.argsort(-score, kind="stable")[:1000]

    print("Historical pool", len(Y))
    report("mass", best(mass))
    report("score", best(w))
    report("product", best(w * mass))
    ix = w >= 0.1
    weights = (w * n / (n + 20)) * 0.1
    base = read(rev + "/base")
    report("adjusted, without overlap discount", np.flatnonzero(ix)[best((weights * mass)[ix])])
    selected = pick(S, Q[ix], weights[ix], mass[ix], base)
    resolved = report("portfolio", np.flatnonzero(ix)[selected])
    if exact:
        blocks = [[-l for l in literals(q)] for q in resolved]
        print("replay counts", count(base), count(base + blocks), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--exact", action="store_true")
    args = parser.parse_args()
    old, middle = "85a400e97", "6e90a6575"
    X, y = training(old)
    replay(middle, booster().fit(X, y), args.exact)
    X2, y2 = training(middle)
    model = booster().fit(np.vstack([X, X2]), np.r_[y, y2])
    # Retain a deterministic order for otherwise tied heap entries.
    Q = triples("gaps")
    M = np.column_stack([frequencies(Q, sample(r / (key + "samples"))) for key in "zc"])
    eligible = M.sum(axis=1) >= 50 / 32768
    Q, M = Q[eligible], M[eligible]
    order = np.argsort(-(M.sum(axis=1) * 32768).astype(int))
    final = set(map(tuple, triples("finalpool").tolist()))
    leads = informal_leads()
    order = order[[tuple(q) in final and keep(q, leads) for q in Q[order].tolist()]]
    Q, M = Q[order], M[order]
    X, n = features("", Q)
    w = model.predict_proba(extra(X, Q, M[:, 0], r / "zsamples"))[:, 1]
    ix = w >= 0.1
    print("after construction guesses", len(ix), "eligible", ix.sum())
    chosen = select_and_write(Q[ix], M[ix], n[ix], w[ix], r / "triples.csv")
    if args.exact:
        for name in ("base", "cons"):
            clauses = read(name)
            print(
                name,
                "models",
                count(clauses),
                "first triple",
                count(clauses + [[x] for x in literals(chosen[0])]),
                flush=True,
            )


if __name__ == "__main__":
    main()
