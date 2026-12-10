"""Compare bounded finite-poset profiles with the finite T₀ candidate theory.

Run after finite_poset_search.py. The SAT theory combines the canonical
unconditional Lean-verified implications with explicitly listed finite-space
rules. Its satisfying assignments are candidate profiles. Computed witnesses
and the built-in finite-space rules are research evidence. An optional Lean
export supplies checked exclusions and their theorem dependencies.
"""
from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.content import load_content
from topology_by_example.frontier import Node, Search, Theory, WitnessRow


def add_finite_rules(theory: Theory) -> list[dict]:
    """Add universal implications on finite partial orders, never inferred from samples."""
    rules = []

    def clause(label: str, *signed: str) -> None:
        rules.append({"reason": label, "clause": list(signed)})
        literals = []
        for text in signed:
            name = text.removeprefix("~")
            literals.append(theory._lit(name, name == text))
        theory.solver.add_clause(literals)

    def implies(label: str, premises: tuple[str, ...], *conclusions: str) -> None:
        antecedent = tuple(p.removeprefix("~") if p.startswith("~") else "~" + p for p in premises)
        for conclusion in conclusions:
            clause(label, *antecedent, conclusion)

    clause("Finite ambient", "finite")
    clause("T₀ ambient", "t0")

    # Empty, singleton and larger spaces occupy disjoint cardinality sectors.
    clause("Empty means not nonempty", "~empty", "~?nonempty")
    clause("Empty means not nonempty", "empty", "?nonempty")
    clause("At most one point means empty or singleton", "~subsingleton", "empty", "size-one")
    implies("The empty space has at most one point", ("empty",), "subsingleton", "~size-one")
    implies("Singleton cardinality", ("size-one",), "subsingleton", "~empty")
    clause("Nontrivial means not subsingleton", "~subsingleton", "~?nontrivial")
    clause("Nontrivial means not subsingleton", "subsingleton", "?nontrivial")
    implies("Indiscrete T₀ spaces have at most one point", ("indiscrete",), "subsingleton")
    implies("Spaces with at most one point are indiscrete", ("subsingleton",), "indiscrete")

    # Antichains are exactly the discrete spaces. In a finite partial order
    # every order automorphism preserves the set of minimal elements.
    implies("Finite T₁ spaces are discrete", ("t1",), "discrete")
    implies("Finite R₀ T₀ spaces are discrete", ("r0",), "discrete")
    implies("Transitive automorphism action forces an antichain", ("homogeneous",), "discrete")
    implies("A non-discrete finite poset contains a path-connected pair", ("totally-path-disconnected",),
            "discrete")
    implies("A non-discrete finite poset contains a path-connected pair", ("totally-disconnected",),
            "discrete")
    implies("Every finite poset has its Alexandrov topology", ("finite",), "alexandrov")
    implies("Automorphisms of a discrete space form the symmetric group", ("uniquely-homogeneous",),
            "discrete", "abelian-homeomorphism-group")
    implies("A finite symmetric group is abelian exactly in sizes up to two",
            ("discrete", "abelian-homeomorphism-group"), "uniquely-homogeneous")
    implies("A finite discrete space has singleton components",
            ("discrete", "?nontrivial"), "~connected", "~hereditarily-connected", "~hyperconnected",
            "~ultraconnected", "~biconnected", "~rigid")
    implies("Discrete homology and homotopy are those of a union of points", ("discrete",),
            "aspherical", "abelian-fundamental-group", "finite-fundamental-group",
            "torsion-free-fundamental-group", "torsion-free-homology", "trivial-first-homology")
    implies("A nonempty discrete space admits an H-space structure and has positive Euler characteristic",
            ("discrete", "?nonempty"), "h-space", "~euler-characteristic-zero")
    implies("The empty space has Euler characteristic zero", ("empty",), "euler-characteristic-zero")
    implies("A point is contractible and its deletion leaves a discrete space", ("size-one",),
            "contractible", "has-dispersion-point")
    implies("A nonempty finite poset has both minimal and maximal elements",
            ("?nonempty",), "has-closed-point", "has-isolated-point")

    # The open sets are upsets. Each point belongs to the principal upsets of
    # one or more minimal elements. Normality means exactly one at every point.
    implies("Normal finite poset components have a least element", ("normal", "connected"),
            "ultraconnected")
    implies("A finite ultraconnected poset has a least element if nonempty", ("ultraconnected",),
            "normal")
    implies("Extremally disconnected finite poset components have a greatest element",
            ("extremally-disconnected", "connected"), "hyperconnected")
    implies("A finite hyperconnected poset has a greatest element if nonempty", ("hyperconnected",),
            "extremally-disconnected")
    implies("A least or greatest element contracts a poset", ("ultraconnected", "?nonempty"),
            "contractible")
    implies("A least or greatest element contracts a poset", ("hyperconnected", "?nonempty"),
            "contractible")
    implies("Distinct minimal principal upsets are disjoint in a normal finite poset", ("normal",),
            "dim-at-most-one")
    implies("A regular open basis in an extremally disconnected space is clopen",
            ("semiregular", "extremally-disconnected"), "discrete")
    for condition in ("normal", "extremally-disconnected"):
        implies("Each component is contractible by a least or greatest element", (condition,),
                "aspherical", "abelian-fundamental-group", "finite-fundamental-group",
                "torsion-free-fundamental-group", "torsion-free-homology", "trivial-first-homology")
        implies("A nonempty union of contractible components has an H-space unit and positive Euler characteristic",
                (condition, "?nonempty"), "h-space", "~euler-characteristic-zero")

    # An almost discrete poset has just one nonmaximal element. Deleting a
    # dispersion point of a connected finite poset leaves an antichain.
    implies("With one nonmaximal element, each component is a singleton or an upward star",
            ("almost-discrete",), "completely-normal", "normal")
    implies("The single nonmaximal element is a dispersion point when connected",
            ("almost-discrete", "connected"), "has-dispersion-point")
    implies("The sole nonmaximal element is fixed by every automorphism",
            ("almost-discrete",), "homeomorphism-fixed-point-property")
    implies("Rigidity leaves at most one leaf on the unique nontrivial component",
            ("almost-discrete", "rigid"), "extremally-disconnected")
    clause("A connected poset with a dispersion point is a singleton or an upward or downward star",
           "~has-dispersion-point", "hyperconnected", "ultraconnected")
    implies("A connected poset with a dispersion point has an extremal point comparable to all",
            ("has-dispersion-point",), "contractible", "biconnected")
    implies("In an upward star with at least two points the minimum is the sole nonmaximal element",
            ("has-dispersion-point", "ultraconnected", "?nontrivial"), "almost-discrete")
    downward_star = ("has-dispersion-point", "~ultraconnected")
    implies("For a downward star, both tests say there are at most two leaves",
            (*downward_star, "dim-at-most-one"), "abelian-homeomorphism-group")
    implies("For a downward star, both tests say there are at most two leaves",
            (*downward_star, "abelian-homeomorphism-group"), "dim-at-most-one")
    # In a connected comparability graph, two disjoint edges can be extended
    # to a partition into connected sets by growing each set from its edge.
    # A connected graph without disjoint edges is a singleton, a star, or
    # a triangle. In the latter case the poset is the three-point chain.
    clause("Nonempty biconnected finite posets are singletons, stars, or three-point chains",
           "~biconnected", "empty", "has-dispersion-point", "hereditarily-connected")
    implies("A star with multiple leaves has a nontrivial leaf permutation",
            ("has-dispersion-point", "rigid"), "hereditarily-connected")
    implies("A rigid biconnected finite poset is empty, a singleton or a chain of length two or three",
            ("biconnected", "rigid"), "hereditarily-connected")
    implies("A hereditarily connected finite poset is a chain", ("hereditarily-connected",),
            "hyperconnected", "ultraconnected", "completely-normal", "rigid")
    implies("A chain with at least two points has a dispersion point exactly in size two",
            ("hereditarily-connected", "has-dispersion-point", "?nontrivial"),
            "almost-discrete")
    implies("The only chain with exactly one nonmaximal element is the two-point chain",
            ("hereditarily-connected", "almost-discrete"), "has-dispersion-point")
    # Complete normality forces a rooted forest: two incomparable points
    # with a common upper bound would make a nonnormal three-point subspace.
    # For semiregularity a node cannot have precisely one child, since then
    # regular open sets could not separate it from that child (they have the
    # same maximal elements above them). A deepest nonleaf thus has two
    # maximal sibling leaves that can be exchanged by an automorphism.
    implies("A nontrivial semiregular rooted forest has a sibling transposition",
            ("completely-normal", "semiregular", "rigid"), "discrete")

    # Stong's finite H-space theorem and finite-poset Lefschetz. These are
    # literature inputs to the experimental SAT projection.
    implies("Stong: a connected finite H-space is contractible",
            ("connected", "h-space"), "contractible")
    implies("A contractible finite poset admits an H-space structure and is weakly contractible",
            ("contractible",), "h-space", "simply-connected", "acyclic", "aspherical")
    implies("Finite-poset Lefschetz: rational acyclicity gives the fixed-point property",
            ("rationally-acyclic",), "fixed-point-property")
    implies("Rational homology has the integral Betti ranks",
            ("rationally-acyclic", "torsion-free-homology"), "acyclic")
    implies("A simply connected acyclic CW complex is weakly contractible, via the order complex",
            ("acyclic", "simply-connected"), "aspherical")
    # McCord gives a finite simplicial model. Hatcher, Algebraic Topology,
    # Proposition 2.45, applies to each of its aspherical components.
    implies("An aspherical finite-dimensional complex has torsion-free fundamental group",
            ("aspherical",), "torsion-free-fundamental-group")
    implies("Finite torsion-free fundamental groups are trivial",
            ("finite-fundamental-group", "torsion-free-fundamental-group"),
            "abelian-fundamental-group", "trivial-first-homology")
    implies("An abelian fundamental group equals first homology on each component",
            ("abelian-fundamental-group", "trivial-first-homology"), "finite-fundamental-group")
    # An aspherical component with finitely generated free abelian fundamental
    # group has the homotopy type of a torus, including rank-zero tori.
    implies("Aspherical finite complexes with abelian fundamental groups have the homology of tori",
            ("aspherical", "abelian-fundamental-group"), "torsion-free-homology")
    implies("A positive-rank torus has Euler characteristic zero",
            ("aspherical", "abelian-fundamental-group", "connected", "~finite-fundamental-group"),
            "euler-characteristic-zero")
    implies("An aspherical finite complex with finite fundamental groups has weakly contractible components",
            ("aspherical", "finite-fundamental-group", "?nonempty"), "~euler-characteristic-zero")
    implies("An aspherical connected finite complex with finite fundamental group is acyclic",
            ("aspherical", "finite-fundamental-group", "connected", "?nonempty"), "acyclic")
    return rules


def read_profiles(document: dict) -> tuple[list[str], list[WitnessRow]]:
    props = document["properties"]
    if not props or len(set(props)) != len(props):
        raise ValueError("expected distinct nonempty property coordinates")
    seen = set()
    rows = []
    for i, witness in enumerate(document["witnesses"]):
        values = witness["values"]
        if values.keys() != set(props):
            raise ValueError(f"witness {i} must give one value per listed property")
        pos = neg = 0
        for j, prop in enumerate(props):
            value = values[prop]
            if value is True:
                pos |= 1 << j
            elif value is False:
                neg |= 1 << j
            elif value is not None:
                raise ValueError(f"witness {i}, {prop}: expected Boolean or null")
        if (pos, neg) not in seen:
            rows.append(WitnessRow(pos, neg, Node(f"poset-{i}", None, 0, witness["n"], 0)))
            seen.add((pos, neg))
    if not rows:
        raise ValueError("expected at least one computed profile")
    return props, rows


def compatible_index(known: Search) -> Search:
    """An undecided witness coordinate is compatible with either value."""
    possible = []
    for j in range(0, len(known.with_lit), 2):
        pos, neg = known.with_lit[j:j + 2]
        possible.extend((known.all_rows ^ neg, known.all_rows ^ pos))
    return Search(known.props, known.rows, possible)


def has_compatible_witness(index: Search, literals) -> bool:
    rows = index.all_rows
    for literal in literals:
        rows &= index.with_lit[literal]
        if not rows:
            return False
    return bool(rows)


def minimal_frontier(known: Search, compatible: Search, theory: Theory, width: int) -> list[dict]:
    minimal, _ = known.minimal_unwitnessed(width)
    frontier = []
    for indices in minimal:
        literals = [(known.props[i // 2], i % 2 == 0) for i in indices]
        if theory.consistent(literals):
            frontier.append({
                "literals": [p if v else "~" + p for p, v in literals],
                "status": ("compatible-with-unknown" if has_compatible_witness(compatible, indices)
                           else "no-compatible-bounded-poset"),
            })
    return frontier


def candidate_rows(known: Search, compatible: Search, theory: Theory,
                   limit: int) -> tuple[dict[str, list[str]], bool]:
    """Enumerate distinct projections. A finite cap marks the result incomplete."""
    result = {"witnessed": [], "compatible-with-unknown": [], "no-compatible-bounded-poset": []}
    variables = [theory._v(p) for p in known.props]
    for v in variables:
        theory.solver.add_clause([v, -v])
    full_mask = (1 << len(variables)) - 1
    full_profiles = {f"{row.pos:0{len(variables)}b}"[::-1]
                     for row in known.rows if (row.pos | row.neg) == full_mask}
    for _ in range(limit):
        if not theory.solver.solve():
            return result, True
        model = set(theory.solver.get_model())
        projection = [v in model for v in variables]
        signature = "".join("1" if value else "0" for value in projection)
        if signature in full_profiles:
            status = "witnessed"
        elif has_compatible_witness(compatible, (2 * j + (not v) for j, v in enumerate(projection))):
            status = "compatible-with-unknown"
        else:
            status = "no-compatible-bounded-poset"
        result[status].append(signature)
        theory.solver.add_clause([-v if value else v for v, value in zip(variables, projection)])
    return result, not theory.solver.solve()


def read_lean_rules(document: dict, assumed: set[str], properties: list[str]) -> list[dict]:
    """Read the Lean export and only enable groups with all inputs selected."""
    if document["format"] != "finite-t0-lean-clauses-v1":
        raise ValueError("unrecognized Lean exclusion export")
    known_inputs = {name for group in document["groups"] for name in group["inputs"]}
    if unknown := assumed - known_inputs:
        raise ValueError(f"unrecognized Lean inputs: {', '.join(sorted(unknown))}")
    rules = []
    for group in document["groups"]:
        required = set(group["inputs"])
        if required <= assumed:
            for rule in group["rules"]:
                if not rule["clause"] or any(l.removeprefix("~") not in properties for l in rule["clause"]):
                    raise ValueError(f"invalid Lean exclusion clause in {rule['reason']}")
                rules.append({**rule, "inputs": sorted(required)})
    return rules


def analyse(document: dict, width: int, max_candidates: int, *, lean_rules: tuple[dict, ...] = ()) -> dict:
    props, rows = read_profiles(document)
    known = Search.build(props, rows)
    compatible = compatible_index(known)
    theory = Theory(load_content())
    try:
        finite_rules = add_finite_rules(theory)
        for rule in lean_rules:
            theory.solver.add_clause([
                theory._lit(l.removeprefix("~"), not l.startswith("~")) for l in rule["clause"]
            ])
        for row in rows:
            if not theory.consistent(row.literals(props)):
                core = set(theory.solver.get_core() or ())
                contradictions = ", ".join(
                    p if v else "~" + p for p, v in row.literals(props)
                    if theory._lit(p, v) in core)
                raise ValueError(f"{row.node.text} disagrees with the candidate theory: {contradictions}")
        frontier = minimal_frontier(known, compatible, theory, width)
        profiles, complete = candidate_rows(known, compatible, theory, max_candidates)
    finally:
        theory.close()
    return {
        "properties": props,
        "search_metadata": {k: v for k, v in document.items() if k not in ("properties", "witnesses")},
        "canonical_implications": len(theory.theorems),
        "finite_rules": finite_rules,
        "lean_rules": list(lean_rules),
        "computed_signatures": len(rows),
        "candidate_enumeration_complete": complete,
        "candidate_profiles": {k: sorted(v) for k, v in profiles.items()},
        "minimal_frontier_max_width": width,
        "minimal_frontier": frontier,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("search_result", type=Path, help="JSON output from finite_poset_search.py")
    parser.add_argument("--lean-rules", type=Path, help="read checked clauses exported by Lean")
    parser.add_argument("--assume-lean-input", action="append", default=[],
                        metavar="NAME", help="enable an explicitly deferred theorem in the Lean export")
    parser.add_argument("--frontier-width", type=int, default=3)
    parser.add_argument("--max-candidates", type=int, default=250_000)
    parser.add_argument("--output", "-o", type=Path, required=True, help="write the detailed JSON report")
    args = parser.parse_args()
    if args.frontier_width < 1 or args.max_candidates < 1:
        parser.error("frontier width and candidate cap must be positive")
    try:
        document = json.loads(args.search_result.read_text())
        if args.assume_lean_input and not args.lean_rules:
            parser.error("--assume-lean-input requires --lean-rules")
        lean_rules = ()
        if args.lean_rules:
            lean_rules = tuple(read_lean_rules(
                json.loads(args.lean_rules.read_text()), set(args.assume_lean_input), document["properties"]
            ))
        report = analyse(document, args.frontier_width, args.max_candidates, lean_rules=lean_rules)
    except (KeyError, TypeError, ValueError) as error:
        parser.error(str(error))
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    if report["lean_rules"]:
        conditional = sum(bool(rule["inputs"]) for rule in report["lean_rules"])
        print(f"Lean clauses: {len(report['lean_rules']) - conditional} unconditional, {conditional} conditional")
    print(f"Computed poset signatures: {report['computed_signatures']:,}")
    qualifier = "" if report["candidate_enumeration_complete"] else " (truncated)"
    print(f"Projected candidates{qualifier}:")
    for status, rows in report["candidate_profiles"].items():
        print(f"  {status}: {len(rows):,}")
    print(f"Minimal unresolved combinations up to width {args.frontier_width}:")
    counts = Counter((len(row["literals"]), row["status"]) for row in report["minimal_frontier"])
    for (width, status), n in sorted(counts.items()):
        print(f"  width {width}, {status}: {n:,}")
    print("Candidate exclusions use separately listed finite rules in addition to canonical implications.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
