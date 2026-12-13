/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.RSWPol

/-!
# TBE-OP-5488: totally path-disconnected, not TD, not finite-dim, countable dispersion set Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06`
using `CompleteErdosInfinity ⊕ RSWSpace`. Both summands are totally path-disconnected Polish spaces
with countable dispersion sets; `CompleteErdosInfinity` is nontrivial connected (not totally
disconnected), while `RSWSpace` is strongly infinite-dimensional (not finite-dimensional).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5488

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.RSWPol

private theorem erdosInf_totallyPathDisconnected :
    TotallyPathDisconnectedSpace CompleteErdosInfinity := by
  have hp : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hsub := hp.out (Set.range γ) (isCompact_range γ.continuous)
    (isPreconnected_range γ.continuous)
  exact hsub ⟨0, γ.source⟩ ⟨1, γ.target⟩

private theorem erdosInf_not_totallyDisconnected :
    ¬TotallyDisconnectedSpace CompleteErdosInfinity := fun h ↦ by
  have hsub := h.isTotallyDisconnected_univ Set.univ (Set.subset_univ _) isPreconnected_univ
  exact CompleteErdosInfinity.ofErdos_ne_point 0 (hsub (Set.mem_univ _) (Set.mem_univ _))

/-- TBE-OP-5488: `CompleteErdosInfinity ⊕ RSWSpace` is a totally path-disconnected, not totally
disconnected, infinite-dimensional Polish space with a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 :=
  by
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : TopologicalSpace.SeparableSpace RSWSpace := rswSpace_separable
  have _ : TotallyPathDisconnectedSpace CompleteErdosInfinity := erdosInf_totallyPathDisconnected
  have _ : TotallyPathDisconnectedSpace RSWSpace := rswSpace_totallyPathDisconnected
  have hcdsE : HasCountableDispersionSet CompleteErdosInfinity :=
    ⟨{CompleteErdosInfinity.point}, Set.countable_singleton _,
      CompleteErdosInfinity.isTotallyDisconnected_compl_point⟩
  refine ⟨CompleteErdosInfinity ⊕ RSWSpace, inferInstance, inferInstance, ?_,
    sum_hasCountableDispersionSet_iff.2 ⟨hcdsE, rswSpace_hasCountableDispersionSet⟩,
    inferInstance, not_totallyDisconnected_sum_left erdosInf_not_totallyDisconnected,
    totallyPathDisconnected_sum⟩
  rw [sum_finiteDimensional_iff]
  exact fun h ↦ rswSpace_not_finiteDimensional h.2

end TopologyByExample.OpenProblems.Solutions.TbeOp5488
