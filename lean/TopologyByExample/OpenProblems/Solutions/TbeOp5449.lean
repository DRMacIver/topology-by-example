/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# TBE-OP-5449: nowhere locally compact, weakly infinite-dimensional, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232`
using `(ℝ × ℝ) × (ℕ → ℕ)`. Baire space `ℕ → ℕ` is zero-dimensional and nowhere locally compact,
while `ℝ × ℝ` is countable-dimensional and contains `I × I` as a closed subspace (hence not of
dimension ≤ 1). Their product is countable-dimensional (hence weakly infinite-dimensional),
nowhere locally compact, Polish, and not of dimension ≤ 1.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5449

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_nat : ¬CompactSpace ℕ := fun _ ↦ by
  obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
    (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ Set.mem_iUnion.2 ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (Set.mem_univ m)
  simp only [Set.mem_iUnion, Set.mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
  exact hm hmem

private theorem realSq_not_dimAtMostOne : ¬DimAtMostOneSpace (ℝ × ℝ) := fun ⟨h⟩ ↦ by
  have hemb : Topology.IsClosedEmbedding
      (fun p : unitInterval × unitInterval ↦ ((p.1 : ℝ), (p.2 : ℝ))) :=
    isClosed_Icc.isClosedEmbedding_subtypeVal.prodMap isClosed_Icc.isClosedEmbedding_subtypeVal
  exact not_dimAtMostOneSpace_unitInterval_sq
    ⟨Sweep30F2Toolkit.coveringDimLe_of_isClosedEmbedding hemb h⟩

/-- TBE-OP-5449: `(ℝ × ℝ) × (ℕ → ℕ)` is a nowhere locally compact, weakly infinite-dimensional
Polish space not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232 :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℕ) := piNat_nowhereLocallyCompact not_compact_nat
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have _ : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  have _ : CountableDimensionalSpace ((ℝ × ℝ) × (ℕ → ℕ)) := prod_countableDimensional
  exact ⟨(ℝ × ℝ) × (ℕ → ℕ), inferInstance, inferInstance,
    prod_not_dimAtMostOne_of_left realSq_not_dimAtMostOne,
    prod_nowhereLocallyCompact_of_right, inferInstance,
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5449
