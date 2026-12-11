"""Use the canonical property theory to propose further implications between literature questions."""
from __future__ import annotations

from collections import defaultdict
from functools import lru_cache
from itertools import permutations
import re

from topology_by_example.frontier import Theory


def normalize(text):
    """Unqualify common namespaces for discovery. Lean checks the generated term."""
    return re.sub(r"\b(?:TopologyByExample|TopologicalSpace)\.", "", re.sub(r"\s+", " ", text.strip()))


def semantic_edges(content, shapes):
    from problem_implications import unparen

    props = {normalize(re.sub(r"\bX\b", "«bound0»", p.lean)): pid
             for pid, p in content.properties.items() if p.lean}
    @lru_cache(None)
    def literal(atom):
        atom = unparen(atom)
        sign = not atom.startswith("¬")
        body = unparen(atom if sign else atom[1:].strip())
        p = props.get(normalize(body))
        return (p, sign) if p else None

    theory = Theory(content)
    @lru_cache(None)
    def entails(facts, wanted):
        return theory.consistent(facts) and theory.entails(facts, [wanted])

    def covered(wanted, available):
        for atom in wanted - available:
            l = literal(atom)
            if l is None or not entails(frozenset(p for a in available if (p := literal(a))), l):
                return False
        return True

    groups = defaultdict(list)
    for pid, s in shapes.items():
        # Terminal canonical predicates can be compared under known implications.
        key = None if literal(s.terminal) else s.terminal
        groups[s.binders, s.universal, key].append(pid)
    atoms = {pid: frozenset(sh.atoms) for pid, sh in shapes.items()}
    try:
        for members in groups.values():
            for a, b in permutations(members, 2):
                x, y = shapes[a], shapes[b]
                required, given = (atoms[a], atoms[b]) if x.universal else (atoms[b], atoms[a])
                if required <= given and x.terminal == y.terminal:
                    continue
                if x.universal and x.terminal != y.terminal:
                    if (not covered({y.terminal}, given | {x.terminal})
                            or covered({y.terminal}, given)):
                        continue
                if covered(required, given):
                    yield a, b
    finally:
        theory.close()


def record_bridges(shapes, recorded):
    """Try a single missing premise for implications adjacent to recorded problems."""
    groups = defaultdict(list)
    for pid, sh in shapes.items():
        groups[sh.universal, sh.binders, sh.terminal].append(pid)
    for members in groups.values():
        for a, b in permutations(members, 2):
            if (a in recorded) == (b in recorded):
                continue
            x, y = shapes[a], shapes[b]
            required, available = ((set(x.atoms), set(y.atoms)) if x.universal else
                                   (set(y.atoms), set(x.atoms)))
            overlap = len(required & available)
            if len(required - available) == 1 and available - required and overlap >= (1 if x.universal else 2):
                yield a, b


def semantic_proof(x, y):
    args = [f"x{i}" for i in range(x.arity)]
    given, required = (y.atoms, x.atoms) if x.universal else (x.atoms, y.atoms)
    hyps = [f"h{i}" for i in range(len(given))]
    tactic = "(by first | assumption | infer_instance | solve_by_elim | exact?)"
    used = [hyps[given.index(a)] if a in given else tactic for a in required]
    if x.universal:
        body = "  have hc := @source " + " ".join(args + used)
        end = "  exact hc" if x.terminal == y.terminal else "  first | exact hc | infer_instance | exact?"
        return "by\n  intro source " + " ".join(args + hyps) + "\n" + body + "\n" + end
    unpack = ", ".join(args + hyps)
    return f"by\n  rintro ⟨{unpack}⟩\n  exact ⟨" + ", ".join(args + used) + "⟩"
