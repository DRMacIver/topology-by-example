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
# TBE-OP-5460: disconnected, `σ`-compact, totally path-disconnected, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x109NotConnectedAndTotallyPathDisconnectedAndSigmaCompH8DB798`
using `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit`. It is compact (hence `σ`-compact), disconnected,
totally path-disconnected, Polish, and not weakly infinite-dimensional (hence not of dimension ≤ 1).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5460

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem piNat_pseudoArc_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) := by
  refine ⟨fun x y h ↦ funext fun n ↦ ?_⟩
  have _ := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.eq_of_joined (x n) (y n) (h.map (continuous_apply n))

private theorem not_preconnected_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := fun h ↦ by
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hcl : IsClopen (Set.range (Sum.inl : X → X ⊕ Y)) :=
    ⟨isClosed_range_inl, isOpen_range_inl⟩
  rcases isClopen_iff.1 hcl with hemp | huniv
  · exact (Set.range_nonempty Sum.inl).ne_empty hemp
  · have hy : Sum.inr y ∈ Set.range (Sum.inl : X → X ⊕ Y) := by
      rw [huniv]; exact Set.mem_univ _
    rcases hy with ⟨z, hz⟩
    exact Sum.inl_ne_inr hz

/-- TBE-OP-5460: `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit` is a disconnected, `σ`-compact,
totally path-disconnected Polish space not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x109NotConnectedAndTotallyPathDisconnectedAndSigmaCompH8DB798 :=
  by
  have _ : TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) :=
    piNat_pseudoArc_totallyPathDisconnected
  refine ⟨(ℕ → PseudoArcConstruction.Space) ⊕ PUnit, inferInstance, inferInstance,
    not_preconnected_sum, ?_, inferInstance, inferInstance, totallyPathDisconnected_sum⟩
  rw [sum_dimAtMostOne_iff]
  intro h
  have _ : DimAtMostOneSpace (ℕ → PseudoArcConstruction.Space) := h.1
  have _ : FiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    dimAtMostOne_finiteDimensional
  have _ : CountableDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
    inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5460
