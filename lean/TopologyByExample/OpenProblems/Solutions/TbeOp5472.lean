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
# TBE-OP-5472: `σ`-compact, totally path-disconnected, not FPP, not finite-dim Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16`
using `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit`. It is compact (hence `σ`-compact), totally
path-disconnected, Polish, lacks the fixed-point property, and is not finite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5472

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem piNat_pseudoArc_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) := by
  refine ⟨fun x y h ↦ funext fun n ↦ ?_⟩
  have _ := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.eq_of_joined (x n) (y n) (h.map (continuous_apply n))

/-- TBE-OP-5472: `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit` is a `σ`-compact, totally
path-disconnected, infinite-dimensional Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16 :=
  by
  have _ : TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) :=
    piNat_pseudoArc_totallyPathDisconnected
  refine ⟨(ℕ → PseudoArcConstruction.Space) ⊕ PUnit, inferInstance, inferInstance, ?_,
    not_fixedPointProperty_sum, inferInstance, inferInstance, totallyPathDisconnected_sum⟩
  rw [sum_finiteDimensional_iff]
  intro h
  have _ : FiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) := h.1
  have _ : CountableDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
    inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5472
