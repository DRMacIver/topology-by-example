"""Replay the pinned pi-Base implications from canonical, unconditional Lean rules.

The source supplies queries only. SAT finds a small set of canonical theorems
for each replay. Lean checks those original rules. A separate propositional
check verifies their sufficiency in the source direction without using SAT
or relying on any cross-id on a theorem.
"""

from __future__ import annotations

from dataclasses import dataclass

from pysat.solvers import Solver

from .content import Content, GroundClause, Literal
from .pibase import And, Atom, PiBase


@dataclass(frozen=True)
class Replay:
    uid: str
    hypotheses: tuple[Literal, ...]
    conclusion: Literal
    support: tuple[str, ...]

    def clause(self, subject: str) -> GroundClause:
        """A clause for content.propagate, with its source identifier as the reason."""
        if not self.support:
            raise ValueError(f"{self.uid} has no proof")
        literals = [(subject, p, not v) for p, v in self.hypotheses]
        return self.uid, "lean", (*literals, (subject, *self.conclusion))


def replays(c: Content, pb: PiBase) -> list[Replay]:
    """Include unresolved queries with empty support, never usable as rules."""
    mapping = {}
    for prop in c.properties.values():
        if prop.pibase_literal:
            uid, sign = prop.pibase_literal
            if uid in mapping:
                raise ValueError(f"ambiguous pi-Base property {uid}")
            mapping[uid] = prop.id, sign

    def translate(atom):
        if not isinstance(atom, Atom):
            raise ValueError(f"expected a pi-Base literal, got {atom}")
        pid, sign = mapping[atom.property]
        return pid, sign == atom.value

    numbers = {p: i for i, p in enumerate(sorted(c.properties), 1)}

    def encode(literals):
        return tuple(sorted(numbers[p] if v else -numbers[p] for p, v in literals))

    rules = {}
    for theorem in sorted(c.implications(), key=lambda t: t.id):
        if theorem.status != "lean":
            continue
        forbidden = theorem.forbidden()
        if theorem.conditions == ((None, "nonempty"),):
            forbidden = forbidden | {("empty-space-property", False)}
        elif theorem.conditions:
            continue
        rules[encode(forbidden)] = theorem.id
    selectors = {i: tid for i, tid in enumerate(rules.values(), len(numbers) + 1)}
    clauses = [[-i, *(-v for v in rule)] for i, rule in zip(selectors, rules, strict=True)]
    result = []
    try:
        from ._query import SatSolver as _NativeSat
    except ImportError:
        _NativeSat = None
    ctx = _NativeSat(clauses) if _NativeSat is not None else Solver(bootstrap_with=clauses)
    with ctx as sat:
        for uid, t in sorted(pb.theorems.items()):
            hypotheses = tuple(map(translate, t.when.subs if isinstance(t.when, And) else [t.when]))
            p, v = translate(t.then)
            goal = encode((*hypotheses, (p, not v)))
            support = ()
            if goal in rules:
                support = (rules[goal],)
            elif not sat.solve(assumptions=[*goal, *selectors]):
                core = sorted(set(sat.get_core()).intersection(selectors))
                for i in core.copy():
                    if not sat.solve(assumptions=[*goal, *(j for j in core if j != i)]):
                        core.remove(i)
                support = tuple(selectors[i] for i in core)
            result.append(Replay(uid, hypotheses, (p, v), support))
    return result


def check_support(c: Content, query: Replay) -> bool:
    """Refute a counterexample using only the named rules, independently of SAT."""
    if not query.support:
        return False
    forbidden = []
    for tid in query.support:
        t = c.theorems[tid]
        if t.kind != "implication" or t.status != "lean" or t.axioms:
            return False
        literals = set(t.hypotheses)
        if t.conclusion is not None:
            p, sign = t.conclusion
            literals.add((p, not sign))
        if t.conditions:
            if t.conditions != ((None, "nonempty"),):
                return False
            literals.add(("empty-space-property", False))
        forbidden.append(literals)

    def refuted(facts):
        # A forbidden conjunction with one missing literal forces its opposite.
        # If propagation stalls, both choices must rule out a counterexample.
        while True:
            active = [rule - facts for rule in forbidden
                      if not any((p, not v) in facts for p, v in rule)]
            if not active:
                return False
            missing = min(active, key=len)
            if not missing:
                return True
            p, sign = next(iter(missing))
            if len(missing) > 1 and not refuted(facts | {(p, sign)}):
                return False
            facts.add((p, not sign))

    p, sign = query.conclusion
    return refuted(set(query.hypotheses) | {(p, not sign)})


def deduce(queries: list[Replay], given: dict[str, bool]):
    """Apply only the replayed pi-Base clauses, preserving the source IDs in reasons."""
    from .content import Derivation, propagate

    facts = {("X", p): Derivation(value, "claimed") for p, value in given.items()}
    results, conflicts = propagate(facts, [q.clause("X") for q in queries if q.support])
    return {p: d for (_, p), d in results.items()}, conflicts


def main() -> None:
    import argparse
    import json
    from dataclasses import asdict

    from . import SOURCES_DIR
    from .content import load_content
    from .pibase import load_pibase

    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--missing", action="store_true", help="list the outstanding implications")
    mode.add_argument("--deduce", nargs="+", metavar="LITERAL", help="canonical property IDs, ~ for negation")
    args = parser.parse_args()
    content = load_content()
    queries = replays(content, load_pibase(SOURCES_DIR / "pi-base"))
    if args.deduce:
        given = {}
        for literal in args.deduce:
            p = literal.removeprefix("~")
            if p not in content.properties or p in given:
                parser.error(f"unknown or repeated property: {literal}")
            given[p] = p == literal
        facts, conflicts = deduce(queries, given)
        print(json.dumps(dict(facts={p: asdict(d) for p, d in facts.items()}, conflicts=conflicts), indent=2))
    else:
        print(json.dumps([asdict(q) for q in queries if not args.missing or not q.support], indent=2))


if __name__ == "__main__":
    main()
