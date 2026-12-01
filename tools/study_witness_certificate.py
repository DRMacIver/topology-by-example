"""Reconstruct unconditional study witnesses as Lean proofs with shared lemmas.

Inventory entries are suggestions: each selected recipe and property value is rechecked
against current canonical content before emitting a proof. Run the output in Lean
before treating it as certified. This tool does not classify unwitnessed rows.
"""

from __future__ import annotations

import argparse
from dataclasses import replace
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from topology_by_example.content import (
    Space,
    load_content,
    parse_expr,
    expr_str,
    space_row,
    evaluate,
)
from topology_by_example.content_lean import _lit, _expr, hand_written_modules
from topology_by_example.conditional_lean import ConditionalProof, render_rules
from topology_by_example.recipe_validation import validate_unconditional_recipe


class SharedProof(ConditionalProof):
    """Emit each derived fact once, as a closed theorem reusable by other facts."""

    def __init__(self, content):
        super().__init__(content, ())
        self.declarations = []

    def prove(self, sid, pid):
        key = sid, pid
        if key in self.done:
            return self.done[key]
        outer = self.lines
        self.lines = ["classical"]
        result = super().prove(sid, pid)
        name = "fact" + str(len(self.declarations))
        value = space_row(self.c, sid).derivations[pid].value
        target = _lit(self.c, pid, value, self.c.spaces[sid].lean["type"])
        order_witness = (
            "  | exact ⟨inferInstance, inferInstance⟩\n"
            if pid in ("linearly-orderable", "complete-linearly-orderable")
            else ""
        )
        self.declarations.append(
            f"theorem {name} : {target} := by\n  first\n  | infer_instance\n"
            + order_witness
            + "  |\n"
            + "\n".join(
                "    " + line for block in self.lines for line in block.splitlines()
            )
            + "\n    exact "
            + result
        )
        self.done[key] = name
        self.lines = outer
        return name


def register_recipe(content, expression):
    """Add anonymous recipe nodes to this scratch Content only."""
    if isinstance(expression, str):
        return expression
    sid = expr_str(expression)
    if sid in content.spaces:
        return sid
    op, args = expression
    names = tuple(register_recipe(content, arg) for arg in args)
    typ = content.operators[op].lean
    if typ is None:
        raise ValueError(f"operator lacks a Lean type: {op}")
    for i, name in enumerate(names, 1):
        space = content.spaces[name]
        if space.lean is None:
            raise ValueError(f"space lacks a Lean type: {name}")
        typ = typ.replace("{arg" + str(i) + "}", "(" + space.lean["type"] + ")")
    content.spaces[sid] = Space(
        sid, sid, (), {}, op, names, (), {"type": typ}, "", Path("/tmp/study-witness")
    )
    return sid


def recipe_type(content, expression):
    """Expand the carrier type without registering scratch nodes."""
    if isinstance(expression, str):
        space = content.spaces[expression]
        if space.lean is None:
            raise ValueError(f"space lacks a Lean type: {expression}")
        return space.lean["type"]
    op, args = expression
    typ = content.operators[op].lean
    if typ is None:
        raise ValueError(f"operator lacks a Lean type: {op}")
    for i, arg in enumerate(args, 1):
        typ = typ.replace("{arg" + str(i) + "}", "(" + recipe_type(content, arg) + ")")
    return typ


def counting_declarations(witnesses, n):
    """Prove distinctness and a numerical lower bound without scanning all rows."""
    m = len(witnesses)
    lines = [
        f"def realisedRows : Set (Fin {n} → Bool) :=",
        "  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = r}",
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

    index_name = "_i" if m == 1 else "i"
    lines += [
        f"def witnessWord ({index_name} : Fin {m}) : Nat := {lookup([w for w, _ in words])}",
        f"def witnessRows (i : Fin {m}) (j : Fin {n}) : Bool := (witnessWord i).testBit j.val",
        f"theorem witnessWord_bounded : ∀ i, witnessWord i < 2 ^ {n} := by decide +kernel",
        "theorem witnessWord_strictMono : StrictMono witnessWord :=",
        "  Fin.strictMono_iff_lt_succ.mpr (by decide +kernel)",
        "theorem witnessRows_injective : Function.Injective witnessRows :=",
        "  TopologyByExample.Slices.Sparse.bitRows_injective witnessWord witnessWord_bounded witnessWord_strictMono.injective",
        "theorem witnessRows_realised : ∀ i, witnessRows i ∈ realisedRows := by",
        "  intro i",
        "  fin_cases i",
    ]
    lines += [f"  · exact existsRow{index}" for _, index in words]
    lines += [
        f"theorem lower_bound : {m} ≤ realisedRows.ncard :=",
        "  TopologyByExample.Slices.Sparse.le_ncard_of_witnesses realisedRows witnessRows witnessRows_injective witnessRows_realised",
        "assert_standard_axioms lower_bound",
    ]
    return lines


def render(content, inventory, *, include_rows=False):
    properties = inventory["properties"]
    if not properties or len(set(properties)) != len(properties):
        raise ValueError("study properties must be nonempty and distinct")
    if any(p not in content.properties for p in properties):
        raise ValueError("unknown study property")
    # Anonymous construction nodes and proof caches belong to this rendering only.
    content = replace(content, spaces=dict(content.spaces))
    prover = SharedProof(content)
    bodies, witnesses, seen = [], [], set()
    for row in inventory["rows"]:

        def proof_cost(recipe):
            expression = parse_expr(recipe)
            validate_unconditional_recipe(content, expression)
            return len(recipe_type(content, expression)), len(recipe), recipe

        recipes = sorted(row["verified_witnesses"], key=proof_cost)
        if not recipes:
            continue
        pattern = row["pattern"]
        if len(pattern) != len(properties) or set(pattern) - {"0", "1"}:
            raise ValueError("invalid witness pattern")
        if pattern in seen:
            raise ValueError("duplicate witness pattern")
        seen.add(pattern)
        # A failed suggestion aborts, rather than silently dropping a claimed witness.
        recipe = recipes[0]
        expression = parse_expr(recipe)
        validate_unconditional_recipe(content, expression)
        raw_row = evaluate(content, expression, ())
        if raw_row.contradictions:
            raise ValueError(f"contradictory witness recipe: {recipe}")
        for pid, bit in zip(properties, pattern):
            value = raw_row.derivations.get(pid)
            if value is None or value.status != "lean" or value.value != (bit == "1"):
                raise ValueError(f"inventory value is not verified: {recipe}/{pid}")
        recipe = expr_str(expression)
        sid = register_recipe(content, expression)
        current = space_row(content, sid)
        for pid, bit in zip(properties, pattern):
            value = current.derivations.get(pid)
            if value is None or value.status != "lean" or value.value != (bit == "1"):
                raise ValueError(f"inventory value is not verified: {recipe}/{pid}")
        names = [prover.prove(sid, pid) for pid in properties]
        terms = [
            _lit(content, pid, bit == "1", content.spaces[sid].lean["type"])
            for pid, bit in zip(properties, pattern)
        ]
        index = len(witnesses)
        conjunction = " ∧ ".join("(" + term + ")" for term in terms)
        proof = names[0] if len(names) == 1 else "⟨" + ", ".join(names) + "⟩"
        bodies += [
            f"-- {pattern}: {recipe}",
            f"theorem witness{index} : {conjunction} := {proof}",
            f"assert_standard_axioms witness{index}",
        ]
        if include_rows:
            typ = content.spaces[sid].lean["type"]
            word = sum((bit == "1") << i for i, bit in enumerate(pattern))
            encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
            bodies += [
                f"theorem realises{index} : studyRow ({typ}) = ({encoded}) := by",
                "  classical",
                "  funext i",
                "  fin_cases i",
            ]
            for pid, bit, name in zip(properties, pattern, names):
                value = "true" if bit == "1" else "false"
                simp_lemma = (
                    "decide_eq_true_eq" if bit == "1" else "decide_eq_false_iff_not"
                )
                bodies += [
                    f"  · change decide ({_expr(content, pid, typ)}) = {value}",
                    f"    simpa only [{simp_lemma}] using {name}",
                ]
            bodies += [
                f"theorem existsRow{index} : ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = ({encoded}) :=",
                f"  ⟨({typ}), inferInstance, realises{index}⟩",
                f"assert_standard_axioms existsRow{index}",
            ]
        witnesses.append(dict(pattern=pattern, recipe=recipe))
    header = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Slices.SparseBounds
"""
    header += "\n".join("import " + m for m in hand_written_modules())
    header += """
/-!
Generated proofs of the signed study properties for explicit witness spaces.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
set_option maxHeartbeats 0
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
-- Direct instances can make the reconstructed fallback unnecessary.
set_option linter.unreachableTactic false
set_option Elab.async false
namespace StudyWitnessCertificate
"""
    if include_rows:

        def balanced(values, offset=0):
            if len(values) == 1:
                return values[0]
            half = len(values) // 2
            return (
                f"(if i.val < {offset + half} then {balanced(values[:half], offset)} "
                f"else {balanced(values[half:], offset + half)})"
            )

        header += "universe u\n"
        header += f"def studyProperty (X : Type u) [TopologicalSpace X] (i : Fin {len(properties)}) : Prop := "
        header += (
            balanced([f"({_expr(content, pid, 'X')})" for pid in properties]) + "\n"
        )
        header += f"noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin {len(properties)} → Bool := "
        header += "fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)\n"
    if include_rows:
        bodies += counting_declarations(witnesses, len(properties))
    source = header + "\n".join(
        render_rules(content, prover.rules) + prover.declarations + bodies
    )
    return source + "\nend StudyWitnessCertificate\n", witnesses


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
