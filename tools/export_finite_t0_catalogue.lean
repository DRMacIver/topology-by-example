/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Wip.FiniteT0Catalogue

/-!
# Export concrete finite T₀ witnesses

From `lean/`, run `lake env lean --run ../tools/export_finite_t0_catalogue.lean`
to list the profiles, coordinate vectors and names of the corresponding Lean
declarations as JSON lines. The explicit flag `--profiles` does the same.
Supply a decimal profile word to include its principal down-sets, or pass
`--sizes WORD ...` to compute just the sizes of the requested witnesses.
The option `--all-sizes` enumerates every model and can require substantial memory.

Bit position `i` in a profile word refers to coordinate `i`. Character `i` of
string `j` in `down` is one if point `i`
lies below point `j`. Labels start at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open TopologyByExample.FinitePoset Lean

/-- Resolve a word before evaluating its construction. -/
def withModel (arg : String) (f : (w : Nat) → Certified w → IO Unit) : IO Unit := do
  let some w := arg.toNat? | throw (IO.userError "Expected a decimal profile word")
  let some ⟨v, c⟩ := Catalogue.models.find? (fun e ↦ e.1 == w)
    | throw (IO.userError s!"No concrete model for {w} in this catalogue")
  f v (c ())

/-- Emit the verified profile index and the length of the point enumeration. -/
def printSize (w : Nat) (c : Certified w) : IO Unit :=
  IO.println (Json.mkObj [("word", toJson w), ("size", toJson c.model.size)]).compress

/-- Export only the requested order, so listing sizes never builds large matrices. -/
def main (args : List String) : IO Unit := do
  match args with
  | ["--all-sizes"] =>
    for ⟨w, c⟩ in Catalogue.models do printSize w (c ())
  | [] | ["--profiles"] =>
    for ⟨w, _⟩ in Catalogue.models do
      let bits := String.ofList (List.ofFn fun i ↦ if wordRow32 w i then '1' else '0')
      let name := s!"TopologyByExample.FinitePoset.Catalogue.row{w}"
      IO.println (Json.mkObj [("word", toJson w), ("bits", toJson bits),
        ("declaration", toJson name)]).compress
  | "--sizes" :: words =>
    if words.isEmpty then throw (IO.userError "Expected one or more decimal profile words")
    for word in words do withModel word printSize
  | [arg] => withModel arg fun w c ↦ do
    let m := c.model
    let down := List.ofFn fun j ↦
      String.ofList ((m.down j).map fun b ↦ if b then '1' else '0')
    IO.println (Json.mkObj [("word", toJson w), ("size", toJson m.size),
      ("down", toJson down)]).compress
  | _ => throw (IO.userError "Use --sizes for multiple profile words")
