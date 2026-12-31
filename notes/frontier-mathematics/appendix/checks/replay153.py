"""Check the explicit positive certificate for the double in 153a. Python 3, no dependencies.

One copy's obstruction is a separate mathematical argument, not a computational claim.
"""

import itertools
import sys
from collections import Counter
from pathlib import Path

face = frozenset


def span(facets):
    return {
        face(t)
        for s in facets
        for k in range(1, len(s) + 1)
        for t in itertools.combinations(s, k)
    }


def counts(K):
    return tuple(sorted(Counter(map(len, K)).items()))


def v(r, name):
    return (
        name
        if name in ("o", "p1", "q1", "a1", "p2", "q2", "a2")
        else str(r) + "." + name
    )


def wheel(r, i):
    return ["o", v(r, "p" + str(i)), v(r, "q" + str(i))]


def rim(S):
    return list(zip(S, S[1:] + S[:1]))


def ends(r, i):
    return [v(r, f"a{i}"), v(r, f"b{i}")] if i else [v(r, "z1"), v(r, "z2")]


def new_copy(r):
    facets = set()
    disks = {}

    def add(name, start, stop, extra):
        # walk o, start, mid, stop, mid, start, mid, stop, ... , o
        mid = v(r, name + ".mid")
        w = ["o", start, mid, stop, mid, start, mid, stop] + extra
        assert w[-1] == "o"
        w = w[:-1]
        u = [v(r, name + ".u" + str(k)) for k in range(len(w))]
        c = v(r, name + ".c")
        B = set()
        for (a, b), (j, t) in zip(rim(w), rim(u)):
            assert a != b
            B.update([face([a, b, j]), face([b, j, t]), face([c, j, t])])
        assert len(B) == 3 * len(w)
        assert not (facets & B)
        occ = Counter(face(edge) for edge in rim(w))
        for e in span(B):
            if len(e) == 2:
                assert sum(e < t for t in B) == occ.get(e, 2)
        disks[r, name] = B
        facets.update(B)
        return (u[0], u[-1])

    for i in range(3):
        for e in rim(wheel(r, i)):
            facets.add(face(ends(r, i) + list(e)))
    for i in [1, 2]:
        j = add(f"G{i}", v(r, f"z{i}"), "o", [])
        for side, apex, node in zip("ab", ends(r, i), j):
            chords = ["o"] + wheel(r, i)[1:] + ["o"] + wheel(r, 0)[1:] + ["o"]
            add(f"H{i}{side}", apex, node, chords)
    return span(facets), disks


def glue():
    (P, d1), (Q, d2) = map(new_copy, [1, 2])
    common = span({face([f"a{i}", *e]) for i in (1, 2) for e in rim(wheel(1, i))})
    assert P & Q == common
    for X in P, Q:
        assert counts(X) == ((1, 95), (2, 322), (3, 237), (4, 9))
        assert {s for s in X if all(face([a]) in common for a in s)} == common
    return P | Q, common, {**d1, **d2}


def collapse(K, base, top):
    assert base and base in K and top in K
    assert len(top) == len(base) + 1 and base < top
    assert [t for t in K if base < t] == [top]
    K.difference_update((base, top))


def solution():
    K, A, disks = glue()
    initial = counts(K)
    log = []

    def step(base, top):
        base, top = face(base), face(top)
        collapse(K, base, top)
        log.append((base, top))

    def keep(r, i, y):
        (x,) = set(ends(r, i)) - {y}
        S = wheel(r, i)
        for a, b in rim(S):
            step([a, b, x], [a, b, x, y])
        for a in S[1:]:
            step([a, x], [a, x, y])
        step([x, y], ["o", x, y])

    def peel(r, name, start):
        triangles = disks[r, name].copy()
        if name.startswith("G"):
            protected = {face(["o", v(r, name + ".u" + k)]) for k in ["0", "6"]}
        else:
            protected = set()
        edge = face(["o", start])
        (target,) = [t for t in triangles if edge < t]
        step(edge, target)
        triangles.remove(target)
        interior = {
            e
            for e in span(disks[r, name])
            if len(e) == 2 and sum(e < t for t in disks[r, name]) == 2
        } - protected
        while triangles:
            edge, target = next(
                (b, tri)
                for b in sorted(interior & K, key=sorted)
                if sum(b < t for t in K) == 1
                for tri in triangles
                if b < tri
            )
            step(edge, target)
            triangles.remove(target)
        assert protected <= K

    for r, s in [(1, 2), (2, 1)]:
        keep(r, 0, v(r, f"z{r}"))
        peel(r, f"G{s}", v(r, f"z{s}"))
    for i, s in [(1, 2), (2, 1)]:
        keep(i, i, f"a{i}")
        keep(s, i, v(s, f"b{i}"))
    for i, s in [(1, 2), (2, 1)]:
        for t, k in [("a", 0), ("b", 6)]:
            peel(s, f"H{i}{t}", v(s, f"G{i}.u{k}"))
        for t in "ab":
            peel(i, f"H{i}{t}", v(i, t + str(i)))
    for r in (1, 2):
        for i, y in [(0, v(r, f"z{r}")), (3 - r, v(r, f"b{3 - r}"))]:
            for a, b in rim(wheel(r, i)):
                step([a, b], [a, b, y])
        peel(r, f"G{r}", v(r, f"z{r}"))
    graph = counts(K)
    assert max(map(len, K)) == 2
    while len(K) > 1:
        leaf = next(
            b
            for b in sorted(K, key=sorted)
            if len(b) == 1 and sum(b < t for t in K) == 1
        )
        (edge,) = [t for t in K if leaf < t]
        step(leaf, edge)
    assert len(next(iter(K))) == 1
    return initial, counts(A), graph, log


def replay(log):
    K = glue()[0]
    for pair in log:
        collapse(K, *pair)
    assert len(K) == 1 and len(next(iter(K))) == 1


if __name__ == "__main__":
    initial, sub, graph, log = solution()
    replay(log)
    print("A", sub, "Double", initial, "Graph", graph, "Steps", len(log))
    path = Path(__file__).with_name("153-double.tsv")
    if "--write" in sys.argv:
        path.write_text(
            "free\tmaximal\n"
            + "".join(
                " ".join(sorted(a)) + "\t" + " ".join(sorted(b)) + "\n" for a, b in log
            )
        )
    replay(
        [
            tuple(face(w.split()) for w in line.split("\t"))
            for line in path.read_text().splitlines()[1:]
        ]
    )
