/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.PseudoArc

/-!
# TBE-OP-5458: nowhere locally compact, not punctiform, totally path-disconnected Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x107TotallyPathDisconnectedAndNotPunctiformAndNowhereLH466978`
using `(ℕ → ℕ) × PseudoArcConstruction.Space`. Baire space `ℕ → ℕ` is nowhere locally compact and
totally path-disconnected, while the pseudo-arc is a nontrivial compact connected totally
path-disconnected Polish space (hence not punctiform).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5458

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem pseudoArc_not_punctiform : ¬PunctiformSpace PseudoArcConstruction.Space := by
  intro ⟨h⟩
  have hsub : (Set.univ : Set PseudoArcConstruction.Space).Subsingleton :=
    h Set.univ isCompact_univ isPreconnected_univ
  obtain ⟨x, y, hxy⟩ := (inferInstance : Nontrivial PseudoArcConstruction.Space)
  exact hxy (hsub (Set.mem_univ x) (Set.mem_univ y))

private theorem not_compact_nat : ¬CompactSpace ℕ := fun _ ↦ by
  obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
    (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ Set.mem_iUnion.2 ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (Set.mem_univ m)
  simp only [Set.mem_iUnion, Set.mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
  exact hm hmem

/-- TBE-OP-5458: `(ℕ → ℕ) × PseudoArcConstruction.Space` is a nowhere locally compact, totally
path-disconnected, non-punctiform Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x107TotallyPathDisconnectedAndNotPunctiformAndNowhereLH466978 :=
  by
  have _ : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
    PseudoArcConstruction.totallyPathDisconnectedSpace
  have _ : NowhereLocallyCompactSpace (ℕ → ℕ) := piNat_nowhereLocallyCompact not_compact_nat
  exact ⟨(ℕ → ℕ) × PseudoArcConstruction.Space, inferInstance, inferInstance,
    prod_nowhereLocallyCompact_of_left, prod_not_punctiform_of_right pseudoArc_not_punctiform,
    inferInstance, totallyPathDisconnected_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5458
