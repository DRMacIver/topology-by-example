/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# TBE-OP-5444: locally compact, totally path-disconnected, not FPP, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E`
using `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit`. The countable power of the pseudo-arc is a
compact strongly infinite-dimensional totally path-disconnected Polish space; adding an isolated
point breaks the fixed-point property while preserving compactness and total path-disconnectedness.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5444

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem piNat_pseudoArc_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) := by
  refine ⟨fun x y h ↦ funext fun n ↦ ?_⟩
  have _ := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.eq_of_joined (x n) (y n) (h.map (continuous_apply n))

private theorem piNat_pseudoArc_not_dimAtMostOne :
    ¬DimAtMostOneSpace (ℕ → PseudoArcConstruction.Space) := fun _ ↦ by
  have _ : FiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    dimAtMostOne_finiteDimensional
  have _ : CountableDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
    inferInstance

/-- TBE-OP-5444: `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit` is a locally compact, totally
path-disconnected Polish space without the fixed-point property and not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E :=
  by
  have _ : TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) :=
    piNat_pseudoArc_totallyPathDisconnected
  refine ⟨(ℕ → PseudoArcConstruction.Space) ⊕ PUnit, inferInstance, inferInstance, ?_,
    not_fixedPointProperty_sum, inferInstance, inferInstance, totallyPathDisconnected_sum⟩
  rw [sum_dimAtMostOne_iff]
  exact fun h ↦ piNat_pseudoArc_not_dimAtMostOne h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5444
