/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Spaces.SparseTwin008
import Mathlib.Tactic.TypeStar

/-!
# Superconnectedness in arithmetic progression topologies

One common multiple of the moduli gives a simultaneous closure point
for any finite collection of basic progressions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ArithProgSpace

/-- Both the Kirch and the Golomb spaces are superconnected. -/
theorem superconnected {M : ModulusSet} : SuperconnectedSpace (ArithProgSpace M) := by
  constructor
  intro S hs _ ho
  have := hs.to_subtype
  let := Fintype.ofFinite S
  choose x hx using fun U : S ↦ (ho U U.property).2
  choose a ha _ hsub using fun U : S ↦ (ho U U.property).1 (x U) (hx U)
  have hp : 0 < ∏ U, a U := Finset.prod_pos fun U _ ↦ M.pos (ha U)
  refine ⟨mk (∏ U, a U) hp, fun U hu ↦ ?_⟩
  let i : S := ⟨U, hu⟩
  exact closure_mono (hsub i) (mem_closure_prog_of_dvd (M.pos (ha i)) (x i)
    (Finset.dvd_prod_of_mem a (Finset.mem_univ i)))

end TopologyByExample.ArithProgSpace
