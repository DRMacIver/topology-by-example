"""Checked tables of shortest disjoint sums for two independent sets of questions.

An example's index starts with the letter of the property it is meant to
falsify. There can be several maximal examples for the same letter. Work with
failures, so disjoint sums are unions, and the one-point space is the identity.
"""

from itertools import combinations, product

from .content import chain_resolvent
from .sparse_studies import recipe_pattern


def _unconditional(content, tid):
    t = content.theorems[tid]
    if t.status != "lean" or t.axioms or t.conditions:
        raise ValueError(f"Expected an unconditional law: {tid}")
    return t


def _check_laws(content, key, arrows, proofs):
    """Match each printed restriction and sum rule to the underlying results."""
    for p in key.values():
        t = _unconditional(content, "sum-" + p)
        if (t.operator, t.rule, t.rule_property) != ("sum", "iff-all", p):
            raise ValueError(f"Disjoint sums must take conjunction for {p}")
    for lhs, rhs in arrows.items():
        for y in rhs:
            default = "-".join(key[x] for x in lhs) + "-implies-" + key[y]
            ids = proofs.get((lhs, y), (default,))
            laws = [_unconditional(content, tid) for tid in ids]
            forbidden = laws[0].forbidden() if len(laws) == 1 else chain_resolvent(content, ids)
            if set(forbidden) != {(key[x], True) for x in lhs} | {(key[y], False)}:
                raise ValueError(f"Wrong implication for {lhs} -> {y}")


def _subsets(values):
    for n in range(len(values) + 1):
        yield from combinations(values, n)


def shortest_sums(letters, arrows, examples):
    """Check maximality first, then enumerate each sum in order of increasing length."""
    rules = [(set(lhs), y) for lhs, rhs in arrows.items() for y in rhs if y in letters]
    if any(not xs.issubset(letters) for xs, _ in rules):
        raise ValueError(f"Implication between factors for {letters}")
    allowed = {frozenset(f) for f in _subsets(letters)
               if all(y not in f or not xs.isdisjoint(f) for xs, y in rules)}
    generators = {k: frozenset(f) for k, f in examples.items() if k[0] in letters}
    # The same set can be minimal for several letters. Print it just once.
    required = set()
    for x in letters:
        minimal = {f for f in allowed if x in f and not any(x in g and g < f for g in allowed)}
        required.update(minimal)
        if not minimal.issubset(generators.values()) or any(
            f not in minimal for k, f in generators.items() if k[0] == x
        ):
            raise ValueError(f"Wrong maximal examples omitting {x}: expected {minimal}")
    if len(generators) != len(required):
        raise ValueError("Duplicate maximal examples")

    shortest = {}
    for indices in _subsets(generators):
        failures = frozenset().union(*(generators[k] for k in indices))
        shortest.setdefault(failures, indices)
    if shortest.keys() != allowed:
        raise ValueError(f"The sums and the implications disagree on {letters}")
    return {"".join("0" if x in f else "1" for x in letters): indices
            for f, indices in shortest.items()}


def checked_atlas(content, study, key, split, arrows, proofs, examples):
    """Independently recover the whole classification from the examples and arrows."""
    if tuple(key.values()) != tuple(study.properties) or study.ambient:
        raise ValueError("Update the key for this study")
    _check_laws(content, key, arrows, proofs)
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
