/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Wip.FiniteT0Catalogue

/-!
# Export concrete finite T₀ witnesses

From `lean/`, run `lake env lean --run ../tools/export_finite_t0_catalogue.lean`
to list profiles and cardinalities as JSON lines. Supply a decimal profile word
to include its principal down-sets. Bit position `i` in a profile word refers
to coordinate `i`. Character `i` of string `j` in `down` is one if point `i`
lies below point `j`. Labels start at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologyByExample.FinitePoset Lean

/-- Export only the requested order, so listing sizes never builds large matrices. -/
def main (args : List String) : IO Unit := do
  match args with
  | [] =>
    for ⟨w, c⟩ in Catalogue.models do
      IO.println (Json.mkObj [("word", toJson w), ("size", toJson c.model.size)]).compress
  | [arg] =>
    let some w := arg.toNat? | throw (IO.userError "Expected a decimal profile word")
    let some ⟨_, c⟩ := Catalogue.models.find? (fun e ↦ e.1 == w)
      | throw (IO.userError s!"No concrete model for {w} in this catalogue")
    let m := c.model
    let down := List.ofFn fun j ↦
      String.ofList ((m.down j).map fun b ↦ if b then '1' else '0')
    IO.println (Json.mkObj [("word", toJson w), ("size", toJson m.size),
      ("down", toJson down)]).compress
  | _ => throw (IO.userError "Expected at most one profile word")
