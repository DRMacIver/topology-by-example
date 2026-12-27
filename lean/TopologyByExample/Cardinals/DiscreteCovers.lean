/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Cardinals.SparseTwin002
import Mathlib.Tactic.TypeStar

/-!
# Cardinality, spread and extent for countable discrete covers

Counting each of the discrete layers bounds the size of the space
by spread, and by extent if the layers are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals
universe u

variable (X : Type u) [TopologicalSpace X]

/-- A σ-discrete space has cardinality bounded by its spread. -/
theorem card_le_spread_of_sigmaDiscrete [SigmaDiscreteSpace X] : card X ≤ spread X := by
  obtain ⟨D, hc, hd⟩ := SigmaDiscreteSpace.out (X := X)
  apply (card_le_iff (aleph0_le_spread X)).mpr
  simpa only [hc, mk_univ] using mk_iUnion_nat_le_of_bounds (s := D)
    (aleph0_le_spread X) (fun n ↦ mk_le_spread (hd n))

/-- A σ-closed-discrete space has cardinality bounded by its extent. -/
theorem card_le_extent_of_sigmaClosedDiscrete [SigmaClosedDiscreteSpace X] :
    card X ≤ extent X := by
  obtain ⟨D, hc, hd⟩ := SigmaClosedDiscreteSpace.out (X := X)
  apply (card_le_iff (aleph0_le_extent X)).mpr
  simpa only [hc, mk_univ] using mk_iUnion_nat_le_of_bounds (s := D)
    (aleph0_le_extent X) (fun n ↦ mk_le_extent (hd n).1 (hd n).2)

end TopologyByExample.Cardinals
