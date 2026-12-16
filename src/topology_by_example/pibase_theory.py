"""Replay the pinned pi-Base implications from canonical, unconditional Lean rules.

The source supplies queries only. SAT finds a small set of canonical theorems
for each replay. The generated Lean declarations check the actual implication
in the source direction, independently of SAT and of any cross-id on a theorem.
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
    with Solver(bootstrap_with=clauses) as sat:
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


def _refutation(c: Content, query: Replay, proofs: dict[str, str]) -> list[str]:
    """Unit propagation with case splits. Each unit step refutes the opposite literal."""
    from .content_lean import _lit

    def opposite(lit):
        return lit[0], not lit[1]

    rules = []
    for tid in query.support:
        t = c.theorems[tid]
        premises = list(t.hypotheses)
        if t.conditions:
            premises.append(("empty-space-property", False))
        rules.append((t, premises + ([opposite(t.conclusion)] if t.conclusion else [])))

    def contradiction(t, facts):
        args = [facts[h] for h in t.hypotheses]
        if t.conditions:
            args.append(f"(not_isEmpty_iff.mp {facts['empty-space-property', False]})")
        term = " ".join([proofs[t.id], *args])
        if t.conclusion is None:
            return term
        other = facts[opposite(t.conclusion)]
        return f"{other} ({term})" if t.conclusion[1] else f"{term} {other}"

    def prove(facts, indent):
        lines = []
        while True:
            active = [(t, [h for h in clause if h not in facts]) for t, clause in rules
                      if not any(opposite(h) in facts for h in clause)]
            t, missing = min(active, key=lambda item: len(item[1]))
            if not missing:
                return lines + [indent + "exact " + contradiction(t, facts)]
            lit = missing[0]
            name = f"h{len(facts)}"
            if len(missing) > 1:
                lines.append(f"{indent}by_cases {name} : {_lit(c, *lit, 'X')}")
                for case in (lit, opposite(lit)):
                    value = name if lit[1] or case == lit else f"(Classical.byContradiction {name})"
                    branch = prove({**facts, case: value}, indent + "  ")
                    branch[0] = indent + "· " + branch[0][len(indent) + 2:]
                    lines.extend(branch)
                return lines
            body = contradiction(t, {**facts, lit: "h"})
            proof = f"fun h ↦ {body}" if lit[1] else f"Classical.byContradiction fun h ↦ {body}"
            lines.append(f"{indent}have {name} : {_lit(c, *opposite(lit), 'X')} := {proof}")
            facts[opposite(lit)] = name

    facts = {lit: f"h{i}" for i, lit in enumerate(query.hypotheses)}
    names = " ".join(facts.values())
    name = f"h{len(facts)}"
    if query.conclusion[1]:
        lines = [f"  intro {names}"] if names else []
        lines.extend(["  apply Classical.byContradiction", f"  intro {name}"])
    else:
        lines = ["  intro " + " ".join([*facts.values(), name])]
    facts[opposite(query.conclusion)] = name
    return lines + prove(facts, "  ")


def render_replays(c: Content, pb: PiBase) -> list[str]:
    """Specialize the canonical proofs to X before propositional reasoning."""
    from .content_lean import _implication, _lit

    lines = [
        "-- Statements adapted from pi-Base/data (CC BY 4.0). See data/sources/pi-base/NOTICE.md.",
        "-- Replay generator by Codex (OpenAI), directed by David R. MacIver.",
    ]
    # A private lemma about cardinalities alone has no topology parameter.
    size_properties = {
        "empty-space-property", "subsingleton", "nondegenerate", "at-least-three-points",
        "at-least-four-points", "finite", "countable", "countably-infinite", "below-measurable",
        "cardinality-aleph-one", "cardinality-less-than-c", "cardinality-at-most-c",
        "cardinality-c", "cardinality-less-than-2-to-c", "cardinality-at-most-2-to-c",
        "cardinality-2-to-c",
    }
    proofs = {}
    for query in replays(c, pb):
        if not query.support:
            continue
        for tid in query.support:
            if tid not in proofs:
                name = f"rule{len(proofs)}"
                rule = c.theorems[tid]
                first, *rest = _implication(c, rule)
                if rule.properties() <= size_properties:
                    first = first.replace(" [TopologicalSpace X]", "", 1)
                    proofs[tid] = f"@{name} X"
                else:
                    proofs[tid] = f"@{name} X _"
                lines.extend(["", f"-- {tid}", first.replace("example ", f"private theorem {name} "), *rest])
        target = " → ".join(f"({_lit(c, p, v, 'X')})" for p, v in (*query.hypotheses, query.conclusion))
        topology = " [TopologicalSpace X]"
        if ({p for p, _ in (*query.hypotheses, query.conclusion)} <= size_properties
                and all(c.theorems[tid].properties() <= size_properties for tid in query.support)):
            topology = ""
        lines.extend(["", f"/-- pi-Base {query.uid}. -/",
                      f"public theorem {query.uid} (X : Type u){topology} :"])
        direct = c.theorems[query.support[0]]
        if (len(query.support) == 1 and not direct.conditions and direct.hypotheses == query.hypotheses
                and direct.conclusion == query.conclusion):
            lines.append(f"    {target} := {proofs[direct.id]}")
        else:
            lines.append(f"    {target} := by")
            lines.extend(_refutation(c, query, proofs))
        lines.append(f"assert_standard_axioms {query.uid}")
    return lines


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
