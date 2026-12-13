/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# TBE-OP-5485: connected, not contractible, not countable-dim, nowhere locally compact Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540`
using `Circle × (ℕ → ℝ)`. Both factors are connected Polish spaces; `Circle` is non-contractible,
while `ℕ → ℝ` is nowhere locally compact and not weakly infinite-dimensional (hence not
countable-dimensional).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5485

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

private theorem piNat_real_not_countableDimensional : ¬CountableDimensionalSpace (ℕ → ℝ) :=
  fun _ ↦ piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
    real_not_totallyPathDisconnected
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5485: `Circle × (ℕ → ℝ)` is a connected, non-contractible, not countable-dimensional,
nowhere locally compact Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have hnc : ¬ContractibleSpace (Circle × (ℕ → ℝ)) := fun h ↦
    circle_not_contractible (prod_contractible_iff.1 h).1
  exact ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance, hnc,
    prod_not_countableDimensional_of_right piNat_real_not_countableDimensional,
    prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5485
