"""Reconstruct unconditional study witnesses as Lean proofs with shared lemmas.

Inventory entries are suggestions: each selected recipe and property value is rechecked
against current canonical content before emitting a proof. Run the output in Lean
before treating it as certified. This tool does not classify unwitnessed rows.
"""

from __future__ import annotations

import argparse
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
from topology_by_example.content_lean import _lit, hand_written_modules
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
        self.declarations.append(
            f"theorem {name} : {target} := by\n"
            + "\n".join("  " + line for line in self.lines)
            + "\n  exact "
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


def render(content, inventory):
    properties = inventory["properties"]
    if not properties or len(set(properties)) != len(properties):
        raise ValueError("study properties must be nonempty and distinct")
    if any(p not in content.properties for p in properties):
        raise ValueError("unknown study property")
    prover = SharedProof(content)
    bodies, witnesses, seen = [], [], set()
    for row in inventory["rows"]:
        recipes = sorted(row["verified_witnesses"], key=lambda r: (len(r), r))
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
        witnesses.append(dict(pattern=pattern, recipe=recipe))
    header = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import TopologyByExample.Crosswalk.AssertDecl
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
set_option Elab.async false
namespace StudyWitnessCertificate
"""
    source = header + "\n".join(
        render_rules(content, prover.rules) + prover.declarations + bodies
    )
    return source + "\nend StudyWitnessCertificate\n", witnesses


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--inventory", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--manifest", type=Path)
    args = parser.parse_args()
    source, witnesses = render(load_content(), json.loads(args.inventory.read_text()))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(source)
    if args.manifest:
        args.manifest.parent.mkdir(parents=True, exist_ok=True)
        args.manifest.write_text(json.dumps(witnesses, indent=2) + "\n")
    print(f"Generated {len(witnesses)} witness proofs; Lean checking still required.")


if __name__ == "__main__":
    main()
