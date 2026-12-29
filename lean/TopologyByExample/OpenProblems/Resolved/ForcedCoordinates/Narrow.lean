/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Action
public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Group
import Mathlib.Tactic

/-!
# The countable actions of the constructed group

The shifts and the independent permutations are detected by two
families of countable actions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

/-- Action on the bundle of three-point fibers. -/
def move (i : OmegaOne) : G →* Equiv.Perm (Z i) where
  toFun g := g.1.val i
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Independent action on the three labels. -/
def flag (i : OmegaOne) : G →* S where
  toFun g := g.2 i
  map_one' := rfl
  map_mul' _ _ := rfl

theorem admits : ∃ t : TopologicalSpace G, @IsOmegaNarrowGroup G _ t ∧ @T2Space G t := by
  let Y : OmegaOne ⊕ OmegaOne → Type := Sum.elim Z (fun _ ↦ Fin 3)
  let q : ∀ i, G →* Equiv.Perm (Y i) := fun i ↦
    match i with
    | .inl j => move j
    | .inr j => flag j
  have : ∀ i, Countable (Y i) := by
    rintro (i | i)
    · have := countable_D i
      exact inferInstanceAs (Countable (D i × Fin 3))
    exact inferInstanceAs (Countable (Fin 3))
  refine Action.narrow q fun g h ↦ Prod.ext (Subtype.ext ?_) ?_
  · exact funext fun i ↦ Equiv.ext fun z ↦ h (.inl i) z
  exact funext fun i ↦ Equiv.ext fun z ↦ h (.inr i) z

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
