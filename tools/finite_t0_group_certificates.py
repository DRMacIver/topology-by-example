"""Kernel-checkable certificates for finitely presented groups.

Generates the data checked by `lean/TopologyByExample/Wip/FiniteT0FullGroupCert*.lean`:

* derivations (tables of lemmas, each a product of conjugates of relators and earlier lemmas),
  found by Knuth--Bendix completion with proofs over the shortlex order;
* membership claims, triviality, abelian and perfect certificates;
* coset tables of normal forms (order at most n);
* permutation representations (packed numerals), transitivity trees, non-commuting and
  non-trivial witnesses (order at least n, nonabelian, torsion);
* homomorphisms onto Z and to 2x2 integer matrices (infinite groups);
* Tietze isomorphisms between two presentations.

Words are tuples of letters: `2*s` is generator `s`, `2*s+1` its inverse. A factor is a triple
`(conj, src, neg)` with value `conj * table[src]^(+-1) * conj^-1`. The Python checker mirrors the
Lean checker exactly (stack-based free reduction), so a certificate accepted here is accepted by
`decide +kernel` (up to resource limits).

Usage: uv run tools/finite_t0_group_certificates.py [--out FILE] [--check] [--big]
"""

from __future__ import annotations

import argparse
import heapq
import itertools
import sys
from collections import defaultdict, deque
from dataclasses import dataclass, field
from pathlib import Path

CHUNK = 16

Word = tuple[int, ...]
Factor = tuple[Word, int, bool]


# ---------------------------------------------------------------------------
# Words


def inv_letter(l: int) -> int:
    return l + 1 - 2 * (l % 2)


def inv_word(w) -> Word:
    return tuple(inv_letter(l) for l in reversed(w))


def push(stack: list[int], l: int) -> None:
    if stack and inv_letter(stack[-1]) == l:
        stack.pop()
    else:
        stack.append(l)


def free_reduce(w) -> Word:
    s: list[int] = []
    for l in w:
        push(s, l)
    return tuple(s)


def gen(s: int) -> int:
    return 2 * s


def parse_word(text: str, names: str) -> Word:
    """Parse e.g. "abAB" with `names` = "ab" (capital = inverse)."""
    out = []
    for ch in text:
        if ch in names:
            out.append(2 * names.index(ch))
        elif ch.lower() in names:
            out.append(2 * names.index(ch.lower()) + 1)
        else:
            raise ValueError(ch)
    return tuple(out)


def show_word(w, names: str) -> str:
    return "".join(names[l // 2] if l % 2 == 0 else names[l // 2].upper() for l in w) or "1"


@dataclass
class Pres:
    gens: int
    rels: list[Word]
    names: str = "abcdefgh"

    def with_commutators(self) -> "Pres":
        # the same order as `commWords` in Lean: all pairs (a, b)
        comms = [comm_word(a, b) for a in range(self.gens) for b in range(self.gens)]
        return Pres(self.gens, list(self.rels) + comms, self.names)


def comm_word(a: int, b: int) -> Word:
    return (2 * a, 2 * b, 2 * a + 1, 2 * b + 1)


# ---------------------------------------------------------------------------
# Derivations


@dataclass
class Derivation:
    """Table = relators then lemma targets; lemmas[i] = factors of table[nrels + i]."""

    pres: Pres
    lemma_targets: list[Word] = field(default_factory=list)
    lemma_factors: list[list[Factor]] = field(default_factory=list)

    @property
    def nrels(self) -> int:
        return len(self.pres.rels)

    def table(self) -> list[Word]:
        return [tuple(r) for r in self.pres.rels] + self.lemma_targets

    def add_lemma(self, target: Word, factors: list[Factor]) -> int:
        idx = self.nrels + len(self.lemma_targets)
        for f in factors:
            assert f[1] < idx
        self.lemma_targets.append(tuple(target))
        self.lemma_factors.append(list(factors))
        return idx

    def pruned(self, claims: list[list[Factor]]) -> tuple["Derivation", list[list[Factor]]]:
        """Keep only lemmas reachable from the claims; renumber."""
        n = self.nrels
        used = set()
        todo = [f[1] for fs in claims for f in fs]
        while todo:
            s = todo.pop()
            if s < n or s in used:
                continue
            used.add(s)
            todo.extend(f[1] for f in self.lemma_factors[s - n])
        order = sorted(used)
        remap = {i: i for i in range(n)}
        for k, s in enumerate(order):
            remap[s] = n + k
        new = Derivation(self.pres)
        for s in order:
            new.lemma_targets.append(self.lemma_targets[s - n])
            new.lemma_factors.append([(c, remap[src], neg) for (c, src, neg) in self.lemma_factors[s - n]])
        new_claims = [[(c, remap[src], neg) for (c, src, neg) in fs] for fs in claims]
        return new, new_claims


def push_factors(table: list[Word], factors: list[Factor], stack: list[int] | None = None) -> list[int]:
    s = [] if stack is None else stack
    for conj, src, neg in factors:
        for l in conj:
            push(s, l)
        w = table[src]
        if neg:
            for l in reversed(w):
                push(s, inv_letter(l))
        else:
            for l in w:
                push(s, l)
        for l in reversed(conj):
            push(s, inv_letter(l))
    return s


def derives(table: list[Word], bound: int, factors: list[Factor], w) -> bool:
    if any(f[1] >= bound for f in factors):
        return False
    s = push_factors(table, factors)
    for l in reversed(w):
        push(s, inv_letter(l))
    return not s


def check_derivation(d: Derivation) -> bool:
    table = d.table()
    for i, fs in enumerate(d.lemma_factors):
        idx = d.nrels + i
        if not derives(table, idx, fs, table[idx]):
            return False
    return True


def proves(d: Derivation, w, factors: list[Factor]) -> bool:
    return derives(d.table(), len(d.table()), factors, w)


def inverse_factors(fs: list[Factor]) -> list[Factor]:
    return [(c, s, not neg) for (c, s, neg) in reversed(fs)]


# ---------------------------------------------------------------------------
# Knuth--Bendix completion with proofs (shortlex)


def shortlex_key(w: Word):
    return (len(w), w)


class KnuthBendix:
    """Rules lhs -> rhs, each with factors whose product freely equals lhs * rhs^-1."""

    def __init__(self, pres: Pres, deriv: Derivation | None = None, max_rules: int = 5000):
        self.pres = pres
        self.deriv = deriv if deriv is not None else Derivation(pres)
        self.rules: dict[Word, tuple[Word, list[Factor]]] = {}
        self.max_rules = max_rules
        self.lengths: set[int] = set()

    # rewriting ---------------------------------------------------------------
    def rule_factor(self, lhs: Word, conj: Word) -> list[Factor]:
        rhs, proof = self.rules[lhs]
        return [(conj + c, s, neg) for (c, s, neg) in proof] if proof else []

    def reduce(self, w) -> tuple[Word, list[Factor]]:
        """Return (nf, factors) with w = prod(factors) * nf freely."""
        out: list[int] = []
        todo = list(reversed(w))
        factors: list[Factor] = []
        lengths = sorted(self.lengths)
        while todo:
            out.append(todo.pop())
            for L in lengths:
                if L > len(out):
                    break
                key = tuple(out[-L:])
                if key in self.rules:
                    rhs, _ = self.rules[key]
                    prefix = tuple(out[:-L])
                    factors.extend(self.rule_factor(key, prefix))
                    del out[-L:]
                    todo.extend(reversed(rhs))
                    break
        return tuple(out), factors

    # completion ---------------------------------------------------------------
    def materialize(self, lhs: Word, rhs: Word, proof: list[Factor]) -> list[Factor]:
        target = lhs + inv_word(rhs)
        if free_reduce(target) == () and not proof:
            return []
        if len(proof) == 1 and proof[0][0] == () and not proof[0][2] and \
                self.deriv.table()[proof[0][1]] == target:
            return proof
        idx = self.deriv.add_lemma(target, proof)
        return [((), idx, False)]

    def add_rule(self, lhs: Word, rhs: Word, proof: list[Factor]) -> None:
        self.rules[lhs] = (rhs, proof)
        self.lengths.add(len(lhs))

    def remove_rule(self, lhs: Word) -> None:
        del self.rules[lhs]
        self.lengths = {len(k) for k in self.rules}

    def complete(self, *, until: tuple[Word, ...] = ()) -> None:
        """Optionally stop once the requested words have proofs, even for infinite groups."""
        k = self.pres.gens
        for l in range(2 * k):
            self.add_rule((l, inv_letter(l)), (), [])
        pending: list = []
        counter = itertools.count()

        def push_eq(u, v, proof):
            heapq.heappush(pending, (max(len(u), len(v)), next(counter), tuple(u), tuple(v), proof))

        for i, r in enumerate(self.pres.rels):
            push_eq(tuple(r), (), [((), i, False)])
        while pending:
            if until and all(self.membership(w) is not None for w in until):
                return
            if len(self.rules) > self.max_rules:
                raise RuntimeError("Knuth-Bendix: too many rules")
            _, _, u, v, proof = heapq.heappop(pending)
            u2, fu = self.reduce(u)
            v2, fv = self.reduce(v)
            if u2 == v2:
                continue
            # u2 v2^-1 = fu^-1 * proof * fv
            p = inverse_factors(fu) + proof + fv
            if shortlex_key(u2) > shortlex_key(v2):
                lhs, rhs, pr = u2, v2, p
            else:
                lhs, rhs, pr = v2, u2, inverse_factors(p)
            pr = self.materialize(lhs, rhs, pr)
            # interreduce
            for other in list(self.rules):
                if other == lhs:
                    continue
                orhs, oproof = self.rules[other]
                if any(other[i:i + len(lhs)] == lhs for i in range(len(other) - len(lhs) + 1)):
                    self.remove_rule(other)
                    push_eq(other, orhs, oproof)
            self.add_rule(lhs, rhs, pr)
            for other in list(self.rules):
                orhs, oproof = self.rules[other]
                if any(orhs[i:i + len(lhs)] == lhs for i in range(len(orhs) - len(lhs) + 1)):
                    nf, f = self.reduce(orhs)
                    newp = self.materialize(other, nf, oproof + f)
                    self.rules[other] = (nf, newp)
            # critical pairs with every rule (both orders)
            for other in list(self.rules):
                for (l1, l2) in ((lhs, other), (other, lhs)):
                    if l1 not in self.rules or l2 not in self.rules:
                        continue
                    for ov in range(1, min(len(l1), len(l2))):
                        if l1[-ov:] == l2[:ov]:
                            self.critical(l1, l2, ov, push_eq)

    def critical(self, l1: Word, l2: Word, ov: int, push_eq) -> None:
        r1, _ = self.rules[l1]
        r2, _ = self.rules[l2]
        x = l1[:len(l1) - ov]
        z = l2[ov:]
        n1, f1 = self.reduce(r1 + z)
        p1 = self.rule_factor(l1, ()) + f1
        n2, f2 = self.reduce(x + r2)
        p2 = self.rule_factor(l2, x) + f2
        if n1 != n2:
            push_eq(n1, n2, inverse_factors(p1) + p2)

    # uses ---------------------------------------------------------------------
    def membership(self, w) -> list[Factor] | None:
        nf, fs = self.reduce(w)
        return fs if nf == () else None

    def normal_forms(self, limit: int = 100000) -> list[Word]:
        nfs = [()]
        seen = {()}
        i = 0
        while i < len(nfs):
            w = nfs[i]
            i += 1
            for l in range(2 * self.pres.gens):
                x = w + (l,)
                nf, _ = self.reduce(x)
                if nf == x and x not in seen:
                    seen.add(x)
                    nfs.append(x)
                    if len(nfs) > limit:
                        raise RuntimeError("too many normal forms")
        return nfs


def complete(pres: Pres) -> KnuthBendix:
    kb = KnuthBendix(pres)
    kb.complete()
    return kb


# ---------------------------------------------------------------------------
# Certificates (Python side)


@dataclass
class Claims:
    """A derivation with claims (word, factors), pruned together."""

    deriv: Derivation
    claims: list[tuple[Word, list[Factor]]]


def prune_claims(kb: KnuthBendix, claims: list[tuple[Word, list[Factor]]]) -> Claims:
    d, cf = kb.deriv.pruned([fs for _, fs in claims])
    out = Claims(d, [(w, fs) for (w, _), fs in zip(claims, cf)])
    assert check_derivation(d)
    for w, fs in out.claims:
        assert proves(d, w, fs), w
    return out


def membership_claims(kb: KnuthBendix, words: list[Word]) -> list[tuple[Word, list[Factor]]]:
    out = []
    for w in words:
        fs = kb.membership(w)
        if fs is None:
            raise ValueError(f"word {w} is not trivial")
        out.append((tuple(w), fs))
    return out


def trivial_claims(kb: KnuthBendix) -> list[tuple[Word, list[Factor]]]:
    return membership_claims(kb, [(2 * s,) for s in range(kb.pres.gens)])


def abelian_claims(kb: KnuthBendix) -> list[tuple[Word, list[Factor]]]:
    k = kb.pres.gens
    return membership_claims(kb, [comm_word(a, b) for a in range(k) for b in range(a + 1, k)])


@dataclass
class CosetTable:
    reps: list[Word]
    edges: list[list[tuple[int, list[Factor]]]]  # edges[i][s] = (j, factors)


def coset_table(kb: KnuthBendix) -> CosetTable:
    nfs = kb.normal_forms()
    index = {w: i for i, w in enumerate(nfs)}
    edges = []
    for w in nfs:
        row = []
        for s in range(kb.pres.gens):
            nf, fs = kb.reduce(w + (2 * s,))
            row.append((index[nf], fs))
        edges.append(row)
    return CosetTable(nfs, edges)


def certify_coset_table(pres: Pres, transitions: list[list[int]]) -> tuple[Derivation, CosetTable] | None:
    """Extract an upper-bound certificate from a proposed right multiplication table.

    Use spanning-tree words as representatives. At every vertex, each relator traces a
    loop. If every edge of that loop except one occurrence has a proof, the conjugated
    relator supplies the remaining edge equation. Return None when this propagation is
    incomplete. The candidate table itself supplies no equality proofs.
    """
    size = len(transitions)
    width = 2 * pres.gens
    if not size or any(len(row) != width or any(not 0 <= j < size for j in row)
                       for row in transitions):
        return None
    if any(transitions[j][letter ^ 1] != i for i, row in enumerate(transitions)
           for letter, j in enumerate(row)):
        return None

    def forward(i: int, letter: int) -> tuple[int, int]:
        if letter % 2:
            return transitions[i][letter], letter ^ 1
        return i, letter

    reps = {0: ()}
    vertices = [0]
    proofs: dict[tuple[int, int], list[Factor]] = {}
    for i in vertices:
        for letter, j in enumerate(transitions[i]):
            if j not in reps:
                reps[j] = reps[i] + (letter,)
                vertices.append(j)
                proofs[forward(i, letter)] = []
    if len(reps) != size:
        return None

    derivation = Derivation(pres)
    loops = []
    uses = defaultdict(list)
    for start in range(size):
        for relator_index, relator in enumerate(pres.rels):
            at = start
            route = []
            for letter in relator:
                route.append((forward(at, letter), bool(letter % 2)))
                at = transitions[at][letter]
            if at != start:
                return None
            missing = {e for e, _ in route if e not in proofs}
            if missing:
                for e in missing:
                    uses[e].append(len(loops))
                loops.append((start, relator_index, route, missing))

    queue = deque(i for i, (_, _, _, missing) in enumerate(loops) if len(missing) == 1)
    while queue:
        start, relator_index, route, missing = loops[queue.popleft()]
        if len(missing) != 1:
            continue
        (edge,) = missing
        positions = [i for i, (e, _) in enumerate(route) if e == edge]
        if len(positions) != 1:
            continue
        (position,) = positions
        factors = [inverse_factors(proofs[e]) if negative else proofs[e]
                   for i, (e, negative) in enumerate(route) if i != position]
        left = [f for fs in factors[:position] for f in fs]
        right = [f for fs in factors[position:] for f in fs]
        proof = inverse_factors(left) + [(reps[start], relator_index, False)] + inverse_factors(right)
        if route[position][1]:
            proof = inverse_factors(proof)
        i, letter = edge
        j = transitions[i][letter]
        word = free_reduce(reps[i] + (letter,) + inv_word(reps[j]))
        index = derivation.add_lemma(word, proof)
        proofs[edge] = [((), index, False)]
        for use in uses[edge]:
            remaining = loops[use][3]
            remaining.discard(edge)
            if len(remaining) == 1:
                queue.append(use)

    if len(proofs) != size * pres.gens:
        return None
    table = CosetTable([reps[i] for i in range(size)], [
        [(row[letter], proofs[i, letter]) for letter in range(0, width, 2)]
        for i, row in enumerate(transitions)
    ])
    assert check_derivation(derivation) and check_coset_table(derivation, table)
    return derivation, table


def enumerate_cosets_with_proofs(
    pres: Pres, max_cosets: int = 15000,
) -> tuple[Derivation, CosetTable] | None:
    """Enumerate cosets of the trivial subgroup by scanning relators at each row.

    Count even temporary rows against the limit. Return None on exhaustion.
    A transition i --x--> j carries a proof of reps[i] x reps[j]⁻¹ = 1.
    Parent links carry the same proof for the empty word. Thus redirecting
    edges after coincidences only needs concatenation and inversion of proofs.
    """
    if max_cosets < 1:
        return None
    derivation = Derivation(pres)
    reps: list[Word] = [()]
    parents: list[tuple[int, list[Factor]]] = [(0, [])]
    rows: list[dict[int, tuple[int, list[Factor]]]] = [{}]
    jobs: deque[tuple[int, int, int, list[Factor]]] = deque()

    def save(i, word, j, proof):
        target = free_reduce(reps[i] + word + inv_word(reps[j]))
        if not target:
            return []
        return [((), derivation.add_lemma(target, proof), False)]

    def root(i):
        path = []
        while parents[i][0] != i:
            path.append(i)
            i = parents[i][0]
        proof = []
        for node in reversed(path):
            parent, link = parents[node]
            proof = link if parent == i else save(node, (), i, link + proof)
            parents[node] = (i, proof)
        return i, proof

    def redirect(i, letter, j, proof):
        a, left = root(i)
        b, right = root(j)
        if (a, b) != (i, j):
            proof = save(a, (letter,), b, inverse_factors(left) + proof + right)
        return a, b, proof

    def merge(i, j, proof):
        a, left = root(i)
        b, right = root(j)
        if a == b:
            return
        if (a, b) != (i, j):
            proof = save(a, (), b, inverse_factors(left) + proof + right)
        if b < a:
            a, b = b, a
            proof = inverse_factors(proof)
        parents[b] = (a, inverse_factors(proof))
        jobs.extend((b, x, k, p) for x, (k, p) in rows[b].items())
        rows[b].clear()

    def flush():
        while jobs:
            i, x, j, proof = jobs.popleft()
            i, j, proof = redirect(i, x, j, proof)
            if x in rows[i]:
                k, other = rows[i][x]
                merge(k, j, inverse_factors(other) + proof)
            else:
                rows[i][x] = (j, proof)
                jobs.append((j, x ^ 1, i, inverse_factors(proof)))

    def edge(i, x):
        if x not in rows[i]:
            return None
        _, j, proof = redirect(i, x, *rows[i][x])
        rows[i][x] = (j, proof)
        return j, proof

    def define(i, x):
        j = len(reps)
        if j >= max_cosets:
            return False
        reps.append(free_reduce(reps[i] + (x,)))
        parents.append((j, []))
        rows.append({})
        jobs.append((i, x, j, []))
        flush()
        return True

    def scan(start, rel, index):
        # Read from both ends until at most one unknown transition remains.
        a = b = start
        i, j = 0, len(rel) - 1
        left, right = [], []
        while True:
            while i <= j and (step := edge(a, rel[i])) is not None:
                a, proof = step
                left.extend(proof)
                i += 1
            while i <= j and (step := edge(b, rel[j] ^ 1)) is not None:
                b, proof = step
                right.extend(proof)
                j -= 1
            if i >= j:
                break
            if not define(a, rel[i]):
                return False
        proof = inverse_factors(left) + [(reps[start], index, False)] + right
        if i == j:
            jobs.append((a, rel[i], b, save(a, (rel[i],), b, proof)))
        elif a != b:
            merge(a, b, save(a, (), b, proof))
        flush()
        return True

    width = 2 * pres.gens
    c = 0
    while c < len(rows):
        for index, rel in enumerate(pres.rels):
            if root(c)[0] != c:
                break
            if not scan(c, rel, index):
                return None
        if root(c)[0] == c:
            for x in range(width):
                if edge(c, x) is None and not define(c, x):
                    return None
        c += 1

    live = [i for i in range(len(rows)) if root(i)[0] == i]
    number = {v: i for i, v in enumerate(live)}
    edges = [[edge(i, x) for x in range(0, width, 2)] for i in live]
    reduced, proofs = derivation.pruned([p for row in edges for _, p in row])
    flat = iter(proofs)
    table = CosetTable([reps[i] for i in live], [
        [(number[j], next(flat)) for j, _ in row] for row in edges
    ])
    assert check_derivation(reduced) and check_coset_table(reduced, table)
    return reduced, table


def check_coset_table(d: Derivation, t: CosetTable) -> bool:
    n = len(t.reps)
    if not t.reps or t.reps[0] != () or len(t.edges) != n:
        return False
    for i, row in enumerate(t.edges):
        if len(row) != d.pres.gens:
            return False
        for s, (j, fs) in enumerate(row):
            if j >= n or not proves(d, t.reps[i] + (2 * s,) + inv_word(t.reps[j]), fs):
                return False
    for s in range(d.pres.gens):
        if {row[s][0] for row in t.edges} != set(range(n)):
            return False
    return True


@dataclass
class PermRep:
    deg: int
    fwd: list[list[int]]  # images of generators (left action)
    bwd: list[list[int]]

    @property
    def width(self) -> int:
        return max(1, (self.deg - 1).bit_length())

    def act(self, l: int, i: int) -> int:
        if l // 2 >= len(self.fwd):
            return i
        return (self.fwd if l % 2 == 0 else self.bwd)[l // 2][i]

    def trace(self, w, i: int) -> int:
        for l in reversed(w):
            i = self.act(l, i)
        return i

    def packed(self, perm: list[int]) -> int:
        return sum(v << (self.width * i) for i, v in enumerate(perm))


def perm_rep(deg: int, images: list[list[int]]) -> PermRep:
    bwd = []
    for p in images:
        q = [0] * deg
        for i, v in enumerate(p):
            q[v] = i
        bwd.append(q)
    return PermRep(deg, [list(p) for p in images], bwd)


def regular_rep(t: CosetTable, gens: int) -> PermRep:
    """Left regular action from the right-multiplication table: s . i = i * s^-1."""
    n = len(t.reps)
    cols = [[t.edges[i][s][0] for i in range(n)] for s in range(gens)]
    # left image of s is the inverse of the column of s
    images = []
    for c in cols:
        q = [0] * n
        for i, v in enumerate(c):
            q[v] = i
        images.append(q)
    return perm_rep(n, images)


def check_perm_rep(pres: Pres, r: PermRep) -> bool:
    if len(r.fwd) != pres.gens:
        return False
    for p, q in zip(r.fwd, r.bwd):
        if any(not (0 <= p[i] < r.deg and 0 <= q[i] < r.deg) for i in range(r.deg)):
            return False
        if any(q[p[i]] != i or p[q[i]] != i for i in range(r.deg)):
            return False
    return all(r.trace(rel, i) == i for rel in pres.rels for i in range(r.deg))


def transitivity_tree(r: PermRep) -> list[tuple[int, int]] | None:
    """For j = 1..deg-1 a pair (parent < j, letter) with act(letter, parent) = j, after
    relabelling is impossible, so we search a BFS order and require parent < j."""
    parent: dict[int, tuple[int, int]] = {}
    seen = {0}
    frontier = [0]
    while frontier:
        nxt = []
        for p in frontier:
            for l in range(2 * len(r.fwd)):
                j = r.act(l, p)
                if j not in seen:
                    seen.add(j)
                    parent[j] = (p, l)
                    nxt.append(j)
        frontier = nxt
    if len(seen) != r.deg:
        return None
    # need parent < j: holds if points are numbered in BFS order; check
    tree = [parent[j] for j in range(1, r.deg)]
    if any(p >= j for j, (p, _) in enumerate(tree, start=1)):
        return None
    return tree


def relabel_bfs(r: PermRep) -> PermRep:
    """Renumber points in BFS order from 0 so that transitivity trees have parent < child."""
    order = [0]
    seen = {0}
    i = 0
    while i < len(order):
        p = order[i]
        i += 1
        for l in range(2 * len(r.fwd)):
            j = r.act(l, p)
            if j not in seen:
                seen.add(j)
                order.append(j)
    new_of = {old: new for new, old in enumerate(order)}
    images = [[new_of[p[order[i]]] for i in range(len(order))] for p in r.fwd]
    return perm_rep(len(order), images)


# Homomorphisms onto Z, matrices


def word_weight(ws: list[int], w) -> int:
    t = 0
    for l in w:
        if l // 2 < len(ws):
            t += ws[l // 2] if l % 2 == 0 else -ws[l // 2]
    return t


def mat_mul(a, b):
    return (a[0] * b[0] + a[1] * b[2], a[0] * b[1] + a[1] * b[3],
            a[2] * b[0] + a[3] * b[2], a[2] * b[1] + a[3] * b[3])


ID2 = (1, 0, 0, 1)


def word_mat(fwd, bwd, w):
    m = ID2
    for l in reversed(w):
        if l // 2 < len(fwd):
            m = mat_mul((fwd if l % 2 == 0 else bwd)[l // 2], m)
    return m


# Tietze


def subst(images: list[Word], w) -> Word:
    out: list[int] = []
    for l in w:
        if l // 2 < len(images):
            out.extend(images[l // 2] if l % 2 == 0 else inv_word(images[l // 2]))
    return tuple(out)


# ---------------------------------------------------------------------------
# Lean emission


def lean_word(w) -> str:
    return "[" + ", ".join(map(str, w)) + "]"


def lean_factor(f: Factor) -> str:
    c, s, neg = f
    return f"⟨{lean_word(c)}, {s}, {'true' if neg else 'false'}⟩"


def lean_factors(fs: list[Factor]) -> str:
    return "[" + ", ".join(lean_factor(f) for f in fs) + "]"


def lean_pres(p: Pres) -> str:
    return f"⟨{p.gens}, [{', '.join(lean_word(r) for r in p.rels)}]⟩"


def wrap(items: list[str], indent: str = "    ", width: int = 100) -> str:
    """Join items with ', ' and wrap lines at `width`."""
    lines = []
    cur = indent
    for k, it in enumerate(items):
        piece = it + ("," if k + 1 < len(items) else "")
        if len(cur) + len(piece) + 1 > width and cur.strip():
            lines.append(cur.rstrip())
            cur = indent
        cur += piece + " "
    if cur.strip():
        lines.append(cur.rstrip())
    return "\n".join(lines)


def lean_list(items: list[str], indent: str = "    ") -> str:
    if not items:
        return "[]"
    return "[\n" + wrap(items, indent) + "]"


def lean_derivation(d: Derivation) -> str:
    table = d.table()
    chunks = [table[i:i + CHUNK] for i in range(0, len(table), CHUNK)]
    chunk_txt = [lean_list([lean_word(w) for w in c], "      ") for c in chunks]
    lemma_txt = [lean_factors(fs) for fs in d.lemma_factors]
    return "⟨" + lean_list(chunk_txt, "    ") + ",\n  " + lean_list(lemma_txt, "    ") + "⟩"


def long_line_safe(text: str) -> str:
    """Break lines longer than 100 characters at ', ' (else at a space), never inside
    `decide +kernel`."""
    out = []
    for line in text.replace("decide +kernel", "decide\0+kernel").split("\n"):
        while len(line) > 100:
            indent = len(line) - len(line.lstrip())
            cut = line.rfind(", ", indent + 1, 99)
            if cut > 0:
                head, rest = line[:cut + 1], line[cut + 2:]
            else:
                cut = line.rfind(" ", indent + 1, 100)
                if cut <= 0:
                    break
                head, rest = line[:cut], line[cut + 1:]
            out.append(head.rstrip())
            line = " " * (indent + 4 if indent == 0 else indent + 2) + rest
        out.append(line)
    return "\n".join(out).replace("\0", " ")


def no_long_decl(text: str) -> str:
    """Prefix a declaration of more than 150 lines with an option disabling the length linter."""
    if text.count("\n") > 150:
        return "set_option linter.longDeclaration false in\n" + text
    return text


# ---------------------------------------------------------------------------
# Certificate bundles and the examples file


class Bundle:
    """A presentation, its Knuth--Bendix completion and the claims made against it."""

    def __init__(self, name: str, pres: Pres, *, until: tuple[Word, ...] = ()):
        self.name = name
        self.pres = pres
        self.kb = KnuthBendix(pres)
        self.kb.complete(until=until)
        self.claims: list[list[Factor]] = []
        self.deriv: Derivation | None = None
        self.final: list[list[Factor]] = []

    def claim(self, w) -> int:
        fs = self.kb.membership(tuple(w))
        if fs is None:
            raise ValueError(f"{self.name}: {w} is not trivial")
        return self.claim_factors(fs)

    def claim_factors(self, fs: list[Factor]) -> int:
        self.claims.append(fs)
        return len(self.claims) - 1

    def finalize(self) -> None:
        self.deriv, self.final = self.kb.deriv.pruned(self.claims)
        assert check_derivation(self.deriv)

    def fs(self, idx: int) -> str:
        assert self.deriv is not None
        return lean_factors(self.final[idx])


class Emitter:
    def __init__(self) -> None:
        self.parts: list = []

    def add(self, text: str) -> None:
        self.parts.append(text)

    def later(self, fn) -> None:
        """Text that needs the finalized derivations."""
        self.parts.append(fn)

    def render(self) -> str:
        out = []
        for p in self.parts:
            out.append(p() if callable(p) else p)
        return long_line_safe("\n".join(out))


def emit_bundle(em: Emitter, b: Bundle, doc: str) -> None:
    n = b.name
    em.add(f"/-- {doc} -/\ndef {n} : Pres := {lean_pres(b.pres)}\n")

    def deriv_text():
        b.finalize()
        return (no_long_decl(f"/-- A derivation for `{n}`. -/\ndef {n}Deriv : Derivation :=\n  "
                             f"{lean_derivation(b.deriv)}\n") + "\n"
                f"theorem {n}Deriv_check : {n}Deriv.check {n} = true := by decide +kernel\n")
    em.later(deriv_text)


def bundle_coset_table(b: Bundle) -> tuple[CosetTable, list[list[int]]]:
    t = coset_table(b.kb)
    ids = [[b.claim_factors(fs) for _, fs in row] for row in t.edges]
    return t, ids


def lean_coset_table_ids(b: Bundle, t: CosetTable, ids) -> str:
    rows = [lean_list([f"({j}, {b.fs(i)})" for (j, _), i in zip(row, idrow)], "      ")
            for row, idrow in zip(t.edges, ids)]
    return "⟨" + lean_list([lean_word(w) for w in t.reps], "    ") + ",\n  " + lean_list(rows, "    ") + "⟩"


def lean_nat(n: int) -> str:
    """A numeral, split into 64-bit chunks with `ofChunks` when long."""
    if n < 1 << 64:
        return str(n)
    chunks = []
    while n:
        chunks.append(n & ((1 << 64) - 1))
        n >>= 64
    return "ofChunks " + lean_list([str(c) for c in chunks], "      ")


def lean_perm_rep(r: PermRep) -> str:
    fwd = lean_list([lean_nat(r.packed(p)) for p in r.fwd], "    ")
    bwd = lean_list([lean_nat(r.packed(q)) for q in r.bwd], "    ")
    return f"⟨{r.deg}, {r.width},\n  {fwd},\n  {bwd}⟩"


def emit_perm_rep(em: Emitter, name: str, pres_name: str, r: PermRep, doc: str) -> None:
    em.add(f"/-- {doc} -/\ndef {name} : PermRep :=\n  {lean_perm_rep(r)}\n\n"
           f"theorem {name}_check : {name}.check {pres_name} = true := by decide +kernel\n")


def emit_order(em: Emitter, b: Bundle) -> None:
    """|G| = n from the normal forms (upper bound) and the regular representation (lower)."""
    n = b.name
    t, ids = bundle_coset_table(b)
    r = relabel_bfs(regular_rep(t, b.pres.gens))
    assert check_perm_rep(b.pres, r)
    tree = transitivity_tree(r)
    assert tree is not None and r.deg == len(t.reps)
    em.later(lambda: no_long_decl(f"/-- The normal forms of `{n}`, closed under right "
                                  f"multiplication. -/\ndef {n}Table : CosetTable :=\n  "
                                  f"{lean_coset_table_ids(b, t, ids)}\n"))
    emit_perm_rep(em, f"{n}Regular", n, r, f"The regular representation of `{n}`.")
    em.add(f"/-- A transitivity tree for `{n}Regular`. -/\ndef {n}Tree : List (ℕ × ℕ) :=\n  "
           f"{lean_list([f'({p}, {l})' for p, l in tree], '    ')}\n\n"
           f"theorem {n}_card : Finite {n}.Group ∧ Nat.card {n}.Group = {r.deg} :=\n"
           f"  card_eq_of_cosetTable_permRep {n}Deriv_check (T := {n}Table) (by decide +kernel)\n"
           f"    {n}Regular_check (tree := {n}Tree) (by decide +kernel) (by decide +kernel)\n")


def emit_abelian(em: Emitter, b: Bundle) -> None:
    n = b.name
    k = b.pres.gens
    pairs = [(a, c, b.claim(comm_word(a, c))) for a in range(k) for c in range(a + 1, k)]
    em.later(lambda: (f"theorem {n}_mul_comm (x y : {n}.Group) : x * y = y * x :=\n"
                      f"  mul_comm_of_abelianCheck {n}Deriv_check (cl := "
                      f"{lean_list([f'({a}, {c}, {b.fs(i)})' for a, c, i in pairs], '    ')})\n"
                      f"    (by decide +kernel) x y\n"))


def emit_trivial(em: Emitter, b: Bundle) -> None:
    n = b.name
    ids = [b.claim((2 * s,)) for s in range(b.pres.gens)]
    em.later(lambda: (f"theorem {n}_subsingleton : Subsingleton {n}.Group :=\n"
                      f"  subsingleton_of_trivialCheck {n}Deriv_check (cl := "
                      f"{lean_list([b.fs(i) for i in ids], '    ')})\n"
                      f"    (by decide +kernel)\n"))


def emit_perfect(em: Emitter, b: Bundle, bc: Bundle) -> None:
    """`bc` is the bundle of `b.pres.with_commutators()`, named `{b.name}Ab`."""
    n = b.name
    ids = [bc.claim((2 * s,)) for s in range(b.pres.gens)]
    em.later(lambda: (f"theorem {n}_perfect : commutator {n}.Group = ⊤ :=\n"
                      f"  commutator_eq_top_of_trivialCheck_withComm (D := {bc.name}Deriv)\n"
                      f"    (by decide +kernel) (cl := "
                      f"{lean_list([bc.fs(i) for i in ids], '    ')})\n"
                      f"    (by decide +kernel)\n"))


def emit_nonabelian(em: Emitter, n: str, rep: str, r: PermRep, u: Word, v: Word) -> None:
    i = next(i for i in range(r.deg) if r.trace(u + v, i) != r.trace(v + u, i))
    em.add(f"theorem {n}_not_commute :\n    {n}.elem {lean_word(u)} * {n}.elem {lean_word(v)} ≠ "
           f"{n}.elem {lean_word(v)} * {n}.elem {lean_word(u)} :=\n"
           f"  PermRep.not_commute {rep}_check (i := {i}) (by decide) (by decide +kernel)\n")


def emit_torsion(em: Emitter, b: Bundle, rep: str, r: PermRep, w: Word, e: int) -> None:
    n = b.name
    i = next(i for i in range(r.deg) if r.trace(w, i) != i)
    idx = b.claim(w * e)
    em.later(lambda: (f"theorem {n}_not_torsionFree : ¬ TorsionFree {n}.Group :=\n"
                      f"  PermRep.not_torsionFree {rep}_check {n}Deriv_check (w := {lean_word(w)})"
                      f" (e := {e})\n    (by decide) (fs := {b.fs(idx)})\n"
                      f"    (by decide +kernel) (i := {i}) (by decide) (by decide +kernel)\n"))


def emit_infinite_z(em: Emitter, n: str, pres: Pres, weights: list[int], w: Word) -> None:
    assert all(word_weight(weights, r) == 0 for r in pres.rels) and word_weight(weights, w) != 0
    ws = ", ".join(str(x) for x in weights)
    em.add(f"/-- A homomorphism from `{n}` onto a subgroup of `ℤ`. -/\n"
           f"def {n}Z : ZRep := ⟨[{ws}]⟩\n\n"
           f"theorem {n}Z_check : {n}Z.check {n} = true := by decide +kernel\n\n"
           f"theorem {n}_not_isOfFinOrder : ¬ IsOfFinOrder ({n}.elem {lean_word(w)}) :=\n"
           f"  ZRep.not_isOfFinOrder {n}Z_check (by decide +kernel)\n\n"
           f"theorem {n}_infinite : Infinite {n}.Group :=\n"
           f"  ZRep.infinite {n}Z_check (w := {lean_word(w)}) (by decide +kernel)\n")


def lean_m2(m) -> str:
    return "⟨" + ", ".join(str(x) for x in m) + "⟩"


def emit_infinite_mat(em: Emitter, n: str, pres: Pres, fwd, w: Word) -> None:
    bwd = []
    for (a, b_, c, d) in fwd:
        det = a * d - b_ * c
        assert det in (1, -1)
        bwd.append((d * det, -b_ * det, -c * det, a * det))
    for r in pres.rels:
        assert word_mat(fwd, bwd, r) == ID2
    m = word_mat(fwd, bwd, w)
    assert all(x > 0 for x in m), m
    em.add(f"/-- A representation of `{n}` by integer matrices. -/\n"
           f"def {n}Mat : MatRep :=\n  ⟨[{', '.join(lean_m2(x) for x in fwd)}],\n"
           f"    [{', '.join(lean_m2(x) for x in bwd)}]⟩\n\n"
           f"theorem {n}Mat_check : {n}Mat.check {n} = true := by decide +kernel\n\n"
           f"theorem {n}_not_isOfFinOrder : ¬ IsOfFinOrder ({n}.elem {lean_word(w)}) :=\n"
           f"  MatRep.not_isOfFinOrder {n}Mat_check (by decide +kernel)\n\n"
           f"theorem {n}_infinite : Infinite {n}.Group :=\n"
           f"  MatRep.infinite {n}Mat_check (w := {lean_word(w)}) (by decide +kernel)\n")


def positive_word(fwd, gens: int, max_len: int = 8) -> Word:
    bwd = []
    for (a, b_, c, d) in fwd:
        det = a * d - b_ * c
        bwd.append((d * det, -b_ * det, -c * det, a * det))
    for L in range(1, max_len + 1):
        for w in itertools.product(range(2 * gens), repeat=L):
            if all(x > 0 for x in word_mat(fwd, bwd, w)):
                return tuple(w)
    raise ValueError("no positive word")


def emit_tietze(em: Emitter, name: str, bp: Bundle, bq: Bundle, fwd: list[Word], bwd: list[Word]) -> None:
    p, q = bp.pres, bq.pres
    fr = [bq.claim(subst(fwd, r)) for r in p.rels]
    br = [bp.claim(subst(bwd, r)) for r in q.rels]
    fb = [bp.claim(subst(bwd, fwd[s]) + (2 * s + 1,)) for s in range(p.gens)]
    bb = [bq.claim(subst(fwd, bwd[s]) + (2 * s + 1,)) for s in range(q.gens)]

    def text():
        def fl(ids):
            return lean_list([bp.fs(i) if b is bp else "" for i in ids], "    ")
        return (f"/-- A Tietze isomorphism between `{p_name}` and `{q_name}`. -/\n"
                f"def {name} : Tietze :=\n"
                f"  ⟨{lean_list([lean_word(w) for w in fwd], '    ')},\n"
                f"  {lean_list([lean_word(w) for w in bwd], '    ')},\n"
                f"  {lean_list([bq.fs(i) for i in fr], '    ')},\n"
                f"  {lean_list([bp.fs(i) for i in br], '    ')},\n"
                f"  {lean_list([bp.fs(i) for i in fb], '    ')},\n"
                f"  {lean_list([bq.fs(i) for i in bb], '    ')}⟩\n\n"
                f"theorem {name}_check : {name}.check {p_name} {q_name} {p_name}Deriv {q_name}Deriv = true"
                f" := by\n  decide +kernel\n\n"
                f"/-- The isomorphism `{p_name}.Group ≃* {q_name}.Group`. -/\n"
                f"def {name}Equiv : {p_name}.Group ≃* {q_name}.Group :=\n"
                f"  Tietze.mulEquiv {p_name}Deriv_check {q_name}Deriv_check {name}_check\n")
    p_name, q_name = bp.name, bq.name
    em.later(text)


HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullGroupCertRep

/-!
# Worked examples of kernel-checked group certificates

Generated by `tools/finite_t0_group_certificates.py`; do not edit by hand. Each presentation comes
with a derivation (found by Knuth--Bendix completion with proofs) and certificates of its order,
commutativity, torsion and finiteness, all checked by `decide +kernel`:

* `cyclic2`, `cyclic3`: the cyclic groups of orders 2 and 3;
* `trivialGroup`: `⟨a, b | a⁻¹ b a = b², b⁻¹ a b = a²⟩`, which is trivial;
* `sym3`, `coxeterA2`: the symmetric group `S₃` (order 6, nonabelian) in two presentations, with a
  Tietze isomorphism;
* `freeAbelian2`, `zTimesZ2`: `ℤ²` and `ℤ × ℤ/2` (abelian, infinite);
* `klein`, `kleinXY`: the Klein-bottle group `⟨a, b | b a b⁻¹ a⟩` (nonabelian, infinite) and
  `⟨x, y | x² y²⟩`, with a Tietze isomorphism;
* `free1`, `free2`, `free3`: free groups of ranks 1, 2, 3 (infinite; nonabelian for rank ≥ 2);
* `z2FreeZ3`: `ℤ/2 ∗ ℤ/3 = ⟨a, b | a², b³⟩` (infinite via integer matrices, nonabelian, torsion);
* `binaryIcosahedral`: `⟨s, t | (st)² = s³ = t⁵⟩`, of order 120, perfect and nonabelian, with an
  element of order 6;
* `triangle235`: `⟨s, t | s² = t³ = (st)⁵⟩`, of order 2280 (this presentation does not define the
  binary icosahedral group: its abelianisation is `ℤ/19`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

open TopologyByExample.GroupCert
"""

FOOTER = """
end TopologyByExample.GroupCert.Examples
"""


def build_examples(include_big: bool = False) -> str:
    em = Emitter()
    em.add(HEADER)

    def P(gens, rels, names):
        return Pres(gens, [parse_word(r, names) for r in rels], names)

    # Z/2, Z/3
    for n_, rels, w, e in (("cyclic2", ["aa"], "a", 2), ("cyclic3", ["aaa"], "a", 3)):
        em.add(f"/-! ### `{n_}` -/\n")
        b = Bundle(n_, P(1, rels, "a"))
        emit_bundle(em, b, f"The cyclic group `⟨a | a^{e}⟩`.")
        emit_order(em, b)
        emit_abelian(em, b)
        emit_torsion(em, b, f"{n_}Regular", relabel_bfs(regular_rep(coset_table(b.kb), 1)),
                     parse_word(w, "a"), e)

    # a trivial group
    em.add("/-! ### A trivial group -/\n")
    tg = Bundle("trivialGroup", P(2, ["AbaBB", "BabAA"], "ab"))
    emit_bundle(em, tg, "`⟨a, b | a⁻¹ b a = b², b⁻¹ a b = a²⟩`, a presentation of the trivial group.")
    emit_trivial(em, tg)

    # S3, two presentations
    em.add("/-! ### The symmetric group `S₃` -/\n")
    sym3 = Bundle("sym3", P(2, ["aa", "bbb", "abab"], "ab"))
    emit_bundle(em, sym3, "`S₃ = ⟨a, b | a², b³, (ab)²⟩`.")
    emit_order(em, sym3)
    r3 = relabel_bfs(regular_rep(coset_table(sym3.kb), 2))
    emit_nonabelian(em, "sym3", "sym3Regular", r3, (0,), (2,))
    emit_torsion(em, sym3, "sym3Regular", r3, (2,), 3)
    cox = Bundle("coxeterA2", P(2, ["ss", "tt", "ststst"], "st"))
    emit_bundle(em, cox, "`S₃ = ⟨s, t | s², t², (st)³⟩`, the Coxeter presentation.")
    # a = s, b = s t  (b^3 = (st)^3, ab = s s t = t, (ab)^2 = t^2);  s = a, t = a b
    emit_tietze(em, "sym3Coxeter", sym3, cox, [parse_word("s", "st"), parse_word("st", "st")],
                [parse_word("a", "ab"), parse_word("Ab", "ab")])

    # Z^2 and Z x Z/2
    em.add("/-! ### `ℤ²` and `ℤ × ℤ/2` -/\n")
    z2 = Bundle("freeAbelian2", P(2, ["abAB"], "ab"))
    emit_bundle(em, z2, "`ℤ² = ⟨a, b | [a, b]⟩`.")
    emit_abelian(em, z2)
    emit_infinite_z(em, "freeAbelian2", z2.pres, [1, 0], (0,))
    zz2 = Bundle("zTimesZ2", P(2, ["abAB", "bb"], "ab"))
    emit_bundle(em, zz2, "`ℤ × ℤ/2 = ⟨a, b | [a, b], b²⟩`.")
    emit_abelian(em, zz2)
    emit_infinite_z(em, "zTimesZ2", zz2.pres, [1, 0], (0,))
    rz2 = perm_rep(2, [[0, 1], [1, 0]])
    assert check_perm_rep(zz2.pres, rz2)
    emit_perm_rep(em, "zTimesZ2Sign", "zTimesZ2", rz2, "`ℤ × ℤ/2 → ℤ/2`, the second factor.")
    emit_torsion(em, zz2, "zTimesZ2Sign", rz2, (2,), 2)

    # Klein bottle
    em.add("/-! ### The Klein-bottle group -/\n")
    kl = Bundle("klein", P(2, ["baBa"], "ab"))
    emit_bundle(em, kl, "The Klein-bottle group `⟨a, b | b a b⁻¹ a⟩`.")
    emit_infinite_z(em, "klein", kl.pres, [0, 1], (2,))
    rk = perm_rep(3, [[1, 2, 0], [0, 2, 1]])  # a -> 3-cycle, b -> reflection: dihedral S3
    assert check_perm_rep(kl.pres, rk)
    emit_perm_rep(em, "kleinDihedral", "klein", rk, "The Klein-bottle group onto `S₃`.")
    emit_nonabelian(em, "klein", "kleinDihedral", rk, (0,), (2,))
    kxy = Bundle("kleinXY", P(2, ["xxyy"], "xy"))
    emit_bundle(em, kxy, "The Klein-bottle group as `⟨x, y | x² y²⟩`.")
    # x = b, y = b^-1 a^-1 ... found below by search
    fwd_k, bwd_k = find_klein_tietze(kl, kxy)
    emit_tietze(em, "kleinTietze", kl, kxy, fwd_k, bwd_k)

    # free groups
    em.add("/-! ### Free groups -/\n")
    for r_ in (1, 2, 3):
        fb = Bundle(f"free{r_}", Pres(r_, [], "abc"[:r_]))
        emit_bundle(em, fb, f"The free group of rank {r_}.")
        emit_infinite_z(em, f"free{r_}", fb.pres, [1] + [0] * (r_ - 1), (0,))
        if r_ >= 2:
            rf = perm_rep(3, [[1, 2, 0], [1, 0, 2]] + [[0, 1, 2]] * (r_ - 2))
            emit_perm_rep(em, f"free{r_}Sym3", f"free{r_}", rf, f"The free group of rank {r_} onto `S₃`.")
            emit_nonabelian(em, f"free{r_}", f"free{r_}Sym3", rf, (0,), (2,))

    # Z/2 * Z/3
    em.add("/-! ### `ℤ/2 ∗ ℤ/3` -/\n")
    m23 = Bundle("z2FreeZ3", P(2, ["aa", "bbb"], "ab"))
    emit_bundle(em, m23, "`ℤ/2 ∗ ℤ/3 = ⟨a, b | a², b³⟩`.")
    fwd_m = [(-1, 0, 0, 1), (0, -1, 1, -1)]
    emit_infinite_mat(em, "z2FreeZ3", m23.pres, fwd_m, positive_word(fwd_m, 2))
    rm = perm_rep(3, [[1, 0, 2], [1, 2, 0]])
    assert check_perm_rep(m23.pres, rm)
    emit_perm_rep(em, "z2FreeZ3Sym3", "z2FreeZ3", rm, "`ℤ/2 ∗ ℤ/3` onto `S₃`.")
    emit_nonabelian(em, "z2FreeZ3", "z2FreeZ3Sym3", rm, (0,), (2,))
    emit_torsion(em, m23, "z2FreeZ3Sym3", rm, (0,), 2)

    # binary icosahedral
    em.add("/-! ### The binary icosahedral group -/\n")
    bi = Bundle("binaryIcosahedral", P(2, ["ststSSS", "sssTTTTT"], "st"))
    emit_bundle(em, bi, "The binary icosahedral group `⟨s, t | (st)² = s³ = t⁵⟩`.")
    emit_order(em, bi)
    rbi = relabel_bfs(regular_rep(coset_table(bi.kb), 2))
    emit_nonabelian(em, "binaryIcosahedral", "binaryIcosahedralRegular", rbi, (0,), (2,))
    emit_torsion(em, bi, "binaryIcosahedralRegular", rbi, (0,), 6)
    bia = Bundle("binaryIcosahedralAb", bi.pres.with_commutators())
    em.add("/-- The abelianisation of `binaryIcosahedral`. -/\n"
           "abbrev binaryIcosahedralAb : Pres := binaryIcosahedral.withComm\n")
    em.later(lambda: (bia.finalize(), f"/-- A derivation for `binaryIcosahedralAb`. -/\n"
                      f"def binaryIcosahedralAbDeriv : Derivation :=\n  {lean_derivation(bia.deriv)}\n")[1])
    emit_perfect(em, bi, bia)

    if include_big:
        em.add("/-! ### A presentation of order 2280 -/\n")
        tr = Bundle("triangle235", P(2, ["ssTTT", "tttSTSTSTSTST"], "st"))
        emit_bundle(em, tr, "`⟨s, t | s² = t³ = (ts)⁵⟩` (order 2280).")
        emit_order(em, tr)

    em.add(FOOTER)
    return em.render()


def find_klein_tietze(kl: Bundle, kxy: Bundle) -> tuple[list[Word], list[Word]]:
    """Search short words for mutually inverse maps between the two Klein presentations."""
    words_q = [w for L in range(1, 4) for w in itertools.product(range(4), repeat=L)
               if free_reduce(w) == w]
    words_p = words_q
    for fa in words_q:
        for fb in words_q:
            fwd = [tuple(fa), tuple(fb)]
            if kxy.kb.membership(subst(fwd, kl.pres.rels[0])) is None:
                continue
            for bx in words_p:
                for by in words_p:
                    bwd = [tuple(bx), tuple(by)]
                    if kl.kb.membership(subst(bwd, kxy.pres.rels[0])) is None:
                        continue
                    if all(kl.kb.membership(subst(bwd, fwd[s]) + (2 * s + 1,)) is not None
                           for s in range(2)) and \
                            all(kxy.kb.membership(subst(fwd, bwd[s]) + (2 * s + 1,)) is not None
                                for s in range(2)):
                        return fwd, bwd
    raise ValueError("no Tietze maps found")


DEFAULT_OUT = Path(__file__).resolve().parents[1] / "lean" / "TopologyByExample" / "Wip" / \
    "FiniteT0FullGroupCertExamples.lean"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--out", type=Path, help=f"write the Lean examples file (default {DEFAULT_OUT.name})")
    parser.add_argument("--check", action="store_true", help="verify the examples file is up to date")
    parser.add_argument("--big", action="store_true",
                        help="include the order-2280 stress test (several minutes of kernel time)")
    args = parser.parse_args(argv)
    text = build_examples(include_big=args.big)
    out = args.out or DEFAULT_OUT
    if args.check:
        if not out.exists() or out.read_text() != text:
            print(f"{out} is out of date", file=sys.stderr)
            return 1
        return 0
    out.write_text(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
