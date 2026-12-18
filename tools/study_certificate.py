"""Generate a chunked Lean certificate covering a study's canonical SAT projections.

By default the exported theorem assumes the encoded clauses. --topology proves
those clauses from canonical topology declarations. Neither mode certifies
witnesses or asserts that unresolved rows are realizable.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import yaml
from pysat.solvers import Solver

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from study_import_plan import ImportSpec, SourceParts, require_modules
from study_generated_lean import GENERATED_STYLE, scoped_heartbeats
from topology_by_example.content import (
    load_content,
    induced_implications,
    induced_clauses,
)
from topology_by_example.content_lean import (
    _ValueProver,
    _implication,
    _induced,
    _induced_using_cache,
    _expr,
    generated_linter_options,
    hand_written_modules,
    needed_hand_written_modules,
)
from topology_by_example.frontier import Theory

_GENERATED_LINTERS = generated_linter_options(
    "Per-command style linters for hand-written source are a large share of this module's cost.")


_PREAMBLE = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
"""
_FRAMEWORK = "TopologyByExample.Slices.Sparse"
_TOPOLOGY_IMPORTS = ("TopologyByExample.Prelude", "TopologyByExample.Crosswalk.AssertDecl")
# Larger kernel-checked subtrees avoid thousands of tiny declarations and split
# proofs. Keep this finite so each reduction remains independently manageable.
COVERAGE_CHUNK_SIZE = 1024


def _balanced(values, index, offset=0):
    if len(values) == 1:
        return values[0]
    half = len(values) // 2
    mid = offset + half
    return f"(if {index} < {mid} then {_balanced(values[:half], index, offset)} else {_balanced(values[half:], index, mid)})"


def _clause_table(clauses, n, *, expose, ambient_count=0):
    """Keep the shared prefix definitionally identical in both independent Lean modules."""
    k = len(clauses)
    fin = lambda x: f"⟨{x}, of_decide_eq_true rfl⟩"
    cls = [
        "[" + ", ".join(f"({fin(abs(l) - 1)}, {str(l > 0).lower()})" for l in cl) + "]"
        for cl in clauses
    ]

    base = k - ambient_count
    prefix = ""
    if expose and 0 < base < k:
        prefix = (
            "/-- The study-independent clauses, in canonical order. -/\n@[expose]\n"
            f"noncomputable def commonClauses ({'i' if base > 1 else '_i'} : Fin {base}) : List (Literal {n}) := "
            + _balanced(cls[:base], "i.val") + "\n"
        )
        body = (f"if h : i.val < {base} then commonClauses ⟨i.val, h⟩ else "
                + _balanced(cls[base:], "i.val", base))
    else:
        body = _balanced(cls, "i.val")
    return (
        prefix + "/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/\n"
        + ("@[expose]\n" if expose else "")
        + f"noncomputable def clauses ({'i' if k > 1 else '_i'} : Fin {k}) : List (Literal {n}) := {body}\n"
    )


def _render_body(d, *, topology_body=None, expose_interface=False, expose_clauses=False):
    """Generate the non-import source directly, without parsing generated Lean."""
    n = len(d["variables"])
    m = len(d["patterns"])
    k = len(d["clauses"])
    q = len(d["coordinates"])
    if not all((n, m, k, q)):
        raise ValueError("certificate tables must be nonempty")
    fin = lambda x: f"⟨{x}, of_decide_eq_true rfl⟩"

    rows = [sum((b == "1") << i for i, b in enumerate(r)) for r in d["patterns"]]
    description = (
        "Generated candidate coverage for an encoded Boolean theory. Clause satisfaction\n"
        "is an assumption; this file does not assert topological realizability."
        if topology_body is None else
        "Generated candidate coverage for every topological space, using canonical\n"
        "implication proofs. Candidate realizability is not asserted."
    )
    s = "\n/-!\n" + description + """

The generator was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/
""" + GENERATED_STYLE + _GENERATED_LINTERS + """open TopologyByExample.Slices TopologyByExample.Slices.Sparse
set_option maxRecDepth 20000
set_option maxErrors 1
namespace SparseStudyCertificate
"""
    if expose_interface:
        s += "@[expose] section\n"
    row_strs = list(map(str, rows))
    row_chunk_size = 128
    if m <= 256:
        s += (
            "/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/\n"
            f"def rowValue ({'i' if m > 1 else '_i'} : Fin {m}) : Nat := "
            + _balanced(row_strs, "i.val")
            + "\n"
        )
    else:
        rchunks = [(lo, min(lo + row_chunk_size, m)) for lo in range(0, m, row_chunk_size)]
        for ridx, (rlo, rhi) in enumerate(rchunks):
            r_idx_name = "_i" if rhi - rlo == 1 else "i"
            s += (
                f"/-- Chunk {ridx} of `rowValue` covering candidate indices `{rlo}` to `{rhi - 1}`. -/\n"
                f"def rowValueChunk{ridx} ({r_idx_name} : Fin {m}) : Nat := "
                + _balanced(row_strs[rlo:rhi], "i.val", rlo)
                + "\n"
            )

        def _dispatch_row(lo, hi):
            if hi - lo == 1:
                return f"rowValueChunk{lo} i"
            mid = lo + (hi - lo) // 2
            split = rchunks[mid][0]
            return f"(if i.val < {split} then {_dispatch_row(lo, mid)} else {_dispatch_row(mid, hi)})"

        s += (
            "/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/\n"
            f"def rowValue (i : Fin {m}) : Nat := {_dispatch_row(0, len(rchunks))}\n"
        )
    s += "/-- The finite table of candidate assignments to the projected study coordinates. -/\n"
    s += f"def candidates (i : Fin {m}) (j : Fin {q}) : Bool := (rowValue i).testBit j.val\n"
    s += (
        "/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/\n"
        f"def projection ({'i' if q > 1 else '_i'} : Fin {q}) : Fin {n} := "
        + _balanced(list(map(fin, d["coordinates"])), "i.val")
        + "\n"
    )
    if expose_interface:
        s += "end\n"
    s += _clause_table(d["clauses"], n, expose=expose_clauses, ambient_count=len(d.get("ambient", ())))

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

    def emit(t, pos, neg):
        # The partial assignment is two bit masks: coordinates fixed true, and fixed false.
        nonlocal serial, chunks
        serial += 1
        j = serial
        small = size(t) <= COVERAGE_CHUNK_SIZE
        if not small:
            _, v, a, b = t
            x = emit(a, pos, neg | (1 << v))
            y = emit(b, pos | (1 << v), neg)
            body = f".split {fin(v)} cert{x} cert{y}"
            proof = (f"exact Certificate.checkMask_split projection candidates clauses {pos} {neg} "
                     f"{pos | (1 << v)} {neg | (1 << v)} {fin(v)} cert{x} cert{y} (by decide +kernel) "
                     f"checked{x} checked{y}")
        else:
            body = tree(t)
            proof = "decide +kernel"
            chunks += 1
        commands.append(f"/-- The coverage subtree at node {j}; `checked{j}` gives its partial assignment as masks of\n"
                        "the coordinates fixed true and of those fixed false. -/\n"
                        f"noncomputable def cert{j} : Certificate {n} {m} {k} := {body}\n")
        commands.append(
            f"private theorem checked{j} : Certificate.checkMask projection candidates clauses {pos} {neg} cert{j} = true := by\n  {proof}\n"
        )

        return j

    root = emit(d["certificate"], 0, 0)
    s += "".join(commands)
    s += f"theorem coverage (r : Row {n}) (h : ∀ i, Satisfies (clauses i) r) :\n    ∃ j, (fun i ↦ r (projection i)) = candidates j :=\n  Certificate.coversMask projection candidates clauses cert{root} checked{root} r h\n"
    if topology_body is not None:
        s += topology_body + "assert_standard_axioms topology_coverage\n"
    s += "end SparseStudyCertificate\n"
    return scoped_heartbeats(s, skip_private_terms=True, skip_cert_defs=True)


def render(d, *, imports=None):
    """Generate the standalone conditional certificate, with optional explicit imports."""
    parts = SourceParts(_PREAMBLE, (ImportSpec("import", _FRAMEWORK),), _render_body(d))
    selected = parts.imports if imports is None else require_modules(imports, (_FRAMEWORK,))
    return parts.render(selected)


def build_certificate(variables, coordinates, clauses, origins, *, node_limit=300000, candidate_limit=100000):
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
            if len(patterns) > candidate_limit:
                raise ValueError("candidate limit exceeded; projection is not sparse enough")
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
                # Prefer variables in short residual clauses. This reduces the
                # checked tree without changing SAT enumeration or leaf checks.
                scores[abs(l)] = scores.get(abs(l), 0) + (256 >> min(len(remaining), 8))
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


STUDY_THEORY_SHARD_THRESHOLD = 256
STUDY_THEORY_SHARD_COUNT = 8


def canonical_theory(content, properties=(), *, ambient=()):
    """Extract the ordered theory without computing a study's SAT projection.

    Induced clauses from characterisations that are already entailed by the
    non-characterisation implications and earlier induced clauses are pruned
    via SAT so the Boolean closure is identical while avoiding thousands of
    redundant rules in the shared study theory.
    """
    theory = Theory(content)
    try:
        clauses, origins = [], []
        for th in content.theorems.values():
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
        with Solver(bootstrap_with=clauses) as solver:
            for th in induced_implications(content, ()):
                if th.kind != "implication" or th.status != "lean" or th.axioms:
                    continue
                cl = (
                    [theory._lit(p, v) for p, v in th.implication_clause()]
                    + [-theory._v("?" + cid) for _, cid in th.conditions]
                )
                if solver.solve(assumptions=[-l for l in cl]):
                    clauses.append(cl)
                    origins.append(th.id)
                    solver.add_clause(cl)
        ambient_list = list(ambient)
        for p in properties:
            theory._v(p)
        for p in ambient_list:
            clauses.append([theory._lit(p, True)])
            origins.append("ambient:" + p)
        cert = dict(variables=list(theory.var),
                    coordinates=[theory.var[p] - 1 for p in properties],
                    clauses=clauses, origins=origins)
        if ambient_list:
            cert["ambient"] = ambient_list
        return cert
    finally:
        theory.close()


def canonical_certificate(content, properties, *, ambient=(), node_limit=300000, candidate_limit=100000):
    data = canonical_theory(content, properties, ambient=ambient)
    cert = build_certificate(data["variables"], data["coordinates"], data["clauses"], data["origins"],
                             node_limit=node_limit, candidate_limit=candidate_limit)
    if ambient:
        cert["ambient"] = list(ambient)
    return cert


def _satisfies_term(clause, proof):
    """A direct proof term of clause satisfaction from the proof of its disjunction."""
    if not clause:
        # Unreachable for canonical theories (no implication proves `False`); kept for totality.
        return f"({proof}).elim"

    def lit(kind, l):
        return f"Satisfies.{kind}_{'true' if l > 0 else 'false'} (P := proposition X)"

    rest = lit("singleton", clause[-1])
    for l in reversed(clause[1:-1]):
        rest = f"fun h ↦ {lit('cons', l)} (Or.imp_right ({rest}) h)"
    if len(clause) == 1:
        return f"{rest} ({proof})"
    return f"{lit('cons', clause[0])} (Or.imp_right ({rest}) ({proof}))"


def _clause_theorems(c, d):
    """Map each non-condition, non-ambient clause index ``j`` in ``d`` to its ``Theorem``."""
    base_map = {
        th.id: th for th in c.theorems.values()
        if th.kind == "implication" and th.status == "lean" and not th.axioms
    }
    ind_by_key = {(ic.characterisation, ic.property, ic.value): ic for ic in induced_clauses(c)}
    var_names = d["variables"]
    out = {}
    for j, origin in enumerate(d["origins"]):
        if origin.startswith(("condition:", "ambient:")):
            continue
        if origin in base_map:
            out[j] = base_map[origin]
        else:
            ct = c.theorems[origin]
            hyp_set = {p for p, _ in ct.hypotheses}
            concl_lits = [
                (var_names[abs(l) - 1], l > 0)
                for l in d["clauses"][j]
                if not var_names[abs(l) - 1].startswith("?") and var_names[abs(l) - 1] not in hyp_set
            ]
            assert len(concl_lits) == 1, (origin, concl_lits)
            p, val = concl_lits[0]
            out[j] = ind_by_key[(origin, p, val)].theorem
    return out


def render_topology(c, d, *, expose_interface=False, shared_theory=None, shared_prefix=False):
    """Connect canonical implication proofs to the encoded Boolean clauses."""
    ts = _clause_theorems(c, d)
    ics = {(x.characterisation, x.property, x.value): x for x in induced_clauses(c)}

    def prop(v):
        return c.conditions[v[1:]].lean if v.startswith("?") else _expr(c, v, "X")

    s = "universe u\nopen Set Filter Topology Cardinal\n"
    s += "".join(f"-- Coordinate {i}: {v}\n" for i, v in enumerate(d["variables"]))
    if expose_interface:
        s += "@[expose] section\n"
    s += (
        "/-- The topological proposition represented by each coordinate of the full Boolean theory. -/\n"
        f"def proposition (X : Type u) [TopologicalSpace X] ({'i' if shared_theory or len(d['variables']) > 1 else '_i'} : Fin {len(d['variables'])}) : Prop := "
        + (f"{shared_theory}.proposition X i" if shared_theory else
           _balanced([f"({prop(v)})" for v in d["variables"]], "i.val"))
        + "\n"
    )
    s += "/-- The truth values of the full Boolean theory on a topological space. -/\n"
    row_body = (f"{shared_theory}.topologyRow X" if shared_theory else
                "fun i ↦ @decide (proposition X i) (Classical.propDecidable _)")
    s += f"noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row {len(d['variables'])} := {row_body}\n"
    if expose_interface:
        s += "end\n"
    ambient = list(d.get("ambient", ()))
    amb_binders = "".join(f" (h_amb_{k} : {_expr(c, ap, 'X')})" for k, ap in enumerate(ambient))
    amb_args = "".join(f" h_amb_{k}" for k in range(len(ambient)))
    amb_index = {ap: k for k, ap in enumerate(ambient)}
    fin = lambda i: f"⟨{i}, of_decide_eq_true rfl⟩"
    ind_prover = _ValueProver(c, top_level=True)
    rule_chunks: list[str] = []
    for j, origin in enumerate(d["origins"]):
        if shared_theory and not origin.startswith("ambient:"):
            continue
        if origin.startswith("ambient:"):
            ap = origin.split(":", 1)[1]
            k = amb_index[ap]
            cl = (
                "["
                + ", ".join(
                    f"({fin(abs(l) - 1)}, {str(l > 0).lower()})" for l in d["clauses"][j]
                )
                + "]"
            )
            rule_chunks.append(f"private theorem satisfies{j} (X : Type u) [TopologicalSpace X] (h_amb : {_expr(c, ap, 'X')}) : Satisfies {cl} (topologyRow X) :=\n  {_satisfies_term(d['clauses'][j], 'h_amb')}\n")
            continue
        if origin.startswith("condition:"):
            _, cid, p = origin.split(":")
            cond = c.conditions[cid]
            v = d["clauses"][j][0] < 0
            if (p, v) not in cond.implied_by:
                raise ValueError(
                    f"condition origin does not match its literal: {origin}"
                )
            hyp = _expr(c, p, "X")
            hyp = f"({hyp})" if v else f"¬({hyp})"
            lines = [
                f"theorem rule{j} (X : Type u) [TopologicalSpace X] : ({hyp}) → ({cond.lean}) :=",
                f"  {cond.implied_by_proof}",
            ]
        else:
            t = ts[j]
            assert t.id == origin
            lines = (
                _implication(c, t)
                if t.induced_by is None
                else _induced_using_cache(c, ics[(t.induced_by, *t.conclusion)], ind_prover)
            )
            lines[0] = lines[0].replace("example ", f"theorem rule{j} ", 1)
        if shared_prefix:
            lines[0] = "private " + lines[0]
        rule_chunks.append("-- Retain the uniform rule signature, including topology instances for cardinality rules.\n"
              "@[nolint unusedArguments]\n" + "\n".join(lines) + "\n")
        raw_props = [prop(d["variables"][abs(l) - 1]) for l in d["clauses"][j]]
        terms = [
            f"({p})" if l > 0 else f"¬({p})"
            for l, p in zip(d["clauses"][j], raw_props)
        ]
        if origin.startswith("condition:"):
            args = [0]
            ci = 1
        else:
            args = list(range(len(t.hypotheses))) + list(
                range(len(t.hypotheses) + (t.conclusion is not None), len(terms))
            )
            ci = len(t.hypotheses) if t.conclusion is not None else None
        proof = f"@rule{j} X t"
        for ix in args:
            proof += f" h{ix}"

        if ci is None:
            contradiction = proof
        elif d["clauses"][j][ci] > 0:
            contradiction = f"h{ci} ({proof})"
        else:
            contradiction = f"({proof}) h{ci}"

        def _clause_term(ix):
            l = d["clauses"][j][ix]
            p = raw_props[ix]
            if ix == len(terms) - 1:
                if ci == ix:
                    return proof
                if l > 0:
                    return f"(Classical.em ({p})).elim id (fun h{ix} ↦ False.elim ({contradiction}))"
                return f"(Classical.em ({p})).elim (fun h{ix} ↦ False.elim ({contradiction})) id"
            rest = _clause_term(ix + 1)
            if l > 0:
                return f"(Classical.em ({p})).elim Or.inl (fun h{ix} ↦ Or.inr ({rest}))"
            return f"(Classical.em ({p})).elim (fun h{ix} ↦ Or.inr ({rest})) Or.inl"

        if not terms:
            clause_body = proof
        else:
            clause_body = _clause_term(0)
        rule_chunks.append(f"private theorem clause{j} (X : Type u) [t : TopologicalSpace X] : {' ∨ '.join(terms) or 'False'} :=\n  {clause_body}\n")
        cl = (
            "["
            + ", ".join(
                f"({fin(abs(l) - 1)}, {str(l > 0).lower()})" for l in d["clauses"][j]
            )
            + "]"
        )
        rule_chunks.append(f"private theorem satisfies{j} (X : Type u) [TopologicalSpace X] : Satisfies {cl} (topologyRow X) :=\n  {_satisfies_term(d['clauses'][j], f'clause{j} X')}\n")
    if ind_prover.lines:
        s += "\n".join(ind_prover.lines) + "\n"
    s += "".join(rule_chunks)

    if shared_prefix:
        if not d["clauses"]:
            return s
        s += _clause_table(d["clauses"], len(d["variables"]), expose=True)

    def _satisfies_tree(lo, hi, lower, upper, depth):
        if hi - lo == 1:
            pinned = (
                f"Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ {upper or 'i.isLt'}) "
                f"{lower or '(Nat.zero_le _)'})"
            )
            if d["origins"][lo].startswith("ambient:"):
                ap = d["origins"][lo].split(":", 1)[1]
                call_args = f"X h_amb_{amb_index[ap]}"
            else:
                call_args = "X"
            return (
                f"Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) "
                f"({pinned} : i = ⟨{lo}, of_decide_eq_true rfl⟩).symm (satisfies{lo} {call_args})"
            )
        mid = lo + (hi - lo) // 2
        h = f"h{depth}"
        return (
            f"if {h} : i.val < {mid} then {_satisfies_tree(lo, mid, lower, h, depth + 1)} "
            f"else {_satisfies_tree(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}"
        )

    num_clauses = len(d["clauses"])
    chunk_size = 128
    base = num_clauses - len(ambient)
    if shared_theory and base:
        s += f"theorem topology_satisfies (X : Type u) [TopologicalSpace X]{amb_binders} : ∀ i, Satisfies (clauses i) (topologyRow X) := "
        if ambient:
            s += (
                f"fun i ↦\n  if h : i.val < {base} then by\n"
                "    rw [clauses, dite_eq_left h]\n"
                f"    exact {shared_theory}.topology_satisfies X ⟨i.val, h⟩\n  else "
                + _satisfies_tree(base, num_clauses, "(Nat.not_lt.mp h)", None, 0) + "\n"
            )
        else:
            s += f"{shared_theory}.topology_satisfies X\n"
    elif num_clauses <= chunk_size:
        s += (
            f"theorem topology_satisfies (X : Type u) [TopologicalSpace X]{amb_binders} : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦\n  "
            + _satisfies_tree(0, num_clauses, None, None, 0)
            + "\n"
        )
    else:
        chunks = [(lo, min(lo + chunk_size, num_clauses)) for lo in range(0, num_clauses, chunk_size)]
        chunk_amb_args_list = []
        for idx, (clo, chi) in enumerate(chunks):
            used_amb = sorted({
                amb_index[o.split(":", 1)[1]]
                for o in d["origins"][clo:chi]
                if o.startswith("ambient:")
            })
            c_binders = "".join(f" (h_amb_{k} : {_expr(c, ambient[k], 'X')})" for k in used_amb)
            c_args = "".join(f" h_amb_{k}" for k in used_amb)
            chunk_amb_args_list.append(c_args)
            s += (
                f"private theorem topology_satisfies_chunk{idx} (X : Type u) [TopologicalSpace X]{c_binders} "
                f"(i : Fin {num_clauses}) (hlo : {clo} ≤ i.val) (hhi : i.val < {chi}) : "
                f"Satisfies (clauses i) (topologyRow X) :=\n  "
                + _satisfies_tree(clo, chi, "hlo", "hhi", 0)
                + "\n"
            )

        def _dispatch_satisfies(lo, hi, lower, upper, depth):
            if hi - lo == 1:
                return (
                    f"topology_satisfies_chunk{lo} X{chunk_amb_args_list[lo]} i "
                    f"{lower or '(Nat.zero_le _)'} {upper or 'i.isLt'}"
                )
            mid = lo + (hi - lo) // 2
            split = chunks[mid][0]
            h = f"h{depth}"
            return (
                f"if {h} : i.val < {split} then {_dispatch_satisfies(lo, mid, lower, h, depth + 1)} "
                f"else {_dispatch_satisfies(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}"
            )

        s += (
            f"theorem topology_satisfies (X : Type u) [TopologicalSpace X]{amb_binders} : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦\n  "
            + _dispatch_satisfies(0, len(chunks), None, None, 0)
            + "\n"
        )
    if shared_prefix:
        return s
    s += f"theorem topology_coverage (X : Type u) [TopologicalSpace X]{amb_binders} : ∃ j, (fun i ↦ topologyRow X (projection i)) = candidates j :=\n  coverage (topologyRow X) (topology_satisfies X{amb_args})\n"
    return s


def render_complete_parts(content, data, *, topology=False, minimal_imports=False,
                          module_visibility=False, expose_interface=False, shared_theory=None,
                          expose_clauses=False):
    """Return structured source before imports are joined to generated declarations."""
    topology_options = {}
    if expose_interface:
        topology_options["expose_interface"] = True
    if shared_theory:
        topology_options["shared_theory"] = shared_theory
    topo_body = (
        render_topology(content, data, **topology_options)
        if topology else None
    )
    body = _render_body(data, topology_body=topo_body, expose_interface=expose_interface,
                        expose_clauses=expose_clauses)
    if topology:
        hw = needed_hand_written_modules(body) if minimal_imports else hand_written_modules()
        modules = [*_TOPOLOGY_IMPORTS, *hw, _FRAMEWORK, *([shared_theory] if shared_theory else [])]
        if module_visibility:
            public_lines = [
                line for line in topo_body.splitlines()
                if line.startswith(("def proposition ", "theorem rule", "theorem topology_"))
            ]
            public_mods = {
                *_TOPOLOGY_IMPORTS,
                *needed_hand_written_modules("\n".join(public_lines), include_core_instances=False),
                _FRAMEWORK,
                *([shared_theory] if shared_theory else []),
            }
            return SourceParts(
                _PREAMBLE,
                tuple(
                    ImportSpec("public import" if module in public_mods else "import", module)
                    for module in modules
                ),
                body,
            )
    else:
        modules = [_FRAMEWORK]
    return SourceParts(
        _PREAMBLE,
        tuple(ImportSpec("import", module) for module in modules),
        body,
    )


def render_topology_link_parts(content, data, *, shared_theory):
    """Link an independently checked Boolean cover to the shared topology theory.

    The expensive finite reduction imports no topology proof providers. Only
    this small link waits for them, so Lake can check certificates earlier.
    """
    body = render_topology(content, data, expose_interface=True, shared_theory=shared_theory)
    modules = [*_TOPOLOGY_IMPORTS, _FRAMEWORK, "CandidateTable", shared_theory,
               *needed_hand_written_modules(body, include_core_instances=False)]
    text = (
        "\n/-!\nGenerated link between the Boolean coverage certificate and topology.\n\n"
        "The generator was written by Codex (OpenAI's AI model) working under the direction of\n"
        "David R. MacIver, who reviews it and is responsible for it.\n-/\n"
        + GENERATED_STYLE + _GENERATED_LINTERS
        + "open TopologyByExample.Slices TopologyByExample.Slices.Sparse\n"
        + "set_option maxRecDepth 20000\nnamespace SparseStudyCertificate\n"
        + body + "assert_standard_axioms topology_coverage\nend SparseStudyCertificate\n"
    )
    return SourceParts(_PREAMBLE, tuple(ImportSpec("public import", m) for m in dict.fromkeys(modules)),
                       scoped_heartbeats(text, skip_private_terms=True))


def render_complete(content, data, *, topology=False, imports=None):
    """Render coverage with an optional explicitly retained import context.

    Import selection is not verification: current statement and dependency checks
    remain the caller's responsibility before any prior proof can be reused.
    """
    parts = render_complete_parts(content, data, topology=topology)
    required = (*_TOPOLOGY_IMPORTS, _FRAMEWORK) if topology else (_FRAMEWORK,)
    selected = parts.imports if imports is None else require_modules(imports, required)
    return parts.render(selected)


def _render_clause_rules(c, d, indices, ts, ics, prop, fin, *, shared_prefix=False):
    """Emit ``rule{j}``, ``clause{j}``, and ``satisfies{j}`` for clause indices ``indices``."""
    ind_prover = _ValueProver(c, top_level=True)
    rule_chunks: list[str] = []
    used_spaces: set[str] = set()
    for j in indices:
        origin = d["origins"][j]
        if origin.startswith("condition:"):
            _, cid, p = origin.split(":")
            cond = c.conditions[cid]
            v = d["clauses"][j][0] < 0
            if (p, v) not in cond.implied_by:
                raise ValueError(
                    f"condition origin does not match its literal: {origin}"
                )
            hyp = _expr(c, p, "X")
            hyp = f"({hyp})" if v else f"¬({hyp})"
            lines = [
                f"theorem rule{j} (X : Type u) [TopologicalSpace X] : ({hyp}) → ({cond.lean}) :=",
                f"  {cond.implied_by_proof}",
            ]
        else:
            t = ts[j]
            assert t.id == origin
            if t.induced_by is None:
                lines = _implication(c, t)
            else:
                ic = ics[(t.induced_by, *t.conclusion)]
                lines = _induced_using_cache(c, ic, ind_prover)
                used_spaces.update(c.theorems[ic.characterisation].spaces)
            lines[0] = lines[0].replace("example ", f"theorem rule{j} ", 1)
        if shared_prefix:
            lines[0] = "private " + lines[0]
        rule_chunks.append(
            "-- Retain the uniform rule signature, including topology instances for cardinality rules.\n"
            "@[nolint unusedArguments]\n" + "\n".join(lines) + "\n"
        )
        raw_props = [prop(d["variables"][abs(l) - 1]) for l in d["clauses"][j]]
        terms = [
            f"({p})" if l > 0 else f"¬({p})"
            for l, p in zip(d["clauses"][j], raw_props)
        ]
        if origin.startswith("condition:"):
            args = [0]
            ci = 1
        else:
            args = list(range(len(t.hypotheses))) + list(
                range(len(t.hypotheses) + (t.conclusion is not None), len(terms))
            )
            ci = len(t.hypotheses) if t.conclusion is not None else None
        proof = f"@rule{j} X t"
        for ix in args:
            proof += f" h{ix}"

        if ci is None:
            contradiction = proof
        elif d["clauses"][j][ci] > 0:
            contradiction = f"h{ci} ({proof})"
        else:
            contradiction = f"({proof}) h{ci}"

        def _clause_term(ix):
            l = d["clauses"][j][ix]
            p = raw_props[ix]
            if ix == len(terms) - 1:
                if ci == ix:
                    return proof
                if l > 0:
                    return f"(Classical.em ({p})).elim id (fun h{ix} ↦ False.elim ({contradiction}))"
                return f"(Classical.em ({p})).elim (fun h{ix} ↦ False.elim ({contradiction})) id"
            rest = _clause_term(ix + 1)
            if l > 0:
                return f"(Classical.em ({p})).elim Or.inl (fun h{ix} ↦ Or.inr ({rest}))"
            return f"(Classical.em ({p})).elim (fun h{ix} ↦ Or.inr ({rest})) Or.inl"

        clause_body = proof if not terms else _clause_term(0)
        rule_chunks.append(
            f"private theorem clause{j} (X : Type u) [t : TopologicalSpace X] : "
            f"{' ∨ '.join(terms) or 'False'} :=\n  {clause_body}\n"
        )
        cl = (
            "["
            + ", ".join(
                f"({fin(abs(l) - 1)}, {str(l > 0).lower()})" for l in d["clauses"][j]
            )
            + "]"
        )
        rule_chunks.append(
            f"private theorem satisfies{j} (X : Type u) [TopologicalSpace X] : "
            f"Satisfies {cl} (topologyRow X) :=\n  {_satisfies_term(d['clauses'][j], f'clause{j} X')}\n"
        )
    prefix = ("\n".join(ind_prover.lines) + "\n") if ind_prover.lines else ""
    return prefix + "".join(rule_chunks), used_spaces


def _collect_space_modules(content, sids):
    mods: set[str] = set()

    def _add(sid: str) -> None:
        sp = content.spaces[sid]
        if sp.lean and sp.lean.get("module"):
            mods.add(sp.lean["module"])
        if sp.family and sp.family in content.families and content.families[sp.family].lean:
            fm = content.families[sp.family].lean.get("module")
            if fm:
                mods.add(fm)
        for arg in sp.args:
            _add(arg)

    for sid in sids:
        _add(sid)
    return mods


def render_shared_theory_files(content, module):
    """Emit the common topology-to-Boolean facts as a thin root plus parallel shards.

    Small synthetic theories (below ``STUDY_THEORY_SHARD_THRESHOLD``) stay in a single file
    (returning ``shards = {}``). Larger theories split into ``{module}.Core`` (definitions and
    clause table), ``{module}.Shard00`` .. ``{module}.ShardNN`` (parallel clause proofs), and
    ``{module}`` (thin root dispatching ``topology_satisfies`` across shards).
    """
    data = canonical_theory(content)
    num_clauses = len(data["clauses"])
    if num_clauses < STUDY_THEORY_SHARD_THRESHOLD:
        return render_shared_theory(content, module), {}

    def prop(v):
        return content.conditions[v[1:]].lean if v.startswith("?") else _expr(content, v, "X")

    ind_by_key = {(ic.characterisation, ic.property, ic.value): ic for ic in induced_clauses(content)}
    var_names = data["variables"]
    ts = _clause_theorems(content, data)

    fin = lambda i: f"⟨{i}, of_decide_eq_true rfl⟩"
    core_mod = f"{module}.Core"
    core_prop = (
        "universe u\nopen Set Filter Topology Cardinal\n"
        "/-- The topological proposition represented by each coordinate of the full Boolean theory. -/\n"
        f"def proposition (X : Type u) [TopologicalSpace X] (i : Fin {len(var_names)}) : Prop := "
        + _balanced([f"({prop(v)})" for v in var_names], "i.val")
        + "\n"
        "/-- The truth values of the full Boolean theory on a topological space. -/\n"
        f"noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row {len(var_names)} := "
        "fun i ↦ @decide (proposition X i) (Classical.propDecidable _)\n"
    )
    core_table = _clause_table(data["clauses"], len(var_names), expose=True)
    core_body = (
        "\n/-!\n# Core definitions and clause table for the shared study theory\n\n"
        "Generated from the canonical implications and conditions by `tools/gen_study_bundles.py`.\n\n"
        "The generator was written by Codex (OpenAI's AI model), Claude (Anthropic's AI model),\n"
        "and Gemini (Google's AI model) working under the direction of David R. MacIver,\n"
        "who reviews it and is responsible for it.\n-/\n"
        + GENERATED_STYLE + _GENERATED_LINTERS
        + "open TopologyByExample.Slices TopologyByExample.Slices.Sparse\n"
        + "set_option maxRecDepth 20000\npublic section\nnamespace " + core_mod + "\n"
        + "@[expose] public section\n" + core_prop + "end\n" + core_table
        + "end " + core_mod + "\n"
    )
    core_modules = [*_TOPOLOGY_IMPORTS, _FRAMEWORK,
                    *needed_hand_written_modules(core_prop, include_core_instances=False)]
    shards: dict[str, str] = {
        core_mod: SourceParts(
            _PREAMBLE + "module\n",
            tuple(ImportSpec("public import", m) for m in dict.fromkeys(core_modules)),
            scoped_heartbeats(core_body, skip_private_terms=True),
        ).render()
    }

    # Partition [0, num_clauses) into STUDY_THEORY_SHARD_COUNT contiguous shards
    shard_ranges = []
    step = (num_clauses + STUDY_THEORY_SHARD_COUNT - 1) // STUDY_THEORY_SHARD_COUNT
    for s_idx in range(STUDY_THEORY_SHARD_COUNT):
        lo = s_idx * step
        hi = min(lo + step, num_clauses)
        if lo < hi:
            shard_ranges.append((s_idx, lo, hi))

    def _satisfies_tree_shard(lo, hi, lower, upper, depth):
        if hi - lo == 1:
            pinned = (
                f"Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ {upper or 'i.isLt'}) "
                f"{lower or '(Nat.zero_le _)'})"
            )
            return (
                f"Eq.subst (motive := fun j ↦ Satisfies (clauses j) (topologyRow X)) "
                f"({pinned} : i = ⟨{lo}, of_decide_eq_true rfl⟩).symm (satisfies{lo} X)"
            )
        mid = lo + (hi - lo) // 2
        h = f"h{depth}"
        return (
            f"if {h} : i.val < {mid} then {_satisfies_tree_shard(lo, mid, lower, h, depth + 1)} "
            f"else {_satisfies_tree_shard(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}"
        )

    shard_mods: list[tuple[str, int, int]] = []
    chunk_size = 128
    for s_idx, slo, shi in shard_ranges:
        smod = f"{module}.Shard{s_idx:02d}"
        shard_mods.append((smod, slo, shi))
        rules_text, used_spaces = _render_clause_rules(
            content, data, range(slo, shi), ts, ind_by_key, prop, fin, shared_prefix=True
        )
        # Build chunked dispatch inside [slo, shi)
        chunks = [(clo, min(clo + chunk_size, shi)) for clo in range(slo, shi, chunk_size)]
        dispatch_text = ""
        if len(chunks) == 1:
            dispatch_text += (
                f"/-- Clause satisfaction for canonical clauses in `[{slo}, {shi})`. -/\n"
                f"theorem satisfies_shard (X : Type u) [TopologicalSpace X] "
                f"(i : Fin {num_clauses}) (hlo : {slo} ≤ i.val) (hhi : i.val < {shi}) : "
                f"Satisfies (clauses i) (topologyRow X) :=\n  "
                + _satisfies_tree_shard(slo, shi, "hlo", "hhi", 0)
                + "\n"
            )
        else:
            for c_idx, (clo, chi) in enumerate(chunks):
                dispatch_text += (
                    f"private theorem chunk{c_idx} (X : Type u) [TopologicalSpace X] "
                    f"(i : Fin {num_clauses}) (hlo : {clo} ≤ i.val) (hhi : i.val < {chi}) : "
                    f"Satisfies (clauses i) (topologyRow X) :=\n  "
                    + _satisfies_tree_shard(clo, chi, "hlo", "hhi", 0)
                    + "\n"
                )

            def _disp(lo, hi, lower, upper, depth):
                if hi - lo == 1:
                    return f"chunk{lo} X i {lower} {upper}"
                mid = lo + (hi - lo) // 2
                split = chunks[mid][0]
                h = f"h{depth}"
                return (
                    f"if {h} : i.val < {split} then {_disp(lo, mid, lower, h, depth + 1)} "
                    f"else {_disp(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}"
                )

            dispatch_text += (
                f"/-- Clause satisfaction for canonical clauses in `[{slo}, {shi})`. -/\n"
                f"theorem satisfies_shard (X : Type u) [TopologicalSpace X] "
                f"(i : Fin {num_clauses}) (hlo : {slo} ≤ i.val) (hhi : i.val < {shi}) : "
                f"Satisfies (clauses i) (topologyRow X) :=\n  "
                + _disp(0, len(chunks), "hlo", "hhi", 0)
                + "\n"
            )

        sbody = (
            f"\n/-!\n# Shared study theory proof shard {s_idx:02d} (clauses {slo}..{shi - 1})\n\n"
            "Generated by `tools/gen_study_bundles.py`.\n\n"
            "The generator was written by Codex (OpenAI's AI model), Claude (Anthropic's AI model),\n"
            "and Gemini (Google's AI model) working under the direction of David R. MacIver,\n"
            "who reviews it and is responsible for it.\n-/\n"
            + GENERATED_STYLE + _GENERATED_LINTERS
            + f"open TopologyByExample.Slices TopologyByExample.Slices.Sparse {core_mod}\n"
            + "set_option maxRecDepth 20000\npublic section\nnamespace " + smod + "\n"
            + "universe u\nopen Set Filter Topology Cardinal\n"
            + rules_text + dispatch_text
            + "end " + smod + "\n"
        )
        char_mods = _collect_space_modules(content, used_spaces)
        s_priv_mods = needed_hand_written_modules(
            rules_text, extra_modules=char_mods, include_core_instances=bool(used_spaces)
        )
        s_imports = [
            ImportSpec("public import", m)
            for m in dict.fromkeys([*_TOPOLOGY_IMPORTS, _FRAMEWORK, core_mod])
        ]
        pub_set = {*_TOPOLOGY_IMPORTS, _FRAMEWORK, core_mod}
        for m in dict.fromkeys(s_priv_mods):
            if m not in pub_set:
                s_imports.append(ImportSpec("import", m))
        shards[smod] = SourceParts(
            _PREAMBLE + "module\n",
            tuple(s_imports),
            scoped_heartbeats(sbody, skip_private_terms=True),
        ).render()

    def _root_dispatch(lo, hi, lower, upper, depth):
        if hi - lo == 1:
            smod, _, _ = shard_mods[lo]
            return f"{smod}.satisfies_shard X i {lower or '(Nat.zero_le _)'} {upper or 'i.isLt'}"
        mid = lo + (hi - lo) // 2
        split = shard_mods[mid][1]
        h = f"h{depth}"
        return (
            f"if {h} : i.val < {split} then {_root_dispatch(lo, mid, lower, h, depth + 1)} "
            f"else {_root_dispatch(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}"
        )

    root_body = (
        "\n/-!\n# Shared Boolean theory for generated studies\n\n"
        "Generated from the canonical implications and conditions by `tools/gen_study_bundles.py`.\n"
        "Re-exports `proposition`, `topologyRow`, and `clauses` from `.Core` and dispatches\n"
        "`topology_satisfies` across the parallel proof shards `.Shard00`..`.ShardNN`.\n\n"
        "The generator was written by Codex (OpenAI's AI model), Claude (Anthropic's AI model),\n"
        "and Gemini (Google's AI model) working under the direction of David R. MacIver,\n"
        "who reviews it and is responsible for it.\n-/\n"
        + GENERATED_STYLE + _GENERATED_LINTERS
        + "open TopologyByExample.Slices TopologyByExample.Slices.Sparse\n"
        + "public section\nnamespace " + module + "\n"
        + "universe u\n"
        + "@[expose] public section\n"
        + "/-- The topological proposition represented by each coordinate of the full Boolean theory. -/\n"
        + f"def proposition (X : Type u) [TopologicalSpace X] (i : Fin {len(var_names)}) : Prop :=\n"
        + f"  {core_mod}.proposition X i\n"
        + "/-- The truth values of the full Boolean theory on a topological space. -/\n"
        + f"noncomputable def topologyRow (X : Type u) [TopologicalSpace X] : Row {len(var_names)} :=\n"
        + f"  {core_mod}.topologyRow X\n"
        + "/-- The canonical clause table of the shared Boolean theory. -/\n"
        + f"noncomputable def clauses (i : Fin {num_clauses}) : List (Literal {len(var_names)}) :=\n"
        + f"  {core_mod}.clauses i\n"
        + "end\n"
        + "/-- Every topological space satisfies every clause of the shared canonical theory. -/\n"
        + f"theorem topology_satisfies (X : Type u) [TopologicalSpace X] : ∀ i, Satisfies (clauses i) (topologyRow X) := fun i ↦\n  "
        + _root_dispatch(0, len(shard_mods), None, None, 0)
        + "\nend " + module + "\n"
    )
    root_imports = [
        ImportSpec("public import", m)
        for m in dict.fromkeys([*_TOPOLOGY_IMPORTS, _FRAMEWORK, core_mod])
    ] + [ImportSpec("import", smod) for smod, _, _ in shard_mods]
    root_text = SourceParts(
        _PREAMBLE + "module\n",
        tuple(root_imports),
        root_body,
    ).render()
    return root_text, shards


def render_shared_theory(content, module):
    """Emit the common topology-to-Boolean facts once, without a study certificate."""
    data = canonical_theory(content)
    body = render_topology(content, data, expose_interface=True, shared_prefix=True)
    char_mods = _collect_space_modules(
        content,
        {sid for ic in induced_clauses(content) if ic.status == "lean"
         for sid in content.theorems[ic.characterisation].spaces},
    )
    # Proof terms cite their providers explicitly. Pulling in every global
    # instance here makes unrelated new instances invalidate every study.
    modules = [*_TOPOLOGY_IMPORTS, _FRAMEWORK,
               *needed_hand_written_modules(body, extra_modules=char_mods, include_core_instances=False)]
    # Only property definitions occur in the exported interface. Proof providers
    # remain private so every study need not load their full public environments.
    interface = "\n".join(line for line in body.splitlines() if line.startswith("def proposition "))
    public_modules = {*_TOPOLOGY_IMPORTS, _FRAMEWORK,
                      *needed_hand_written_modules(interface, include_core_instances=False)}
    text = (
        "\n/-!\n# Shared Boolean theory for generated studies\n\n"
        "Generated from the canonical implications and conditions by `tools/gen_study_bundles.py`.\n"
        "Each study retains its own candidate certificate and explicit ambient hypotheses.\n\n"
        "The generator was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)\n"
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.\n"
        "-/\n" + GENERATED_STYLE + _GENERATED_LINTERS
        + "open TopologyByExample.Slices TopologyByExample.Slices.Sparse\n"
        + "set_option maxRecDepth 20000\npublic section\nnamespace " + module + "\n"
        + body + "end " + module + "\n"
    )
    return SourceParts(_PREAMBLE + "module\n",
                       tuple(ImportSpec("public import" if m in public_modules else "import", m)
                             for m in dict.fromkeys(modules)),
                       scoped_heartbeats(text, skip_private_terms=True)).render()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", type=Path, required=True)
    parser.add_argument(
        "--output", type=Path, required=True, help="Generated Lean file"
    )
    parser.add_argument("--json-output", type=Path)
    parser.add_argument(
        "--topology",
        action="store_true",
        help="Also prove clause validity for topological spaces",
    )
    parser.add_argument("--node-limit", type=int, default=300000)
    parser.add_argument("--candidate-limit", type=int, default=100000)
    args = parser.parse_args()
    spec = yaml.safe_load(args.spec.read_text())
    content = load_content()
    data = canonical_certificate(
        content, spec["properties"], node_limit=args.node_limit, candidate_limit=args.candidate_limit
    )
    lean = render_complete(content, data, topology=args.topology)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(lean)
    if args.json_output:
        args.json_output.parent.mkdir(parents=True, exist_ok=True)
        args.json_output.write_text(json.dumps(data, indent=2) + "\n")
    print(json.dumps(data["statistics"]))


if __name__ == "__main__":
    main()
