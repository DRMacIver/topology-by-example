"""Replay the research selection against its original inputs. No Lean or publication side effects."""

from argparse import ArgumentParser
from collections import Counter, defaultdict
from contextlib import closing
import csv
import json
from itertools import combinations
from pathlib import Path
import subprocess

from pysat.solvers import Solver

from topology_by_example.construct import Refutations
from baseline import CATALOGUE, PROBLEMS, SOLUTIONS, add_baseline, baseline
from topology_by_example.neighborhood import all_space_profiles
from topology_by_example.open_problems import load_solutions
from topology_by_example.reconstruction import generated_targets


HERE = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise ValueError(message)


def inputs(path, variables):
    def literal(token):
        n = variables[token.removeprefix("~")]
        return -n if token.startswith("~") else n

    for line in (HERE / path).read_text().splitlines():
        key, *tokens = line.split()
        yield key, tuple(map(literal, tokens))


def theory(content, axioms=()):
    with closing(Refutations(content, axioms)) as ref:
        for selector, clause in ref.clauses.items():
            label = ref.selectors[selector]
            yield label.get("theorem") or label["condition"], clause


def explain(rules, facts, names):
    """Display a sufficient subset of clauses, with a unit derivation when possible."""
    def fmt(n):
        return ("~" if n < 0 else "") + names[abs(n)]

    guarded = dict(enumerate(rules, len(names) + 1))
    with Solver(name="g4") as solver:
        for n, (_, clause) in guarded.items():
            solver.add_clause([-n, *clause])
        require(not solver.solve(assumptions=[*facts, *guarded]), "No contradiction")
        core = sorted(set(solver.get_core()) & guarded.keys())
        for n in core.copy():
            if not solver.solve(assumptions=[*facts, *(i for i in core if i != n)]):
                core.remove(n)
    print("Assume", *map(fmt, facts))
    known = set(facts)
    while core:
        for n in core:
            label, clause = guarded[n]
            rest = [v for v in clause if -v not in known]
            if len(rest) <= 1:
                print(label, *(fmt(-v) for v in clause if -v in known),
                      "=>", fmt(rest[0]) if rest else "contradiction")
                if not rest:
                    return
                known.update(rest)
                core.remove(n)
                break
        else:
            print("Remaining inconsistent disjunctions")
            for n in core:
                label, clause = guarded[n]
                print(label, " OR ".join(fmt(v) for v in clause if -v not in known))
            return


def novelty(triples, core, base, stronger, nvars):
    # The extra conditional implications are pooled only as a conservative filter.
    with Solver(name="g4", bootstrap_with=stronger) as solver:
        for key, t in triples.items():
            require(solver.solve(assumptions=t), f"{key} already excluded")

    with Solver(name="g4", bootstrap_with=base) as solver:
        models = {}
        for key, t in triples.items():
            require(solver.solve(assumptions=t), key)
            models[key] = set(solver.get_model())

        def implies(t, u):
            return all(i in t or not solver.solve(assumptions=[*t, -i]) for i in u)

        for a, b in combinations(triples, 2):
            t, u = triples[a], triples[b]
            if models[a].issuperset(u) and models[b].issuperset(t):
                require(not (implies(t, u) and implies(u, t)), f"{a} equivalent to {b}")

        flags = dict(enumerate(core, nvars + 1))
        for n, key in flags.items():
            solver.add_clause([-n, *(-i for i in triples[key])])
        for n, key in flags.items():
            query = [*triples[key], *(m for m in flags if m != n)]
            require(solver.solve(assumptions=query), f"{key} redundant in core")


def graph(triples, parents):
    edges = Counter(p for t in triples.values() for p in combinations(sorted(t), 2))
    roots = [key for key in triples if not parents[key]]
    require(len(roots) == 1, "Expected a single root")
    depths = {roots[0]: 0}
    for key in triples:
        path = []
        while key not in depths:
            parent = parents[key]
            require(key not in path, "Cycle in parent links")
            require(len(set(triples[key]) & set(triples[parent])) == 2, f"Bad link {key}")
            path.append(key)
            key = parent
        for child in reversed(path):
            depths[child] = depths[parents[child]] + 1
    print(len(edges), "signed pairs,", sum(x > 1 for x in edges.values()), "repeated,",
          sum(x * (x - 1) // 2 for x in edges.values()), "edges")
    print("Tree rooted at", roots[0], "with maximum depth", max(depths.values()))


def check_subgraph(title, triples):
    """Check connectivity without using any supplied tree edges."""
    by_pair = defaultdict(list)
    for key, t in triples.items():
        for pair in combinations(sorted(t), 2):
            by_pair[pair].append(key)
    seen = set()
    pending = [next(iter(triples))]
    while pending:
        key = pending.pop()
        if key in seen:
            continue
        seen.add(key)
        for pair in combinations(sorted(triples[key]), 2):
            pending.extend(by_pair.pop(pair, ()))
    require(seen == set(triples), f"{title} disconnected")
    degree = Counter(abs(i) for t in triples.values() for i in t)
    print(title, len(seen), "connected triples,", len(degree), "properties,",
          sum(d >= 3 for d in degree.values()), "occur at least three times")


def check_signatures(content, rows):
    """Check the public interface against the property records without the proof renderer."""
    def literal(token):
        term = content.properties[token.removeprefix("~")].lean
        return f"(¬ ({term}))" if token.startswith("~") else f"({term})"

    prelude = """import TopologyByExample.ForbiddenTriples.Generated.Sharpness
open Set Filter Topology Cardinal
namespace TopologyByExample.ForbiddenTriples
universe u
set_option linter.style.longLine false
set_option linter.unusedVariables false
"""
    ch = "(Cardinal.continuum.{0} = Cardinal.aleph 1)"
    checks = []
    for row in rows:
        key = row["id"]
        conditional = row["exclusion"] == "~ch"
        terms = {k: literal(row[k]) for k in "abc"}

        def example(fields):
            body = " ∧ ".join(terms[k] for k in fields)
            return f"(∃ (X : Type) (_ : TopologicalSpace X), {body})"

        hypotheses = ([f"¬ {ch}"] if conditional else []) + list(terms.values())
        checks.append(f"example (X : Type u) [t : TopologicalSpace X] : "
                      f"{' → '.join(hypotheses)} → False := @{key} X t")
        faces = []
        for fields in ("ab", "ac", "bc"):
            witness = example(fields)
            faces.append(f"({ch} → {witness})" if row[fields].endswith("@ch") else witness)
        checks.append(f"example : {' ∧ '.join(faces)} := {key}_pairs")
        if conditional:
            checks.append(f"example : {ch} → {example('abc')} := {key}_example")
            checks.append(f"example : Forcing.SplitByConsistentHypotheses {example('abc')} "
                          f":= {key}Split")
    source = prelude + "\n".join(checks) + "\nend TopologyByExample.ForbiddenTriples\n"
    subprocess.run(["lake", "env", "lean", "--stdin"], check=True, input=source, text=True,
                   cwd=HERE.parents[1] / "lean")
    print(len(checks), "Lean types checked against property definitions")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--explain", metavar="ID", help="show one exclusion and its pair evidence")
    parser.add_argument("--lean", action="store_true",
                        help="check the exported theorem types after building the proof modules")
    add_baseline(parser)
    args = parser.parse_args()
    with baseline(args.baseline, catalogue=True) as (content, root):
        problems = json.loads((root / CATALOGUE).read_text())["problems"]
        profiles_in_catalogue, _, _ = generated_targets(content, problems, root / PROBLEMS)
        resolutions = {r.problem_id: r for r in load_solutions(root / SOLUTIONS) if not r.is_half}

    with closing(Refutations(content, ())) as ref:
        variables = ref.variables
    names = {n: p for p, n in variables.items()}
    props = {p: variables[p] for p in content.properties}
    base = list(theory(content))
    clauses = [c for _, c in base]
    axioms = {a for t in content.theorems.values() if t.kind == "implication" for a in t.axioms}
    stronger = [c for _, c in theory(content, axioms)]
    # Over-filter deliberately. Even if every mixed literature resolution were
    # negative, the remaining targets would still escape the resulting clauses.
    # These clauses play no role in proofs or witness reconstruction.
    screened = []
    for pid, profile in profiles_in_catalogue.items():
        # These two refutations were proved from this batch itself.
        if pid in {"TBE-OP-8860", "TBE-OP-9483"}:
            continue
        if pid in resolutions and resolutions[pid].resolution in ("disproved", "literature_resolution"):
            screened.append([-props[p] if value else props[p] for p, value in profile])
    bridges = defaultdict(list)
    for label, t in inputs("rules.txt", props):
        bridges[label].append([-v for v in t])
    profiles = {s: {props[p] if v else -props[p] for p, v in values.items()}
                for s, values in all_space_profiles(content).items()}
    extensions = dict(inputs("examples.txt", props))
    # Only this cardinal fact depends on an extra axiom in a witness.
    facts = {s: set(row) for s, row in profiles.items()}
    for s, literals in extensions.items():
        facts[s] = profiles.get(s.split("@")[0], set()).union(literals)

    with (HERE / "triples.csv").open() as f:
        rows = list(csv.DictReader(f))
    triples, parents, core = {}, {}, []
    witness = {}
    for row in rows:
        key = row["id"]
        require(key not in triples, f"Repeated ID {key}")
        require(row["role"] in ("core", "link"), key)
        require(row["exclusion"] in ("zfc", "~ch"), key)
        t = tuple((-1 if row[k].startswith("~") else 1) * props[row[k].removeprefix("~")]
                  for k in "abc")
        require(len(set(map(abs, t))) == 3, key)
        triples[key] = t
        parents[key] = row["parent"]
        if row["role"] == "core":
            core.append(key)
        labels = row["argument"].split()
        require(all(label in bridges for label in labels), key)
        require(bool({"M2", "M3"}.intersection(labels)) == (row["exclusion"] == "~ch"), key)
        rules = base + [(k, clause) for k in labels for clause in bridges[k]]
        with Solver(name="g4", bootstrap_with=[c for _, c in rules]) as solver:
            require(not solver.solve(assumptions=t), f"{key} lacks an argument")
        if key == args.explain:
            print(key, row["exclusion"], *labels)
            explain(rules, t, names)
        for ij, pair in zip(("ab", "ac", "bc"), combinations(t, 2)):
            ref = row[ij]
            require(witness.setdefault(frozenset(pair), ref) == ref, f"{key} witness changed")
            if key == args.explain:
                print(ij, ref, row[ij[0]], row[ij[1]])

    require(args.explain is None or args.explain in triples, "Unknown triple ID")
    require({abs(i) for k in core for i in triples[k]} == set(props.values()), "Core coverage")
    novelty(triples, core, clauses, stronger + screened, len(names))
    for source in set(witness.values()):
        if "@" in source:
            s, ax = source.split("@")
            require(ax == "ch" and props["cardinality-c"] in profiles[s], source)
            extensions[source] = (props["cardinality-aleph-one"],)
            facts[source] = profiles[s].union(extensions[source])
    # Check each witness separately, retaining all facts on that same carrier.
    zfc = [(k, c) for k, cs in bridges.items() if k not in ("M2", "M3") for c in cs]
    show = {frozenset(p) for p in combinations(triples.get(args.explain, ()), 2)}
    with Solver(name="g4", bootstrap_with=clauses + [c for _, c in zfc]) as solver:
        for s, row in facts.items():
            require(solver.solve(assumptions=list(row)), f"Conflicting inputs on {s}")
        for pair, ref in witness.items():
            if ref.startswith("+") or "@" in ref:
                space = ref.removeprefix("+")
                row = facts[space]
                for v in pair:
                    require(not solver.solve(assumptions=[*row, -v]), f"{ref} missing {names[abs(v)]}")
                    if pair in show and v not in profiles.get(space.split("@")[0], set()):
                        print("Witness", ref, "for", ("~" if v < 0 else "") + names[abs(v)])
                        extra = extensions.get(space, ())
                        sources = [("examples" if i in extra else "grid", [i]) for i in sorted(row)]
                        explain(base + zfc + sources, [-v], names)
            else:
                require(profiles[ref].issuperset(pair), f"Missing grid witness {ref}")
    print(len(triples), "triples,", len(core), "irredundant core,", len(props), "properties")
    print("Exclusions", dict(Counter(r["exclusion"] for r in rows)))
    print("Distinct pairs by evidence", dict(Counter(
        "extended" if w.startswith("+") else "conditional" if "@" in w else "grid"
        for w in witness.values())))
    print(len(profiles), "named ZFC profiles,", len(clauses), "base clauses,",
          len(stronger) - len(clauses), "conditional and", len(screened), "catalogue clauses in novelty filter")
    graph(triples, parents)
    unconditional = {r["id"]: triples[r["id"]] for r in rows if r["exclusion"] == "zfc"}
    pure = {key: t for key, t in unconditional.items()
            if all("@" not in witness[frozenset(p)] for p in combinations(t, 2))}
    check_subgraph("All", triples)
    check_subgraph("ZFC exclusions", unconditional)
    check_subgraph("ZFC on both sides", pure)
    print(len({s.removeprefix("+").split("@")[0] for s in witness.values()}),
          "distinct spaces used for pairs")
    if args.lean:
        check_signatures(content, rows)


if __name__ == "__main__":
    main()
