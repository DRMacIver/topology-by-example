"""Sufficient hypotheses for the two transversal dichotomies.

From the repository root run
    uv run --no-sync python notes/transversal-survey.py
See transversal-survey.md for how to read the results.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
"""

from __future__ import annotations

import argparse
import csv
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path

from pysat.solvers import Solver

from topology_by_example.content import (
    axiom_closure,
    consistency_covered,
    load_content,
    space_requirements,
    space_row,
)
from topology_by_example.profile_dag import extract_theory_cnf, precompute_space_rows
from topology_by_example.profile_seeds import supplement, verified_values


TARGETS = {
    "full-transversal-dichotomy": "alpha-1-5",
    "partial-transversal-dichotomy": "alpha-3",
}


def premises(atoms):
    """Conjunctions of size one or two on distinct properties."""
    for a in atoms:
        yield (a,)
    for a, b in combinations(atoms, 2):
        if abs(a) != abs(b):
            yield a, b


def projection(clauses, atoms, *ambient):
    """All feasible one- and two-literal hypotheses under fixed assumptions.

    Each satisfying assignment witnesses all pairs in its restriction to the
    requested vocabulary. Skip queries already answered by such a witness.
    The diagonal records singletons. Negating both signs of one property is
    never needed. Only the current query can be ruled out by an UNSAT answer.
    """
    bit = {a: 1 << j for j, a in enumerate(atoms)}
    seen = dict.fromkeys(atoms, 0)
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        for x in ambient:
            solver.add_clause([x])
        for i, a in enumerate(atoms):
            for b in atoms[i:]:
                if seen[a] & bit[b] or a == -b:
                    continue
                if not solver.solve(assumptions=[a] if a == b else [a, b]):
                    if a == b:
                        break
                    continue
                chosen = [x for x in solver.get_model() if x in bit]
                mask = sum(bit[x] for x in chosen)
                for x in chosen:
                    seen[x] |= mask
    return {p for p in premises(atoms) if seen[p[0]] & bit[p[-1]]}


def minimal(sufficient):
    """Discard pairs if either member already suffices."""
    return {p for p in sufficient if len(p) == 1 or all((a,) not in sufficient for a in p)}


def consequences(solver, inputs, vocabulary):
    """Intersect models until every remaining literal is forced."""
    _, propagated = solver.propagate(assumptions=list(inputs))
    if not solver.solve(assumptions=list(inputs)):
        raise ValueError(f"Impossible candidate {inputs}")
    result = vocabulary.intersection(propagated)
    todo = vocabulary.intersection(solver.get_model()) - result
    while todo:
        a = todo.pop()
        if solver.solve(assumptions=[*inputs, -a]):
            todo.intersection_update(solver.get_model())
        else:
            result.add(a)
    return result


def weakest(clauses, sufficient):
    """Represent the weakest equivalence classes under logical implication.

    The consequences of a strictly stronger conjunction strictly contain
    those of a weaker one, since all conjuncts belong to our vocabulary.
    Process the smallest closures first and break ties lexicographically.
    """
    candidates = minimal(sufficient)
    vocabulary = {a for p in candidates for a in p}
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        solver.set_phases(sorted({-abs(x) for x in vocabulary}))
        closure = {p: consequences(solver, p, vocabulary) for p in sorted(candidates)}
    basis = {}
    for p in sorted(candidates, key=lambda t: (len(closure[t]), len(t), t)):
        for q in basis:
            if all(x in closure[p] for x in q):
                if closure[p] == closure[q]:
                    basis[q].append(p)
                break
        else:
            basis[p] = []
    return basis, closure


def counterexamples(rows, target, names, context=None):
    """Name a checked witness, preferring one with no extra assumptions."""
    index = defaultdict(int)
    sources = []
    for sid, requirements, values in sorted(rows, key=lambda r: (len(r[1]), len(r[0]), r[0])):
        if values.get(target) is not False:
            continue
        if context is not None and not context.issuperset(requirements):
            continue
        bit = 1 << len(sources)
        sources.append((sid, requirements))
        for a, key in names.items():
            if values.get(key) is True:
                index[a] |= bit
            elif values.get(key) is False:
                index[-a] |= bit

    def lookup(p):
        common = index[p[0]] & index[p[-1]]
        return sources[(common & -common).bit_length() - 1] if common else None

    return lookup


def examples(c, context):
    """Named spaces with their own hypotheses, or in a single axiom context."""
    for sid, _, values in precompute_space_rows(c):
        requires = tuple(sorted(space_requirements(c, sid)))
        if not consistency_covered(c, requires):
            raise ValueError(f"No joint consistency reference for {sid}: {requires}")
        if context is not None:
            if not context.issuperset(requires):
                continue
            if context:
                # Include implications available only under the additional axiom.
                values = dict(values)
                for key, truth in verified_values(space_row(c, sid, context)).items():
                    supplement(values, key, truth, sid)
        yield sid, requires, values


def verify_basis(clauses, target, basis, routes):
    """Check comparability and coverage without relying on projected closures."""
    with Solver(name="m22", bootstrap_with=clauses) as check:
        def possible(*lits):
            return check.solve(assumptions=list(dict.fromkeys(lits)))

        def implies(p, q):
            return all(not possible(*p, -x) for x in q)

        for p in basis:
            if not possible(*p) or possible(*p, -target):
                raise ValueError(f"Invalid representative {p}")
            if any(implies(p, q) for q in basis if p != q):
                raise ValueError(f"Comparable representatives including {p}")
        for p, q in routes.items():
            if not implies(p, q):
                raise ValueError(f"Invalid route {p} to {q}")
            if (p == q or p in basis[q]) != implies(q, p):
                raise ValueError(f"Alias list for {q} incorrect at {p}")


def clauses_for(theory, context):
    clauses = list(theory.zfc_clauses)
    if context:
        for axioms, extra in theory.conditional_clauses.items():
            if context.issuperset(axioms):
                clauses.extend(extra)
    return clauses


def verify_rows(c, theory, rows, context):
    """Check every known signed property of each carrier together in its context."""
    grouped = defaultdict(list)
    for sid, requires, values in rows:
        guards = context if context is not None else axiom_closure(c, requires)
        grouped[frozenset(guards)].append((sid, values))
    for guards, entries in grouped.items():
        with Solver(name="m22", bootstrap_with=clauses_for(theory, guards)) as solver:
            for sid, values in entries:
                assumptions = [theory.var[k] if v else -theory.var[k]
                               for k, v in values.items() if k in theory.var]
                if not solver.solve(assumptions=assumptions):
                    raise ValueError(f"Inconsistent row for {sid} under {sorted(guards)}")


def sum_rules(c):
    """Properties for which a binary sum satisfies the conjunction rule both ways."""
    return {t.rule_property for t in c.theorems.values()
            if t.kind == "transfer" and t.operator == "sum" and t.rule == "iff-all"
            and t.status == "lean" and t.zfc and t.unconditional}


def verify_separations(rows, rules, target, basis):
    """Check the concrete witnesses in the accompanying note.

    Each key chooses one representative of an equivalence class. A single
    sum may refute several comparisons. The measurable cardinal comparison
    has a separate theorem, so no ZFC counterexample is asserted for it.
    """
    game = "strategically-k-menger"
    compact = "k-omega-3-space"
    fan = "sequential-fan"
    exceptional = ("hereditarily-paracompact", compact)
    weaker = ("hereditarily-realcompact", game)
    representatives = {
        (TARGETS[target],): ("long-ray",),
        ("sigma-locally-finite-k-network",): ("rationals-plus-sequential-fan",),
        ("locally-countable", "weakly-first-countable"): ("omega-one", "symmetric-fan"),
        ("perfectly-normal", game): ("indiscrete-pair", "double-arrow", fan),
        exceptional: ("fort-uncountable", "double-arrow-cylinder", fan),
        ("monotonically-normal", game): ("omega-one-plus-one", fan),
        ("submetrizable", game): ("deletion-cantor", fan),
    }
    if target == "full-transversal-dichotomy":
        representatives[("gdelta-points", compact)] = ("double-arrow-square", fan)
    else:
        representatives[weaker] = ("tagged-level-compactum", fan)
    classes = [{frozenset(term.split()) for term in eq} for eq in basis]
    if len(representatives) != len(classes) or any(
            sum(frozenset(p) in eq for p in representatives) != 1 for eq in classes):
        raise ValueError("The classes have changed. Review the witness table.")
    needed = {k for p in representatives for k in p} | {target}
    if not needed <= rules:
        raise ValueError(f"Missing disjoint sum rules for {needed - rules}")
    named = {sid: values for sid, guards, values in rows if not guards}
    comparisons = 0
    for p, terms in representatives.items():
        for key in (*p, target):
            if not all(named[s].get(key) is True for s in terms):
                raise ValueError(f"{terms} does not certify {key}")
        if p != (TARGETS[target],) and not any(named[s].get("alpha-4") is False for s in terms):
            raise ValueError(f"No alpha-4 failure witnessed by {terms}")
        for q in representatives:
            if p == q or (p, q) == (exceptional, weaker):
                continue
            if not any(named[s].get(k) is False for k in q for s in terms):
                raise ValueError(f"No separation of {p} from {q} by {terms}")
            comparisons += 1
    print(f"Verified {comparisons} directed separations by spaces in ZFC")


def verify_pairs(rows, target, additional):
    """Check the four rows of the pair table, including all deletion witnesses."""
    full = target == "full-transversal-dichotomy"
    strong = ["cosmic", "monotonically-normal", "perfectly-normal",
              "perfectly-normal-t1", "separable-compression", "sigma-space", "submetrizable"]
    if not full:
        strong.append("hereditarily-realcompact")
    compact = "k-omega-3-space"
    games = ["hemicompact", "k-omega-1-space", compact, "markov-k-menger",
             "markov-k-rothberger", "strategically-k-menger", "strategically-k-rothberger"]
    local = ["countable", "countably-infinite", "locally-countable"]
    other = [*local, "countable-network", "gdelta-diagonal", "gdelta-points", "gdelta-space",
             "hereditarily-lindelof", "hereditarily-paracompact", "markov-rothberger",
             "sigma-locally-finite-network"]
    table = [
        (strong, games),
        (other, [compact]),
        (local, ["symmetrizable", "weakly-first-countable"]),
        (["markov-rothberger"], ["symmetrizable"]),
    ]
    named = {sid: values for sid, guards, values in rows if not guards}
    left = "tagged-level-space" if full else "star-branch-space"
    line = "tagged-level-line" if full else "star-branch-line"
    if named[left].get("hereditarily-realcompact") is not True:
        raise ValueError(f"Missing hereditary realcompactness of {left}")
    expected = set()
    for xs, ys in table:
        for x in xs:
            for y in ys:
                for sid, prop in [(left, x), ("continuum-cube" if y in games else line, y)]:
                    if named[sid].get(prop) is not True or named[sid].get(target) is not False:
                        raise ValueError(f"Cannot verify the deletion witness {sid} for {prop}")
                pair = frozenset([x, y])
                if pair in expected:
                    raise ValueError(f"Repeated pair {x}, {y}")
                expected.add(pair)
    if additional != expected:
        raise ValueError(f"The extra pairs have changed: {additional ^ expected}")
    for pair in expected:
        sid = "sequential-fan" if pair.intersection(games) else "symmetric-fan"
        facts = named[sid]
        if (facts.get("alpha-4") is not False or facts.get(target) is not True
                or any(facts.get(x) is not True for x in pair)):
            raise ValueError(f"Missing witness against alpha-4 for {pair}")
    print(f"Verified {len(expected)} extra pairs, both deletions and failure of alpha-4")


def sums(c, rows, *, collect=None):
    """For signed queries, build small sums using unconditional iff-all rules.

    Positive premises must hold on every summand. Each negative premise and
    failure of the goal need just one summand each, so three always suffice.
    """
    rules = sum_rules(c)
    sources = []
    index = defaultdict(int)
    for sid, guards, values in sorted(rows, key=lambda r: (len(r[0]), r[0])):
        if guards:
            continue
        bit = 1 << len(sources)
        sources.append((sid, values))
        for key in rules & values.keys():
            index[key, values[key]] |= bit

    def witness(target, premise):
        if target not in rules or any(k not in rules for k, _ in premise):
            return None
        candidates = (1 << len(sources)) - 1
        required = [target]
        for k, v in premise:
            if v:
                candidates &= index[k, True]
            else:
                required.append(k)
        if len(required) == 1:
            return None
        choices = [candidates & index[k, False] for k in required]
        if not all(choices):
            return None
        # Use one summand for two negative literals wherever possible.
        if len(choices) == 3:
            for i, j in combinations(range(3), 2):
                shared = choices[i] & choices[j]
                if shared:
                    choices = [shared, choices[3 - i - j]]
                    break
        leaves = [sources[(m & -m).bit_length() - 1] for m in choices]
        for k, v in [*premise, (target, False)]:
            signs = [values.get(k) for _, values in leaves]
            if (v and not all(signs)) or (not v and False not in signs):
                raise ValueError(f"Invalid disjoint sum for {k}")
        expr = leaves[0][0]
        for sid, _ in leaves[1:]:
            expr = f"sum({expr},{sid})"
        if collect is not None and expr not in collect:
            determined = {}
            for k in rules:
                signs = [v.get(k) for _, v in leaves]
                if False in signs:
                    determined[k] = False
                elif all(signs):
                    determined[k] = True
            collect[expr] = determined
        return expr

    return witness


def survey(counted, theory, rows, *, signed=False, context=None, csv_out=None, verify=False,
           sum_witness=None, comparison_rules=None):
    names = {theory.var[k]: k for k in sorted(counted)}
    atoms = tuple(names)
    if signed:
        atoms += tuple(-x for x in atoms)
    clauses = clauses_for(theory, context)

    def show(p):
        return " ".join(("~" if x < 0 else "") + names[abs(x)] for x in p)

    def possible(*assumptions):
        feasible = projection(clauses, atoms, *assumptions)
        if verify:
            with Solver(name="m22", bootstrap_with=clauses) as check:
                direct = {p for p in premises(atoms)
                          if check.solve(assumptions=list(dict.fromkeys((*assumptions, *p))))}
            if feasible != direct:
                raise ValueError(f"Disagreement on {feasible ^ direct}")
        return feasible

    print(f"{len(names)} counted properties, {len(clauses)} clauses and {len(rows)} named rows")
    label = " ".join(sorted(context)) if context else "ZFC"
    print("Context", label, flush=True)
    with Solver(name="g4", bootstrap_with=clauses) as check:
        if not check.solve():
            raise ValueError("The background theory is inconsistent")
    feasible = possible()
    for target, alpha in TARGETS.items():
        witness = counterexamples(rows, target, names, context)
        available = possible(-theory.var[target])
        via_alpha = feasible - possible(-theory.var[alpha])
        sufficient = feasible - available
        assert available <= feasible and via_alpha <= sufficient
        irredundant = minimal(sufficient)
        basis, closure = weakest(clauses, sufficient)
        routes = {p: next(q for q in basis if all(x in closure[p] for x in q))
                  for p in irredundant}
        if verify:
            verify_basis(clauses, theory.var[target], basis, routes)
        pos_basis = [p for p, eq in basis.items()
                     if any(all(x > 0 for x in q) for q in (p, *eq))]
        print("\n" + target)
        print("Weakest classes", len(basis), "with positive representative", len(pos_basis))
        for p in sorted(basis, key=lambda x: (len(x), x)):
            print("  " + " = ".join(map(show, (p, *basis[p]))))

        if comparison_rules is not None:
            classes = [[show(x) for x in (p, *eq)] for p, eq in basis.items()]
            verify_separations(rows, comparison_rules, target, classes)
            verify_pairs(rows, target, {frozenset(show(p).split()) for p in irredundant
                                        if len(p) == 2 and p not in via_alpha})

        results = {1: Counter(), 2: Counter()}
        units = defaultdict(list)
        for p in premises(atoms):
            source = witness(p)
            compound = None
            if sum_witness and any(x < 0 for x in p) and (not source or source[1]):
                compound = sum_witness(target, [(names[abs(x)], x > 0) for x in p])
                if compound:
                    source = (compound, ())
            route = ""
            if p not in feasible:
                status = "incompatible"
            elif p in sufficient:
                if p not in irredundant:
                    status = "redundant"
                else:
                    status = "alpha" if p in via_alpha else "additional"
                    route = show(routes[p])
            elif compound:
                status = "sum"
            elif source:
                status = "conditional" if source[1] and context is None else "counterexample"
            else:
                status = "unsettled"
            if source and p not in available:
                raise ValueError(f"{source} contradicts the theory on {show(p)} and {target}")
            results[len(p)][status] += 1
            if len(p) == 1:
                units[status].append(show(p))
            if csv_out:
                sid, requires = source or ("", ())
                csv_out.writerow([target, show(p[:1]), show(p[1:]), status, route,
                                  sid, " ".join(requires), label])
        for n, table in results.items():
            print(n, "premise(s)", sum(table.values()), dict(sorted(table.items())))
        for key in sorted(units):
            print(" ", key, " ".join(units[key]) if key != "counterexample" else len(units[key]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--signed", action="store_true", help="also test negations and, in ZFC, disjoint sums as witnesses")
    parser.add_argument("--assume", help="one additional axiom literal from the catalogue")
    parser.add_argument("--csv", type=Path, help="write the full classification to this file")
    parser.add_argument("--compare", action="store_true",
                        help="check the ZFC separation table for the weakest classes")
    parser.add_argument("--verify", action="store_true",
                        help="cross-check projections and weakest classes by direct MiniSat queries")
    args = parser.parse_args()
    if args.assume and args.compare:
        parser.error("--compare checks the ZFC table, so it cannot be combined with --assume")
    c = load_content()
    if c.problems:
        raise ValueError(c.problems[:3])
    context = None
    if args.assume:
        if args.assume.removeprefix("~") not in c.axioms:
            parser.error("unknown axiom")
        if not consistency_covered(c, [args.assume]):
            parser.error("no relative consistency reference for the requested axiom")
        context = axiom_closure(c, [args.assume])
        if any("~" + x in context for x in context):
            parser.error("contradictory axiom consequences")
    if args.compare:
        reflections = {frozenset(clause) for t in c.theorems.values()
                       if t.kind == "transfer" and t.operator == "sum"
                       and t.status == "lean" and t.zfc and t.unconditional for clause in t.clauses}
        for role in ("arg1", "arg2"):
            clause = frozenset({("result", "alpha-4", False), (role, "alpha-4", True)})
            if clause not in reflections:
                raise ValueError(f"Missing reflection of alpha-4 to {role}")
    theory = extract_theory_cnf(c)
    rows = list(examples(c, context))
    if args.verify:
        verify_rows(c, theory, rows, context)
    compounds = {} if args.verify else None
    use_sums = args.signed and context is None
    options = dict(signed=args.signed, context=context, verify=args.verify,
                   comparison_rules=sum_rules(c) if args.compare else None,
                   sum_witness=sums(c, rows, collect=compounds) if use_sums else None)
    if args.csv:
        with args.csv.open("w", newline="", encoding="utf-8") as out:
            writer = csv.writer(out, lineterminator="\n")
            writer.writerow(["goal", "first", "second", "status", "sufficient_via",
                             "example", "requires", "context"])
            survey(c.counted_properties, theory, rows, csv_out=writer, **options)
    else:
        survey(c.counted_properties, theory, rows, **options)
    if compounds:
        verify_rows(c, theory, ((s, (), v) for s, v in compounds.items()), None)
        print(f"Verified iff-all signs on {len(compounds)} distinct disjoint sums")


if __name__ == "__main__":
    main()
