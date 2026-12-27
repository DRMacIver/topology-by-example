/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# A strict unit on a linearly ordered refinement

The minimum of two distinct points is locally a projection, and at
a tie the projections coincide. The same rule is therefore continuous
after countable deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

/-- The usual minimum remains continuous after countable deletions.
A last point supplies its strict unit. -/
theorem min_unit {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderClosedTopology X]
    [OrderTop X] : AdmitsHSpaceStructure (CountableDeletion X) := by
  let : MulOneClass (CountableDeletion X) :=
    { one := mk ⊤
      mul := fun x y ↦ if out x ≤ out y then x else y
      one_mul := fun x ↦ by
        change (if (⊤ : X) ≤ out x then mk ⊤ else x) = x
        split
        · rename_i h
          exact bijective_out.1 (le_antisymm h le_top)
        exact rfl
      mul_one := fun _ ↦ ite_eq_left le_top }
  have h : ∀ p ∈ frontier {p : CountableDeletion X × CountableDeletion X |
      out p.1 ≤ out p.2}, p.1 = p.2 := by
    intro p hp
    exact bijective_out.1 (frontier_le_subset_eq
      (continuousOut.comp continuous_fst) (continuousOut.comp continuous_snd) hp)
  let : ContinuousMul (CountableDeletion X) := ⟨Continuous.if h continuous_fst continuous_snd⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace _⟩⟩

end TopologyByExample.CountableDeletion
