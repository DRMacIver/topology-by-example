"""Generate a chunked Lean certificate covering a study's canonical SAT projections.

The exported theorem assumes the encoded clauses. It does not yet connect them
with topology, certify witnesses, or assert that unresolved rows are realizable.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import yaml
from pysat.solvers import Solver

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from topology_by_example.content import load_content, induced_implications
from topology_by_example.frontier import Theory


def render(d):
    """Generate all tables and proof chunks from one certificate payload."""
    n = len(d["variables"])
    m = len(d["patterns"])
    k = len(d["clauses"])
    q = len(d["coordinates"])
    if not all((n, m, k, q)):
        raise ValueError("certificate tables must be nonempty")
    fin = lambda x: f"⟨{x}, by decide⟩"

    def balanced(values, index, offset=0):
        if len(values) == 1:
            return values[0]
        half = len(values) // 2
        mid = offset + half
        return f"(if {index} < {mid} then {balanced(values[:half], index, offset)} else {balanced(values[half:], index, mid)})"

    rows = [sum((b == "1") << i for i, b in enumerate(r)) for r in d["patterns"]]
    cls = [
        "[" + ", ".join(f"({fin(abs(l) - 1)}, {str(l > 0).lower()})" for l in cl) + "]"
        for cl in d["clauses"]
    ]
    s = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Slices.Sparse

/-!
Generated candidate coverage for an encoded Boolean theory. Clause satisfaction
is an assumption; this file does not assert topological realizability.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
    open TopologyByExample.Slices TopologyByExample.Slices.Sparse
    set_option maxRecDepth 20000
    set_option maxHeartbeats 0
    set_option Elab.async false
    set_option maxErrors 1
    namespace SparseStudyCertificate
    """
    s += (
        f"def rowValue (i : Fin {m}) : Nat := "
        + balanced(list(map(str, rows)), "i.val")
        + "\n"
    )
    s += f"def candidates (i : Fin {m}) (j : Fin {q}) : Bool := (rowValue i).testBit j.val\n"
    s += (
        f"def projection (i : Fin {q}) : Fin {n} := "
        + balanced(list(map(fin, d["coordinates"])), "i.val")
        + "\n"
    )
    s += (
        f"def clauses (i : Fin {k}) : List (Literal {n}) := "
        + balanced(cls, "i.val")
        + "\n"
    )
    s += """theorem combine {n p m k : Nat} (projection : Fin p → Fin n) (rows : Fin m → Row p)
        (clauses : Fin k → List (Literal n)) (cube : List (Literal n)) (i : Fin n)
        (no yes : Certificate n m k)
        (hn : Certificate.check projection rows clauses ((i,false)::cube) no = true)
        (hy : Certificate.check projection rows clauses ((i,true)::cube) yes = true) :
        Certificate.check projection rows clauses cube (.split i no yes) = true :=
      Bool.and_eq_true_iff.mpr ⟨hn,hy⟩
    """

    def tree(t):
        if t[0] == "accept":
            return f"(.accept {fin(t[1])})"
        if t[0] == "reject":
            return f"(.reject {fin(t[1])})"
        return f"(.split {fin(t[1])}\n{tree(t[2])}\n{tree(t[3])})"

    def size(t):
        return 1 if t[0] != "split" else 1 + size(t[2]) + size(t[3])

    commands = []
    serial = 0
    chunks = 0

    def emit(t, cube):
        nonlocal serial, chunks
        serial += 1
        j = serial
        commands.append(f"def cube{j} : List (Literal {n}) := {cube}\n")
        small = size(t) <= 64
        if not small:
            _, v, a, b = t
            x = emit(a, f"({fin(v)}, false) :: cube{j}")
            y = emit(b, f"({fin(v)}, true) :: cube{j}")
            body = f".split {fin(v)} cert{x} cert{y}"
            proof = f"exact combine projection candidates clauses cube{j} {fin(v)} cert{x} cert{y} checked{x} checked{y}"
        else:
            body = tree(t)
            proof = "decide +kernel"
            chunks += 1
        commands.append(f"def cert{j} : Certificate {n} {m} {k} := {body}\n")
        commands.append(
            f"theorem checked{j} : Certificate.check projection candidates clauses cube{j} cert{j} = true := by\n  {proof}\n"
        )

        return j

    root = emit(d["certificate"], "[]")
    s += "".join(commands)
    s += f"theorem coverage (r : Row {n}) (h : ∀ i, Satisfies (clauses i) r) :\n    ∃ j, (fun i ↦ r (projection i)) = candidates j :=\n  Certificate.covers projection candidates clauses cert{root} checked{root} r h\n"
    s += "end SparseStudyCertificate\n"
    return s


def build_certificate(variables, coordinates, clauses, origins, *, node_limit=300000):
    """Enumerate projections, then prove coverage by a finite splitting tree.

    DIMACS clauses are one-based; certificate coordinates are zero-based.
    The SAT solver only proposes candidate rows. Lean checks their coverage.
    """
    n = len(variables)
    if not coordinates or len(set(coordinates)) != len(coordinates):
        raise ValueError("coordinates must be nonempty and distinct")
    if any(not 0 <= v < n for v in coordinates):
        raise ValueError("coordinate out of range")
    if any(not 1 <= abs(l) <= n for cl in clauses for l in cl):
        raise ValueError("clause variable out of range")
    if len(origins) != len(clauses):
        raise ValueError("each clause needs an origin")
    coords = [v + 1 for v in coordinates]
    patterns = []
    with Solver(bootstrap_with=clauses) as solver:
        for v in coords:
            solver.add_clause([v, -v])
        while solver.solve():
            model = set(solver.get_model())
            patterns.append("".join("1" if v in model else "0" for v in coords))
            solver.add_clause([-v if v in model else v for v in coords])
    patterns.sort()
    lookup = {r: i for i, r in enumerate(patterns)}
    stats = dict(nodes=0, accepts=0, rejects=0, max_depth=0)

    def build(state, depth=0):
        stats["nodes"] += 1
        stats["max_depth"] = max(stats["max_depth"], depth)
        if stats["nodes"] > node_limit:
            raise ValueError("certificate node limit exceeded")
        if all(v in state for v in coords):
            row = "".join("1" if state[v] else "0" for v in coords)
            if row in lookup:
                stats["accepts"] += 1
                return ["accept", lookup[row]]
        unit = None
        scores = {}
        for j, clause in enumerate(clauses):
            if any(abs(l) in state and state[abs(l)] == (l > 0) for l in clause):
                continue
            remaining = [l for l in clause if abs(l) not in state]
            if not remaining:
                stats["rejects"] += 1
                return ["reject", j]
            if len(remaining) == 1 and unit is None:
                unit = abs(remaining[0])
            for l in remaining:
                scores[abs(l)] = scores.get(abs(l), 0) + 1
        choices = [v for v in coords if v not in state] or list(scores)
        if unit is None and not choices:
            raise ValueError("model absent from candidate enumeration")
        v = unit or max(choices, key=lambda v: scores.get(v, 0))
        return [
            "split",
            v - 1,
            build({**state, v: False}, depth + 1),
            build({**state, v: True}, depth + 1),
        ]

    tree = build({})
    return dict(
        variables=variables,
        coordinates=coordinates,
        clauses=clauses,
        origins=origins,
        patterns=patterns,
        certificate=tree,
        statistics=stats,
    )


def canonical_certificate(content, properties, *, node_limit=300000):
    theory = Theory(content)
    try:
        clauses, origins = [], []
        for th in list(content.theorems.values()) + induced_implications(content, ()):
            if th.kind != "implication" or th.status != "lean" or th.axioms:
                continue
            clauses.append(
                [theory._lit(p, v) for p, v in th.implication_clause()]
                + [-theory._v("?" + cid) for _, cid in th.conditions]
            )
            origins.append(th.id)
        for cond in content.conditions.values():
            for p, v in cond.implied_by:
                if p in content.properties:
                    clauses.append([-theory._lit(p, v), theory._v("?" + cond.id)])
                    origins.append("condition:" + cond.id + ":" + p)
        return build_certificate(
            list(theory.var),
            [theory.var[p] - 1 for p in properties],
            clauses,
            origins,
            node_limit=node_limit,
        )
    finally:
        theory.close()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", type=Path, required=True)
    parser.add_argument(
        "--output", type=Path, required=True, help="Generated Lean file"
    )
    parser.add_argument("--json-output", type=Path)
    parser.add_argument("--node-limit", type=int, default=300000)
    args = parser.parse_args()
    spec = yaml.safe_load(args.spec.read_text())
    data = canonical_certificate(
        load_content(), spec["properties"], node_limit=args.node_limit
    )
    lean = render(data)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(lean)
    if args.json_output:
        args.json_output.parent.mkdir(parents=True, exist_ok=True)
        args.json_output.write_text(json.dumps(data, indent=2) + "\n")
    print(json.dumps(data["statistics"]))


if __name__ == "__main__":
    main()
