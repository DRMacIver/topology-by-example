/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# TBE-OP-5501: totally separated, nowhere locally compact, not bihomogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB`
using `(ℕ → ℕ) ⊕ CompleteErdos`. Both summands are totally separated nowhere locally compact Polish
spaces; since `ℕ → ℕ` is zero-dimensional and `CompleteErdos` is not, their disjoint union is not
homogeneous (hence not bihomogeneous).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5501

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_nat : ¬CompactSpace ℕ := fun _ ↦ by
  obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
    (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ Set.mem_iUnion.2 ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (Set.mem_univ m)
  simp only [Set.mem_iUnion, Set.mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
  exact hm hmem

/-- TBE-OP-5501: `(ℕ → ℕ) ⊕ CompleteErdos` is a totally separated, nowhere locally compact,
non-bihomogeneous Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℕ) := piNat_nowhereLocallyCompact not_compact_nat
  have _ : NowhereLocallyCompactSpace CompleteErdos := completeErdos_nowhereLocallyCompact
  have _ : Nonempty CompleteErdos := ⟨⟨0, fun _ ↦ by simp [CompleteErdos.coordinates]⟩⟩
  have hnb : ¬BihomogeneousSpace ((ℕ → ℕ) ⊕ CompleteErdos) := fun h ↦
    not_homogeneous_sum_zeroDim_notZeroDim CompleteErdos.not_zeroDimensionalSpace
      ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  exact ⟨(ℕ → ℕ) ⊕ CompleteErdos, inferInstance, hnb, inferInstance,
    sum_nowhereLocallyCompact_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance, totallySeparated_sum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5501
