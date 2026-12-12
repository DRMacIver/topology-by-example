"""Reconstruct unconditional study witnesses as Lean proofs with shared lemmas.

Inventory entries are suggestions: each selected recipe and property value is rechecked
against current canonical content before emitting a proof. Run the output in Lean
before treating it as certified. This tool does not classify unwitnessed rows.
"""

from __future__ import annotations

import argparse
from dataclasses import replace
import hashlib
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from study_import_plan import ImportSpec, SourceParts, require_modules
from study_generated_lean import GENERATED_STYLE, scoped_heartbeats
from topology_by_example.content import (
    Space,
    load_content,
    parse_expr,
    expr_spaces,
    expr_str,
    space_row,
    evaluate,
)
from topology_by_example.content_lean import (
    _lit, _expr, generated_linter_options, hand_written_modules, needed_hand_written_modules,
)
from topology_by_example.conditional_lean import render_logic_pool, render_rules
from topology_by_example.construction_lean import (
    TRANSFER_INSTANCE_IMPORT, SharedProof, small_copy_existence, small_copy_fact, term_mode_declaration,
)
from topology_by_example.recipe_validation import validate_unconditional_recipe



from topology_by_example.sparse_studies import (
    partition_witness_shards,
    check_solution, solution_id, solution_literals,
    register_recipe,
)


# The term-mode rewriting of shared facts lives in the proof engine; this name is kept for
# the tests of its output.
_term_mode = term_mode_declaration


def counting_declarations(witnesses, n, *, ambient=()):
    """Prove distinctness and a numerical lower bound without scanning all rows."""
    m = len(witnesses)
    if ambient:
        realised_body = "  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @ambient X t ∧ @studyRow X t = r}"
    else:
        realised_body = "  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = r}"
    lines = [
        "/-- The study assignments realised by topological spaces with carriers in `Type`. -/",
        f"def realisedRows : Set (Fin {n} → Bool) :=",
        realised_body,
    ]
    if m == 0:
        return lines + ["theorem lower_bound : 0 ≤ realisedRows.ncard := Nat.zero_le _"]
    words = sorted(
        (sum((b == "1") << j for j, b in enumerate(w["pattern"])), i)
        for i, w in enumerate(witnesses)
    )

    def lookup(values, offset=0):
        if len(values) == 1:
            return str(values[0])
        half = len(values) // 2
        return (
            f"(if i.val < {offset + half} then {lookup(values[:half], offset)} "
            f"else {lookup(values[half:], offset + half)})"
        )

    def realised(lo, hi, lower, upper, depth):
        # A balanced case split on `i.val`; each leaf pins `i` to one index by its two bounds.
        if hi - lo == 1:
            pinned = (f"Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ {upper or 'i.isLt'}) "
                      f"{lower or '(Nat.zero_le _)'})")
            return (f"Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) "
                    f"({pinned} : i = ⟨{lo}, of_decide_eq_true rfl⟩).symm existsRow{words[lo][1]}")
        mid = lo + (hi - lo) // 2
        h = f"h{depth}"
        return (f"if {h} : i.val < {mid} then {realised(lo, mid, lower, h, depth + 1)} "
                f"else {realised(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}")

    index_name = "_i" if m == 1 else "i"
    chunk_size = 128
    word_values = [w for w, _ in words]
    if m <= chunk_size:
        lines += [
            "/-- The strictly increasing natural-number encodings of the selected witness assignments. -/",
            f"def witnessWord ({index_name} : Fin {m}) : Nat := {lookup(word_values)}",
            "/-- The selected witness assignments in increasing order of their natural-number encodings. -/",
            f"def witnessRows (i : Fin {m}) (j : Fin {n}) : Bool := (witnessWord i).testBit j.val",
            f"theorem witnessWord_bounded : ∀ i, witnessWord i < 2 ^ {n} := by decide +kernel",
            "theorem witnessWord_strictMono : StrictMono witnessWord :=",
            "  Fin.strictMono_iff_lt_succ.mpr (by decide +kernel)",
            "theorem witnessRows_injective : Function.Injective witnessRows :=",
            "  TopologyByExample.Slices.Sparse.bitRows_injective witnessWord witnessWord_bounded witnessWord_strictMono.injective",
        ]
    else:
        table_type = "TopologyByExample.Slices.NatTable"
        word_chunks = [word_values[lo:lo + chunk_size] for lo in range(0, m, chunk_size)]

        def tree(values):
            if len(values) == 1:
                return f"(.leaf {values[0]})"
            mid = len(values) // 2
            return f"(.branch {mid} {tree(values[:mid])} {tree(values[mid:])})"

        for idx, values in enumerate(word_chunks):
            lines += [
                f"/-- Balanced lookup subtree {idx} of the witness table. -/",
                f"def witnessTableChunk{idx} : {table_type} := {tree(values)}",
            ]

        def dispatch_word(lo, hi):
            if hi - lo == 1:
                return f"witnessTableChunk{lo}"
            mid = lo + (hi - lo) // 2
            size = sum(len(values) for values in word_chunks[lo:mid])
            return f"(.branch {size} {dispatch_word(lo, mid)} {dispatch_word(mid, hi)})"

        lines += [
            "/-- The increasing witness table, checked structurally in one traversal. -/",
            f"def witnessTable : {table_type} := {dispatch_word(0, len(word_chunks))}",
            "/-- The strictly increasing natural-number encodings of the selected witness assignments. -/",
            f"def witnessWord (i : Fin {m}) : Nat := witnessTable.get i.val",
            "/-- The selected witness assignments in increasing order of their natural-number encodings. -/",
            f"def witnessRows (i : Fin {m}) (j : Fin {n}) : Bool := (witnessWord i).testBit j.val",
            f"private theorem witnessTable_checked : witnessTable.summary = some ⟨{m}, {word_values[0]}, {word_values[-1]}⟩ := by decide +kernel",
            "theorem witnessWord_strictMono : StrictMono witnessWord :=",
            f"  {table_type}.strictMono_get witnessTable_checked",
            f"theorem witnessWord_bounded : ∀ i, witnessWord i < 2 ^ {n} := fun i ↦",
            f"  Nat.lt_of_le_of_lt (witnessWord_strictMono.monotone (show i ≤ ⟨{m - 1}, of_decide_eq_true rfl⟩ from Nat.le_of_lt_succ i.isLt)) (by decide +kernel)",
            "theorem witnessRows_injective : Function.Injective witnessRows :=",
            "  TopologyByExample.Slices.Sparse.bitRows_injective witnessWord witnessWord_bounded witnessWord_strictMono.injective",
        ]
    if m <= chunk_size:
        lines += [
            "theorem witnessRows_realised : ∀ i, witnessRows i ∈ realisedRows := fun i ↦",
            "  " + realised(0, m, None, None, 0),
        ]
    else:
        chunks = [(lo, min(lo + chunk_size, m)) for lo in range(0, m, chunk_size)]
        for idx, (clo, chi) in enumerate(chunks):
            lines += [
                f"private theorem witnessRows_realised_chunk{idx} (i : Fin {m}) "
                f"(hlo : {clo} ≤ i.val) (hhi : i.val < {chi}) : witnessRows i ∈ realisedRows :=",
                "  " + realised(clo, chi, "hlo", "hhi", 0),
            ]

        def dispatch(lo, hi, lower, upper, depth):
            if hi - lo == 1:
                return (
                    f"witnessRows_realised_chunk{lo} i "
                    f"{lower or '(Nat.zero_le _)'} {upper or 'i.isLt'}"
                )
            mid = lo + (hi - lo) // 2
            split = chunks[mid][0]
            h = f"h{depth}"
            return (
                f"if {h} : i.val < {split} then {dispatch(lo, mid, lower, h, depth + 1)} "
                f"else {dispatch(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}"
            )

        lines += [
            "theorem witnessRows_realised : ∀ i, witnessRows i ∈ realisedRows := fun i ↦",
            "  " + dispatch(0, len(chunks), None, None, 0),
        ]
    lines += [
        f"theorem lower_bound : {m} ≤ realisedRows.ncard :=",
        "  TopologyByExample.Slices.Sparse.le_ncard_of_witnesses realisedRows witnessRows witnessRows_injective witnessRows_realised",
        "assert_standard_axioms lower_bound",
    ]
    return lines


_PREAMBLE = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
"""
_REQUIRED_IMPORTS = (
    "TopologyByExample.Prelude", "TopologyByExample.Crosswalk.AssertDecl", "TopologyByExample.Slices.SparseBounds",
    "TopologyByExample.Slices.NatTable",
)
_CORE_REQUIRED_IMPORTS = ("TopologyByExample.Prelude",)


def _balanced(values, offset=0):
    if len(values) == 1:
        return values[0]
    half = len(values) // 2
    return (
        f"(if i.val < {offset + half} then {_balanced(values[:half], offset)} "
        f"else {_balanced(values[half:], offset + half)})"
    )


def _study_row_defs(content, properties, *, ambient=()):
    n = len(properties)
    defs = [
        "universe u",
        "/-- The topological proposition at each coordinate of the ordered study. -/",
        f"def studyProperty (X : Type u) [TopologicalSpace X] ({'i' if n > 1 else '_i'} : Fin {n}) : Prop := "
        + _balanced([f"({_expr(content, pid, 'X')})" for pid in properties]),
        "/-- The truth values of the ordered study properties on a topological space. -/",
        f"noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin {n} → Bool := "
        "fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)",
    ]
    if ambient:
        amb_prop = " ∧ ".join(f"({_expr(content, pid, 'X')})" for pid in ambient)
        defs += [
            "/-- The ambient hypotheses assumed for every space in this study. -/",
            f"def ambient (X : Type u) [TopologicalSpace X] : Prop := {amb_prop}",
        ]
    return defs


def _mk_realises_helpers(content, properties, *, private=True):
    vis = "private " if private else ""
    n = len(properties)
    hyps = " ".join(
        f"(h{i} : @decide ({_expr(content, pid, 'X')}) (Classical.propDecidable _) = w.testBit {i})"
        for i, pid in enumerate(properties)
    )
    return [
        f"{vis}theorem dec_true {{p : Prop}} (h : p) : @decide p (Classical.propDecidable _) = true :=",
        "  (@decide_eq_true_eq p (Classical.propDecidable _)).mpr h",
        f"{vis}theorem dec_false {{p : Prop}} (h : ¬p) : @decide p (Classical.propDecidable _) = false :=",
        "  (@decide_eq_false_iff_not p (Classical.propDecidable _)).mpr h",
        f"{vis}theorem mk_realises {{X : Type u}} [TopologicalSpace X] (w : Nat) {hyps} :",
        f"    studyRow X = (fun i : Fin {n} ↦ w.testBit i.val) := by",
        "  funext i",
        "  fin_cases i <;> assumption",
    ]


def _select_witnesses(content, inventory, *, ambient=()):
    properties = inventory["properties"]
    if not properties or len(set(properties)) != len(properties):
        raise ValueError("study properties must be nonempty and distinct")
    if any(p not in content.properties for p in properties):
        raise ValueError("unknown study property")
    ambient = tuple(ambient)
    if any(p not in content.properties for p in ambient):
        raise ValueError("unknown ambient property")
    # Anonymous construction nodes and proof caches belong to this rendering only.
    scratch = replace(content, spaces=dict(content.spaces))
    selected, seen, used_facts = [], set(), set()
    closures = {}

    def proof_facts(sid):
        """The distinct fact nodes the proof engine must reconstruct for this row."""
        if sid not in closures:
            facts, pending = set(), [(sid, p) for p in (*properties, *ambient)]
            while pending:
                key = pending.pop()
                if key in facts:
                    continue
                facts.add(key)
                derivation = space_row(scratch, key[0]).derivations[key[1]]
                if not derivation.asserted:
                    pending.extend((subject, prop) for subject, prop, _ in derivation.premises)
            closures[sid] = facts
        return closures[sid]

    def candidate(recipe, pattern):
        # Every proposed alternative must pass the same checks. An invalid
        # alternative is an error, not silently discarded during cost selection.
        if problem_id := solution_id(recipe):
            check_solution(content, problem_id, properties, pattern, ambient)
            return recipe, None, None
        expression = parse_expr(recipe)
        validate_unconditional_recipe(scratch, expression)
        raw_row = evaluate(scratch, expression, ())
        if raw_row.contradictions:
            raise ValueError(f"contradictory witness recipe: {recipe}")
        for ap in ambient:
            aval = raw_row.derivations.get(ap)
            if aval is None or aval.status != "lean" or aval.value is not True:
                raise ValueError(f"inventory witness fails ambient hypothesis {ap!r}: {recipe}")
        for pid, bit in zip(properties, pattern):
            value = raw_row.derivations.get(pid)
            if value is None or value.status != "lean" or value.value != (bit == "1"):
                raise ValueError(f"inventory value is not verified: {recipe}/{pid}")
        recipe = expr_str(expression)
        sid = register_recipe(scratch, expression)
        current = space_row(scratch, sid)
        for ap in ambient:
            aval = current.derivations.get(ap)
            if aval is None or aval.status != "lean" or aval.value is not True:
                raise ValueError(f"inventory witness fails ambient hypothesis {ap!r}: {recipe}")
        for pid, bit in zip(properties, pattern):
            value = current.derivations.get(pid)
            if value is None or value.status != "lean" or value.value != (bit == "1"):
                raise ValueError(f"inventory value is not verified: {recipe}/{pid}")
        return recipe, expression, sid

    for row in inventory["rows"]:
        if not row["verified_witnesses"]:
            continue
        pattern = row["pattern"]
        if len(pattern) != len(properties) or set(pattern) - {"0", "1"}:
            raise ValueError("invalid witness pattern")
        if pattern in seen:
            raise ValueError("duplicate witness pattern")
        seen.add(pattern)
        candidates = [candidate(recipe, pattern) for recipe in sorted(set(row["verified_witnesses"]))]

        def proof_cost(item):
            recipe, _, sid = item
            if sid is None:
                # Retain a named construction when an explicit alternative exists.
                return (float('inf'), recipe)
            new = proof_facts(sid) - used_facts
            typ = scratch.spaces[sid].lean["type"]
            # Declaration overhead plus repeated carrier elaboration, charging
            # only facts not already selected. This is a deterministic cost
            # proxy, not a prediction of seconds or proof authority.
            work = sum(64 + len(scratch.spaces[s].lean["type"]) for s, _ in new)
            return work, len(new), "Ordinal.{" in typ, len(typ), len(recipe), recipe

        recipe, expression, sid = min(candidates, key=proof_cost)
        if sid is not None:
            used_facts.update(proof_facts(sid))
        selected.append((len(selected), pattern, recipe, expression, sid))
    return scratch, properties, selected


def _realises_args(pattern, names):
    return " ".join(
        f"(dec_true {name})" if bit == "1" else f"(dec_false {name})"
        for bit, name in zip(pattern, names)
    )


def _exists_row(scratch, properties, ambient, index, pattern, typ, names, amb_names, *,
                core="", small_copies=False):
    """Prove that the realised row of carrier ``typ`` is realised by a carrier in ``Type``.

    With ``small_copies`` and checked invariance theorems for every coordinate, the
    proof falls back to a small homeomorphic copy when ``typ`` lies above ``Type``.
    Returns the declaration lines and whether that fallback was rendered.
    """
    word = sum((bit == "1") << i for i, bit in enumerate(pattern))
    encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
    statement = f"theorem existsRow{index} : ∃ X : Type, ∃ t : TopologicalSpace X, "
    amb_proof = amb_names[0] if len(amb_names) == 1 else "⟨" + ", ".join(amb_names) + "⟩"
    if ambient:
        statement += f"@{core}ambient X t ∧ @{core}studyRow X t = ({encoded}) :="
        direct = f"⟨({typ}), inferInstance, {amb_proof}, realises{index}⟩"
    else:
        statement += f"@{core}studyRow X t = ({encoded}) :="
        direct = f"⟨({typ}), inferInstance, realises{index}⟩"
    signed = [(pid, bit == "1", name) for pid, bit, name in zip(properties, pattern, names)]
    signed_amb = [(pid, True, name) for pid, name in zip(ambient, amb_names)]
    invariants = [scratch.properties[pid].lean_invariant for pid, _, _ in signed + signed_amb]
    if not (small_copies and all(invariants)):
        return [statement, "  " + direct], False
    small = ["(" + small_copy_fact(inv, bit, name) + ")"
             for inv, (_, bit, name) in zip(invariants, signed + signed_amb)]
    row_proof = f"{core}mk_realises {word} {_realises_args(pattern, small[:len(properties)])}"
    if ambient:
        amb_small = small[len(properties):]
        amb_term = amb_small[0] if len(amb_small) == 1 else "⟨" + ", ".join(amb_small) + "⟩"
        row_proof = f"⟨{amb_term}, {row_proof}⟩"
    return [statement[:-len(" :=")] + " := by", *small_copy_existence(typ, direct, row_proof)], True


def _solution_witness(content, properties, ambient, index, pattern, recipe, *, sharded=False, rows=True):
    """Reconstruct a single existential proof, keeping the carrier and topology together."""
    from topology_by_example.reconstruction import conjunction, existence_proof
    wanted = solution_literals(properties, pattern, ambient)
    imports, helpers, proof = existence_proof(content, solution_id(recipe), wanted)
    ns = f"Solution{index}"
    lines = [f"-- {pattern}: {recipe}", f"namespace {ns}", "open TopologicalSpace"]
    if sharded or not rows:
        lines.append("universe u")
    lines += [helpers, f"theorem profile : ∃ (X : Type) (_ : TopologicalSpace X),",
              f"    {conjunction(content, wanted)} := {proof}", f"end {ns}"]
    if not rows:
        lines.append(f"assert_standard_axioms {ns}.profile")
        return imports, lines

    core = "Core." if sharded else ""
    word = sum((bit == "1") << i for i, bit in enumerate(pattern))
    statement = "∃ X : Type, ∃ t : TopologicalSpace X, "
    guard = f"@{core}ambient X t ∧ " if ambient else ""
    statement += f"{guard}@{core}studyRow X t = (fun i ↦ ({word} : Nat).testBit i.val)"
    names = [f"h{j}" for j in range(len(wanted))]
    amb_names = names[:len(ambient)]
    amb = (amb_names[0] if len(amb_names) == 1 else "⟨" + ", ".join(amb_names) + "⟩")
    args = _realises_args(pattern, names[len(ambient):])
    lines += [f"theorem realises{index} : {statement} := by",
              f"  obtain ⟨X, t, {', '.join(names)}⟩ := {ns}.profile",
              f"  exact ⟨X, t, {amb + ', ' if ambient else ''}{core}mk_realises (X := X) {word} {args}⟩",
              f"theorem existsRow{index} : {statement} := realises{index}"]
    return imports, lines


def render_parts(content, inventory, *, include_rows=False, ambient=(), small_copies=False):
    """Reconstruct witnesses and return source with an explicit structural import block."""
    ambient = tuple(ambient)
    scratch, properties, selected = _select_witnesses(content, inventory, ambient=ambient)
    prover = SharedProof(scratch)
    bodies, witnesses = [], []
    uses_small_copy = False
    solution_imports = set()
    for index, pattern, recipe, _, sid in selected:
        if sid is None:
            modules, lines = _solution_witness(content, properties, ambient, index, pattern, recipe,
                                               rows=include_rows)
            bodies.extend(lines)
            solution_imports.update(modules)
            witnesses.append(dict(pattern=pattern, recipe=recipe))
            continue
        names = [prover.prove(sid, pid) for pid in properties]
        amb_names = [prover.prove(sid, pid) for pid in ambient]
        typ = scratch.spaces[sid].lean["type"]
        terms = [
            _lit(scratch, pid, bit == "1", typ)
            for pid, bit in zip(properties, pattern)
        ]
        conjunction = " ∧ ".join("(" + term + ")" for term in terms)
        proof = names[0] if len(names) == 1 else "⟨" + ", ".join(names) + "⟩"
        bodies += [
            f"-- {pattern}: {recipe}",
            f"theorem witness{index} : {conjunction} := {proof}",
        ]
        if not include_rows:
            bodies.append(f"assert_standard_axioms witness{index}")
        if include_rows:
            word = sum((bit == "1") << i for i, bit in enumerate(pattern))
            encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
            bodies += [
                f"theorem realises{index} : studyRow ({typ}) = ({encoded}) :=",
                f"  mk_realises {word} {_realises_args(pattern, names)}",
            ]
            lines, transported = _exists_row(scratch, properties, ambient, index, pattern, typ, names,
                                             amb_names, small_copies=small_copies)
            bodies += lines
            uses_small_copy |= transported
        witnesses.append(dict(pattern=pattern, recipe=recipe))
    modules = [*_REQUIRED_IMPORTS, *([TRANSFER_INSTANCE_IMPORT] if uses_small_copy else []), *hand_written_modules()]
    modules.extend(sorted(solution_imports - set(modules)))
    header = """/-!
Generated proofs of the signed study properties for explicit witness spaces.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
""" + GENERATED_STYLE + """open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option Elab.async false
namespace StudyWitnessCertificate
"""
    if include_rows:
        header += "\n".join(_study_row_defs(scratch, properties, ambient=ambient) + _mk_realises_helpers(scratch, properties)) + "\n"
        bodies += counting_declarations(witnesses, len(properties), ambient=ambient)
    source = header + "\n".join(
        render_rules(scratch, prover.rules)
        + render_logic_pool(prover.logic_pool)
        + prover.declarations
        + bodies
    )
    parts = SourceParts(
        _PREAMBLE,
        tuple(ImportSpec("import", module) for module in modules),
        scoped_heartbeats(source + "\nend StudyWitnessCertificate\n"),
    )
    return parts, witnesses


# Over the thousands of generated declarations in a witness module the style linters cost
# about a third of its elaboration.
_GENERATED_LINTERS = generated_linter_options(
    "Per-command style linters for hand-written source are a large share of these modules' cost.")


def _shard_for_pattern(pattern: str, shard_count: int) -> int:
    return int(hashlib.sha256(pattern.encode("utf-8")).hexdigest(), 16) % shard_count


SHARED_SHARD_COUNT = 4


def render_sharded_parts(content, inventory, *, shard_count: int = 16, ambient=(), small_copies=False):
    """Reconstruct witnesses across parallel, recipe-clustered shard modules.

    ``WitnessCore.lean`` holds the shared study definitions, deduplicated propositional
    schemas, and theorem templates; ``WitnessSharedNN.lean`` holds intermediate facts
    shared across multiple witness shards; ``WitnessShardNN.lean`` holds each clustered
    bucket's witness proofs with minimal per-shard imports; ``AllWitnessRows.lean``
    proves the cardinality lower bound while keeping shard imports private.
    """
    ambient = tuple(ambient)
    scratch, properties, selected = _select_witnesses(content, inventory, ambient=ambient)
    pattern_to_shard = partition_witness_shards(
        [(pattern, recipe) for _, pattern, recipe, _, _ in selected], shard_count
    )
    buckets: dict[int, list] = {}
    for item in selected:
        _, pattern, _, _, _ = item
        buckets.setdefault(pattern_to_shard[pattern], []).append(item)

    # Share intermediate facts as well as base-space facts. A compound used by
    # several witnesses should not have its property derivations rebuilt in each shard.
    fact_shard_count: dict[tuple[str, str], int] = {}
    for shard_idx, items in buckets.items():
        seen_in_shard: set[tuple[str, str]] = set()
        stack = [
            (sid, pid)
            for _, _, _, _, sid in items if sid is not None
            for pid in (*properties, *ambient)
        ]
        while stack:
            key = stack.pop()
            if key in seen_in_shard:
                continue
            seen_in_shard.add(key)
            sid, pid = key
            d = space_row(scratch, sid).derivations[pid]
            if not d.asserted:
                for subj, p, _ in d.premises:
                    stack.append((subj, p))
        for key in seen_in_shard:
            fact_shard_count[key] = fact_shard_count.get(key, 0) + 1

    shared_facts_by_sid: dict[str, list[str]] = {}
    for (sid, pid), cnt in sorted(fact_shard_count.items()):
        if cnt >= 2:
            shared_facts_by_sid.setdefault(sid, []).append(pid)

    shared_logic_pool: dict[tuple[int, str], str] = {}
    shared_rules: set[str] = set()
    shared_parts: dict[str, SourceParts] = {}
    shared_fact_refs: dict[tuple[str, str], tuple[str, str]] = {}  # (sid, pid) -> (mod_stem, qual_name)

    if shared_facts_by_sid:
        n_shared = min(SHARED_SHARD_COUNT, len(shared_facts_by_sid))
        shared_buckets: list[list[str]] = [[] for _ in range(n_shared)]
        shared_loads = [0] * n_shared
        for sid, pids in sorted(shared_facts_by_sid.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            b = min(range(n_shared), key=lambda i: (shared_loads[i], i))
            shared_buckets[b].append(sid)
            shared_loads[b] += len(pids)
        for s_idx, sids in enumerate(shared_buckets):
            if not sids:
                continue
            prover = SharedProof(scratch, logic_pool=shared_logic_pool, term_mode=True)
            extra_space_mods: set[str] = set()
            for sid in sorted(sids):
                sp = scratch.spaces[sid]
                if sp.lean and sp.lean.get("module"):
                    extra_space_mods.add(sp.lean["module"])
                for pid in shared_facts_by_sid[sid]:
                    prover.prove(sid, pid)
            shared_rules.update(prover.rules)
            mod_stem = f"WitnessShared{s_idx:02d}"
            ns_short = f"Shared{s_idx:02d}"
            for key, fact_name in prover.done.items():
                shared_fact_refs[key] = (mod_stem, f"{ns_short}.{fact_name}")
            sig_lines = [
                line for d in prover.declarations
                for line in d.splitlines()[:1]
                if line.startswith("theorem ")
            ]
            shared_body = (
                f"/-!\nGenerated shared intermediate witness facts (shard {s_idx:02d}).\n\n"
                "The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and\n"
                "Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it\n"
                "and is responsible for it.\n"
                "-/\n"
                + GENERATED_STYLE
                + "open Set Filter Topology Cardinal\n"
                + "set_option maxRecDepth 20000\n"
                + "-- The shared proof engine clears local hypotheses also in cases where none remain.\n"
                + "set_option linter.unusedTactic false\n"
                + "set_option linter.unreachableTactic false\n"
                + _GENERATED_LINTERS
                + f"namespace StudyWitnessCertificate.{ns_short}\n"
                + "open StudyWitnessCertificate.Core\n"
                + "\n".join(prover.declarations)
                + f"\nend StudyWitnessCertificate.{ns_short}\n"
            )
            s_mods = [
                "TopologyByExample.Prelude",
                "WitnessCore",
                *needed_hand_written_modules(shared_body, extra_modules=extra_space_mods),
            ]
            s_public_mods = {
                "TopologyByExample.Prelude",
                "WitnessCore",
                *needed_hand_written_modules(
                    "\n".join(sig_lines), extra_modules=extra_space_mods, include_core_instances=False,
                ),
            }
            shared_parts[f"{mod_stem}.lean"] = SourceParts(
                _PREAMBLE,
                tuple(
                    ImportSpec("public import" if m in s_public_mods else "import", m)
                    for m in dict.fromkeys(s_mods)
                ),
                scoped_heartbeats("\n".join(line.rstrip() for line in shared_body.splitlines()) + "\n",
                                  skip_term_theorems=True),
            )

    shard_parts: dict[str, SourceParts] = {}
    witness_shard: dict[int, int] = {}

    for shard_idx in sorted(buckets):
        prover = SharedProof(scratch, logic_pool=shared_logic_pool, term_mode=True)
        for key, (_, qual_name) in shared_fact_refs.items():
            prover.done[key] = qual_name
        shard_bodies = []
        uses_small_copy = False
        extra_space_mods: set[str] = set()
        solution_imports = set()
        for index, pattern, recipe, expression, sid in buckets[shard_idx]:
            witness_shard[index] = shard_idx
            if sid is None:
                modules, lines = _solution_witness(content, properties, ambient, index, pattern, recipe,
                                                   sharded=True)
                shard_bodies.extend(lines)
                solution_imports.update(modules)
                continue
            for s in expr_spaces(expression):
                sp = scratch.spaces[s]
                if sp.lean and sp.lean.get("module"):
                    extra_space_mods.add(sp.lean["module"])
            names = [prover.prove(sid, pid) for pid in properties]
            amb_names = [prover.prove(sid, pid) for pid in ambient]
            typ = scratch.spaces[sid].lean["type"]
            terms = [_lit(scratch, pid, bit == "1", typ) for pid, bit in zip(properties, pattern)]
            conjunction = " ∧ ".join("(" + term + ")" for term in terms)
            proof = names[0] if len(names) == 1 else "⟨" + ", ".join(names) + "⟩"
            word = sum((bit == "1") << i for i, bit in enumerate(pattern))
            encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
            shard_bodies += [
                f"-- {pattern}: {recipe}",
                f"theorem witness{index} : {conjunction} := {proof}",
                f"theorem realises{index} : Core.studyRow ({typ}) = ({encoded}) :=",
                f"  Core.mk_realises {word} {_realises_args(pattern, names)}",
            ]
            lines, transported = _exists_row(scratch, properties, ambient, index, pattern, typ, names,
                                             amb_names, core="Core.", small_copies=small_copies)
            shard_bodies += lines
            uses_small_copy |= transported
        shared_rules.update(prover.rules)
        shard_ns = f"Shard{shard_idx:02d}"
        # Factor repeated compound carrier types inside private intermediate facts so Lean
        # parses and prints shorter terms while keeping every public theorem signature verbatim.
        private_decls = [
            ("private " + d if d.startswith("theorem ") else d)
            for d in prover.declarations
        ]
        import re as _re
        shard_types = {
            scratch.spaces[s].lean["type"]
            for _, _, _, _, s in buckets[shard_idx]
            if s is not None and scratch.spaces[s].lean and scratch.spaces[s].lean.get("type")
        }
        cand_types = sorted(
            (t for t in shard_types if " " in t and len(t) >= 24),
            key=lambda t: (-len(t), t),
        )
        private_text = "\n".join(private_decls)
        # Single-pass deterministic aliasing: count occurrences once, then substitute longest-first.
        frequent = [t for t in cand_types if private_text.count(t) >= 3]
        abbrev_decls = []
        if frequent:
            combined = _re.compile(
                r"(?<![A-Za-z0-9_.])(?:" + "|".join(_re.escape(t) for t in frequent) + r")(?![A-Za-z0-9_.])"
            )
            counts: dict[str, int] = {}
            for m in combined.finditer(private_text):
                s_match = m.group(0)
                counts[s_match] = counts.get(s_match, 0) + 1
            chosen = [t for t in frequent if counts.get(t, 0) >= 3]
            if chosen:
                repl = {t: f"sp{i}" for i, t in enumerate(chosen)}
                abbrev_decls = [f"private noncomputable abbrev {repl[t]} := {t}" for t in chosen]
                sub_re = _re.compile(
                    r"(?<![A-Za-z0-9_.])(?:" + "|".join(_re.escape(t) for t in chosen) + r")(?![A-Za-z0-9_.])"
                )
                private_text = sub_re.sub(lambda m: repl[m.group(0)], private_text)
        shard_body = (
            f"/-!\nGenerated witness proof shard {shard_idx:02d} for explicit study spaces.\n\n"
            "The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and\n"
            "Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it\n"
            "and is responsible for it.\n"
            "-/\n"
            + GENERATED_STYLE
            + "open Set Filter Topology Cardinal\n"
            + "set_option maxRecDepth 20000\n"
            + "-- The shared proof engine clears local hypotheses also in cases where none remain.\n"
            + "set_option linter.unusedTactic false\n"
            + "set_option linter.unreachableTactic false\n"
            + _GENERATED_LINTERS
            + "namespace StudyWitnessCertificate\n"
            + "open StudyWitnessCertificate.Core\n"
            + "\n".join(abbrev_decls + ([private_text] if private_text else []) + shard_bodies)
            + "\nend StudyWitnessCertificate\n"
        )
        used_shared_mods = [
            Path(name).stem
            for name in sorted(shared_parts)
            if f"Shared{Path(name).stem.removeprefix('WitnessShared')}." in shard_body
        ]
        shard_mods = [
            "TopologyByExample.Prelude",
            *([TRANSFER_INSTANCE_IMPORT] if uses_small_copy else []),
            "WitnessCore",
            *used_shared_mods,
            *sorted(solution_imports),
            *needed_hand_written_modules(shard_body, extra_modules=extra_space_mods),
        ]
        shard_sig_lines = [line for line in shard_bodies if line.startswith("theorem ")]
        shard_public_mods = {
            "TopologyByExample.Prelude",
            "WitnessCore",
            *solution_imports,
            *needed_hand_written_modules(
                "\n".join(shard_sig_lines), extra_modules=extra_space_mods, include_core_instances=False,
            ),
        }
        shard_parts[f"Witness{shard_ns}.lean"] = SourceParts(
            _PREAMBLE,
            tuple(
                ImportSpec("public import" if m in shard_public_mods else "import", m)
                for m in dict.fromkeys(shard_mods)
            ),
            scoped_heartbeats("\n".join(line.rstrip() for line in shard_body.splitlines()) + "\n",
                              skip_private_terms=True),
        )

    core_defs = _study_row_defs(scratch, properties, ambient=ambient)
    core_helpers = _mk_realises_helpers(scratch, properties, private=False)
    core_logic = render_logic_pool(shared_logic_pool, private=False)
    core_rules = render_rules(scratch, shared_rules, private=False)
    core_body = (
        "/-!\nGenerated shared definitions, propositional schemas and deduction templates for study witnesses.\n\n"
        "The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)\n"
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.\n"
        "-/\n"
        + GENERATED_STYLE
        + _GENERATED_LINTERS
        + "open Set Filter Topology Cardinal\n"
        + "set_option maxRecDepth 20000\n"
        + "namespace StudyWitnessCertificate.Core\n"
        + "\n".join(core_defs + core_helpers + core_logic + core_rules)
        + "\nend StudyWitnessCertificate.Core\n"
    )
    core_sig_text = "\n".join(
        core_defs
        + core_helpers
        + [line for line in core_rules if not (line.startswith("  ") and not line.startswith("    "))]
    )
    core_mods = ["TopologyByExample.Prelude", *needed_hand_written_modules(core_body)]
    core_public_mods = {
        "TopologyByExample.Prelude",
        *needed_hand_written_modules(core_sig_text, include_core_instances=False),
    }
    core_part = SourceParts(
        _PREAMBLE,
        tuple(
            ImportSpec("public import" if m in core_public_mods else "import", m)
            for m in dict.fromkeys(core_mods)
        ),
        scoped_heartbeats(core_body),
    )

    witnesses = [dict(pattern=pattern, recipe=recipe) for _, pattern, recipe, _, _ in selected]
    n = len(properties)
    facade_defs = [
        "universe u",
        "/-- The topological proposition at each coordinate of the ordered study. -/",
        f"abbrev studyProperty (X : Type u) [TopologicalSpace X] ({'i' if n > 1 else '_i'} : Fin {n}) : Prop := "
        f"Core.studyProperty X {'i' if n > 1 else '_i'}",
        "/-- The truth values of the ordered study properties on a topological space. -/",
        f"noncomputable abbrev studyRow (X : Type u) [TopologicalSpace X] : Fin {n} → Bool := Core.studyRow X",
    ]
    if ambient:
        facade_defs += [
            "/-- The ambient hypotheses assumed for every space in this study. -/",
            "abbrev ambient (X : Type u) [TopologicalSpace X] : Prop := Core.ambient X",
        ]
    facade_bodies = counting_declarations(witnesses, n, ambient=ambient)
    facade_body = (
        "/-!\nGenerated proofs of the signed study properties for explicit witness spaces.\n\n"
        "The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and\n"
        "Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it\n"
        "and is responsible for it.\n"
        "-/\n"
        + GENERATED_STYLE
        + "open Set Filter Topology Cardinal\n"
        + "set_option maxRecDepth 20000\n"
        + "-- The facade has no tactic scripts to lint; these linters would still walk each declaration.\n"
        + "set_option linter.unusedTactic false\n"
        + "set_option linter.unreachableTactic false\n"
        + _GENERATED_LINTERS
        + "namespace StudyWitnessCertificate\n"
        + "\n".join(facade_defs + facade_bodies)
        + "\nend StudyWitnessCertificate\n"
    )
    shard_module_names = [Path(name).stem for name in sorted(shard_parts)]
    facade_public_mods = {*_REQUIRED_IMPORTS, "WitnessCore"}
    facade_mods = [*_REQUIRED_IMPORTS, "WitnessCore", *shard_module_names]
    facade_part = SourceParts(
        _PREAMBLE,
        tuple(
            ImportSpec("public import" if m in facade_public_mods else "import", m)
            for m in dict.fromkeys(facade_mods)
        ),
        scoped_heartbeats(facade_body),
    )

    parts_by_name: dict[str, SourceParts] = {"WitnessCore.lean": core_part}
    parts_by_name.update(shared_parts)
    parts_by_name.update(shard_parts)
    parts_by_name["AllWitnessRows.lean"] = facade_part
    return parts_by_name, witnesses


def render(content, inventory, *, include_rows=False, imports=None, small_copies=False):
    """Render validated witnesses, optionally using an explicit import context.

    The imports select elaboration context only; they carry no proof authority.
    """
    parts, witnesses = render_parts(content, inventory, include_rows=include_rows, small_copies=small_copies)
    selected = parts.imports if imports is None else require_modules(imports, _REQUIRED_IMPORTS)
    return parts.render(selected), witnesses


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--inventory", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--manifest", type=Path)
    parser.add_argument(
        "--rows",
        action="store_true",
        help="Also prove Boolean row equalities and witness existence",
    )
    args = parser.parse_args()
    source, witnesses = render(
        load_content(), json.loads(args.inventory.read_text()), include_rows=args.rows
    )
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(source)
    if args.manifest:
        args.manifest.parent.mkdir(parents=True, exist_ok=True)
        args.manifest.write_text(json.dumps(witnesses, indent=2) + "\n")
    print(f"Generated {len(witnesses)} witness proofs; Lean checking still required.")


if __name__ == "__main__":
    main()
