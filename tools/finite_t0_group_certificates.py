"""Kernel-checkable certificates for finitely presented groups.

Computes the mathematical data used in `lean/TopologyByExample/Wip/FiniteT0FullGroupCert*.lean`:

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

Run the group certificate tests with pytest.
"""

from __future__ import annotations

import heapq
import itertools
from collections import OrderedDict, defaultdict, deque
from dataclasses import dataclass, field
from pathlib import Path

try:  # the Rust kernel of `KnuthBendix.normal_form` (the script also runs without the package)
    from topology_by_example._query import RewriteTrie as _NATIVE_TRIE
    from topology_by_example._query import kb_complete as _NATIVE_KB_COMPLETE
except ImportError:
    _NATIVE_TRIE = None
    _NATIVE_KB_COMPLETE = None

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

    def __init__(self, pres: Pres, deriv: Derivation | None = None, max_rules: int = 5000,
                 proofs: bool = True):
        self.pres = pres
        #: without proofs, completion runs the same rewriting and ends with the same rules (the
        #: proofs never steer it), but every proof is empty and no lemma is recorded: for a caller
        #: that only wants normal forms (`normal_form`, `normal_forms`), not `reduce`'s factors,
        #: `membership` or `deriv`
        self.proofs = proofs
        self.deriv = deriv if deriv is not None else Derivation(pres)
        self.rules: dict[Word, tuple[Word, list[Factor]]] = {}
        self.max_rules = max_rules
        #: the most rules `complete` has had when it checked the number against ``max_rules``
        self.peak_rules = 0
        self.lengths: set[int] = set()
        #: the left-hand sides read backwards, as a trie: a node is a list indexed by the letter,
        #: holding None, the next node or, where a whole left-hand side has been read, that
        #: left-hand side itself (a tuple). No left-hand side lies inside another (`complete`
        #: keeps them so), so a whole one is never a proper suffix of another: it ends its branch.
        #: Kept by add_rule and remove_rule, which leave no empty node below the root.
        self.suffixes: list = [None] * (2 * pres.gens)
        #: a word as a string in which "is a subword of" is `in` (one character for each letter)
        self._text = bytes if 2 * pres.gens <= 256 else lambda w: "".join(map(chr, w))
        #: for each left-hand side: its text, its proper nonempty prefixes and its proper nonempty
        #: suffixes (kept by add_rule and remove_rule; they find the overlaps of two rules)
        self._affixes: dict[Word, tuple[object, frozenset[Word], frozenset[Word]]] = {}
        #: the rules once more, in the Rust kernel that computes `normal_form` (None without it:
        #: `normal_form_reference` then does); kept by add_rule, remove_rule and `complete`'s
        #: interreduction, each right after the change to `rules`. (A time limit that interrupts
        #: `complete` between the two leaves the kernel one change behind: its rules are still
        #: consequences of the relators, so its normal forms are still words equal in the group.)
        self._native = _NATIVE_TRIE(2 * pres.gens) if _NATIVE_TRIE is not None else None

    # rewriting ---------------------------------------------------------------
    def rule_factor(self, lhs: Word, conj: Word) -> list[Factor]:
        rhs, proof = self.rules[lhs]
        return [(conj + c, s, neg) for (c, s, neg) in proof] if proof else []

    def reduce(self, w, after: Word = ()) -> tuple[Word, list[Factor]]:
        """Return (nf, factors) with w = prod(factors) * nf freely. Each letter is appended in
        turn, and the shortest left-hand side the word then ends with is rewritten.

        With ``after``, a word with no left-hand side in it, the same for ``after + w``: reading
        ``after`` rewrites nothing, so the rewriting starts from it (as in :meth:`normal_form`)."""
        if not self.proofs:
            return self.normal_form(w, after), []
        out: list[int] = list(after)
        todo = list(reversed(w))
        factors: list[Factor] = []
        suffixes, rules = self.suffixes, self.rules
        while todo:
            x = todo.pop()
            out.append(x)
            node = suffixes[x]
            if node is None:
                continue
            i = len(out) - 1
            while True:
                if node.__class__ is tuple:
                    rhs, proof = rules[node]
                    if proof:
                        prefix = tuple(out[:i])
                        factors.extend([(prefix + c, s, neg) for (c, s, neg) in proof])
                    del out[i:]
                    todo.extend(reversed(rhs))
                    break
                if not i:
                    break
                i -= 1
                node = node[out[i]]
                if node is None:
                    break
        return tuple(out), factors

    def normal_form(self, w, after: Word = ()) -> Word:
        """The normal form :meth:`reduce` gives, without the factors: the same rewriting, and none
        of the bookkeeping of the proof (which copies the word so far at every step).

        With ``after``, a normal form of this system, the normal form of ``after + w``: what the
        rewriting has once it has read a word with normal form ``after`` is ``after`` itself (the
        word it keeps has no left-hand side in it), so the normal form of a power wⁿ is
        ``normal_form(w, after)`` with ``after`` that of wⁿ⁻¹, without rewriting it again.

        Computed by the Rust kernel (``_query.RewriteTrie``) where the extension is there, and by
        :meth:`normal_form_reference`, the same loop in Python, where it is not."""
        if self._native is not None:
            return self._native.normal_form(w, after)
        return self.normal_form_reference(w, after)

    def normal_form_reference(self, w, after: Word = ()) -> Word:
        """:meth:`normal_form` in Python: the reference for the kernel."""
        out: list[int] = list(after)
        todo = list(reversed(w))
        suffixes, rules = self.suffixes, self.rules
        while todo:
            x = todo.pop()
            out.append(x)
            node = suffixes[x]
            if node is None:
                continue
            i = len(out) - 1
            while True:
                if node.__class__ is tuple:
                    del out[i:]
                    todo.extend(reversed(rules[node][0]))
                    break
                if not i:
                    break
                i -= 1
                node = node[out[i]]
                if node is None:
                    break
        return tuple(out)

    # completion ---------------------------------------------------------------
    def materialize(self, lhs: Word, rhs: Word, proof: list[Factor]) -> list[Factor]:
        if not self.proofs:
            return []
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
        cuts = range(1, len(lhs))
        self._affixes[lhs] = (self._text(lhs), frozenset(lhs[:i] for i in cuts),
                              frozenset(lhs[i:] for i in cuts))
        node = self.suffixes
        for letter in lhs[:0:-1]:
            if node[letter] is None:
                node[letter] = [None] * len(node)
            node = node[letter]
            assert node.__class__ is list, "a left-hand side inside another"
        assert node[lhs[0]].__class__ is not list, "a left-hand side inside another"
        node[lhs[0]] = lhs
        if self._native is not None:
            self._native.set(lhs, rhs)

    def remove_rule(self, lhs: Word) -> None:
        # (the trie first: whatever interrupts this, a left-hand side in the trie is a rule)
        path = [self.suffixes]
        for letter in lhs[:0:-1]:
            path.append(path[-1][letter])
        for node, letter in zip(reversed(path), lhs):
            node[letter] = None
            if any(child is not None for child in node):
                break
        del self.rules[lhs]
        del self._affixes[lhs]
        self.lengths = {len(k) for k in self.rules}
        if self._native is not None:
            self._native.remove(lhs)

    def complete(self, *, until: tuple[Word, ...] = ()) -> None:
        """Optionally stop once the requested words have proofs, even for infinite groups."""
        if (
            not self.proofs
            and not until
            and _NATIVE_KB_COMPLETE is not None
            and self._native is not None
            and "normal_form" not in self.__dict__
            and not self.rules
        ):
            rules, peak = _NATIVE_KB_COMPLETE(
                self.pres.gens, [list(r) for r in self.pres.rels], self.max_rules
            )
            self.peak_rules = max(self.peak_rules, peak)
            for lhs, rhs in rules:
                self.add_rule(tuple(lhs), tuple(rhs), [])
            return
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
            if len(self.rules) > self.peak_rules:
                self.peak_rules = len(self.rules)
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
            text, affixes = self._text, self._affixes
            lhs_text, n = text(lhs), len(lhs)
            for other in [o for o, a in affixes.items() if len(o) > n and lhs_text in a[0]]:
                orhs, oproof = self.rules[other]
                self.remove_rule(other)
                push_eq(other, orhs, oproof)
            self.add_rule(lhs, rhs, pr)
            for other, (orhs, oproof) in list(self.rules.items()):
                if len(orhs) >= n and lhs_text in text(orhs):
                    nf, f = self.reduce(orhs)
                    newp = self.materialize(other, nf, oproof + f)
                    self.rules[other] = (nf, newp)
                    if self._native is not None:
                        self._native.set(other, nf)
            # critical pairs with every rule (both orders), the shortest overlap first: an overlap
            # of l1 then l2 is a proper suffix of l1 that is a proper prefix of l2
            _, lhs_prefixes, lhs_suffixes = affixes[lhs]
            for other, (_, prefixes, suffixes) in list(affixes.items()):
                common = lhs_suffixes & prefixes
                if common:
                    for ov in sorted(map(len, common)):
                        self.critical(lhs, other, ov, push_eq)
                common = suffixes & lhs_prefixes
                if common:
                    for ov in sorted(map(len, common)):
                        self.critical(other, lhs, ov, push_eq)

    def critical(self, l1: Word, l2: Word, ov: int, push_eq) -> None:
        r1, _ = self.rules[l1]
        r2, _ = self.rules[l2]
        x = l1[:len(l1) - ov]
        z = l2[ov:]
        # r1 is a normal form, and so is x: no left-hand side lies inside another (`complete`
        # removes those), so none lies in a proper prefix of l1. Neither is read again.
        n1, f1 = self.reduce(z, r1)
        p1 = self.rule_factor(l1, ()) + f1
        n2, f2 = self.reduce(r2, x)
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
                nf = self.normal_form(x)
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


#: the latest systems of `normal_form_system`, by (generators, relators): (system, confluent)
_NORMAL_FORM_SYSTEMS: OrderedDict[tuple, tuple[KnuthBendix, bool]] = OrderedDict()


def normal_form_system(gens: int, rels, max_rules: int) -> tuple[KnuthBendix, bool]:
    """A Knuth–Bendix system without proofs for ⟨gens | rels⟩, completed with at most
    ``max_rules`` rules, and whether completion finished (the system is confluent); when it did
    not, the rules it had when it stopped (consequences of the relators all the same). The
    system is for `normal_form` and `normal_forms` only, and is shared: do not change it.

    Completion is deterministic, so the latest results are kept and a presentation that several
    rules ask about in turn is completed once: a system is used again for a bound under which the
    same run would have gone the same way (a finished run for any bound it never exceeded, an
    unfinished one for the same bound). A run that an exception interrupts is not kept."""
    key = (gens, tuple(tuple(r) for r in rels))
    hit = _NORMAL_FORM_SYSTEMS.get(key)
    if hit is not None:
        kb, confluent = hit
        if kb.peak_rules <= max_rules if confluent else kb.max_rules == max_rules:
            _NORMAL_FORM_SYSTEMS.move_to_end(key)
            return hit
    kb = KnuthBendix(Pres(gens, list(key[1])), max_rules=max_rules, proofs=False)
    confluent = True
    try:
        kb.complete()
    except RuntimeError:
        confluent = False
    _NORMAL_FORM_SYSTEMS[key] = (kb, confluent)
    _NORMAL_FORM_SYSTEMS.move_to_end(key)
    while len(_NORMAL_FORM_SYSTEMS) > 16:
        _NORMAL_FORM_SYSTEMS.popitem(last=False)
    return kb, confluent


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

def bundle_coset_table(b: Bundle) -> tuple[CosetTable, list[list[int]]]:
    t = coset_table(b.kb)
    ids = [[b.claim_factors(fs) for _, fs in row] for row in t.edges]
    return t, ids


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
