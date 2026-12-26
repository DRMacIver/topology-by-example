"""Checked tables of shortest disjoint sums for one or two sets of questions.

An example's index starts with the letter of the property it is meant to
falsify. There can be several maximal examples for the same letter. Work with
failures, so disjoint sums are unions, and the one-point space is the identity.
"""

from collections import deque
from itertools import product

from .content import chain_resolvent, expand_rule
from .sparse_studies import recipe_pattern


def _implication(content, tid, axioms):
    t = content.theorems[tid]
    if (t.kind != "implication" or t.status != "lean" or t.conditions
            or not set(t.axioms).issubset(axioms)):
        raise ValueError(f"Implication unavailable under these hypotheses: {tid}")
    return t


def check_laws(content, key, arrows, proofs, *, axioms=()):
    """Match each printed restriction and sum rule to the underlying results."""
    # Preservation and reflection may be proved in separate records.
    sum_clauses = {
        frozenset(clause)
        for t in content.theorems.values()
        if t.operator == "sum" and t.status == "lean" and not t.axioms and not t.conditions
        for clause in t.clauses
    }
    for p in key.values():
        if not all(frozenset(c) in sum_clauses for c in expand_rule("iff-all", p, 2)):
            raise ValueError(f"Disjoint sums must take conjunction for {p}")
    for lhs, rhs in arrows.items():
        for y in rhs:
            default = "-".join(key[x] for x in lhs) + "-implies-" + key[y]
            ids = proofs.get((lhs, y), (default,))
            laws = [_implication(content, tid, axioms) for tid in ids]
            forbidden = laws[0].forbidden() if len(laws) == 1 else chain_resolvent(content, ids)
            if set(forbidden) != {(key[x], True) for x in lhs} | {(key[y], False)}:
                raise ValueError(f"Wrong implication for {lhs} -> {y}")


def _allowed(letters, rules):
    # Extend a partial assignment only while every fully specified rule holds.
    # A one bit denotes a failure, so a failed conclusion needs a failed premise.
    bit = {x: 1 << i for i, x in enumerate(letters)}
    checks = {b: [] for b in bit.values()}
    for xs, y in rules:
        lhs = sum(bit[x] for x in xs)
        last = max(bit[x] for x in xs | {y})
        checks[last].append((lhs, bit[y]))
    masks = [0]
    for b, tests in checks.items():
        masks = [m for old in masks for m in (old, old | b)
                 if all(not m & y or m & xs for xs, y in tests)]
    return {frozenset(x for x, b in bit.items() if m & b) for m in masks}


def shortest_sums(letters, arrows, examples):
    """Check maximality first, then enumerate each sum in order of increasing length."""
    rules = [(set(lhs), y) for lhs, rhs in arrows.items() for y in rhs if y in letters]
    if any(not xs.issubset(letters) for xs, _ in rules):
        raise ValueError(f"Implication between factors for {letters}")
    allowed = _allowed(letters, rules)
    by_size = sorted(allowed, key=len)
    generators = {k: frozenset(f) for k, f in examples.items() if k[0] in letters}
    # The same set can be minimal for several letters. Print it just once.
    required = set()
    for x in letters:
        minimal = set()
        for f in by_size:
            if x in f and not any(g < f for g in minimal):
                minimal.add(f)
        required.update(minimal)
        if not minimal.issubset(generators.values()) or any(
            f not in minimal for k, f in generators.items() if k[0] == x
        ):
            raise ValueError(f"Wrong maximal examples omitting {x}: expected {minimal}")
    if len(generators) != len(required):
        raise ValueError("Duplicate maximal examples")

    # Every union is a vertex. Its continuations depend only on the union,
    # so a breadth-first search needs just one path to each, even for large
    # generating families. Insertion order breaks ties between shortest paths.
    shortest = {frozenset(): ()}
    queue = deque(shortest)
    while queue:
        failures = queue.popleft()
        for k, extra in generators.items():
            combined = failures | extra
            if combined not in shortest:
                shortest[combined] = (*shortest[failures], k)
                queue.append(combined)
    if shortest.keys() != allowed:
        raise ValueError(f"The sums and the implications disagree on {letters}")
    return {"".join("0" if x in f else "1" for x in letters): indices
            for f, indices in shortest.items()}


def checked_atlas(content, study, key, split, arrows, proofs, examples):
    """Independently recover the whole classification from the examples and arrows."""
    if tuple(key.values()) != tuple(study.properties) or study.ambient:
        raise ValueError("Update the key for this study")
    check_laws(content, key, arrows, proofs)
    identity, _ = recipe_pattern(content, study.properties, "one-point-space")
    if identity != (1 << len(key)) - 1:
        raise ValueError("The one-point space must satisfy all properties")
    failures = {}
    for k, (recipe, _) in examples.items():
        if k[0] not in key:
            raise ValueError(f"Unknown example index {k}")
        mask, _ = recipe_pattern(content, study.properties, recipe)
        failures[k] = frozenset(x for i, x in enumerate(key) if not mask & (1 << i))
    letters = "".join(key)
    left = shortest_sums(letters[:split], arrows, failures)
    right = shortest_sums(letters[split:], arrows, failures)
    pairs = {a + b for a, b in product(left, right)}
    manifest = study.sparse.manifest
    if pairs != set(manifest["candidate_patterns"]):
        raise ValueError("The implications must give exactly the projected candidates")
    if pairs != {w["pattern"] for w in manifest["witnesses"] if not w.get("axioms")}:
        raise ValueError("The study must witness every pair unconditionally")
    return failures, left, right
