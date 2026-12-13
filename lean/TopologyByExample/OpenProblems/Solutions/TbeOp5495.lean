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
# TBE-OP-5495: punctiform, countable dispersion set, not totally separated, not countable-dim Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99`
using `CompleteErdosInfinity ⊕ RSWSpace`. Both summands are punctiform Polish spaces with countable
dispersion sets; `CompleteErdosInfinity` is nontrivial connected (hence not totally separated), and
`RSWSpace` is not countable-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5495

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.RSWPol

private theorem erdosInf_not_totallySeparated :
    ¬TotallySeparatedSpace CompleteErdosInfinity := fun _ ↦ by
  have htd : TotallyDisconnectedSpace CompleteErdosInfinity := inferInstance
  have hsub := htd.isTotallyDisconnected_univ Set.univ (Set.subset_univ _) isPreconnected_univ
  exact CompleteErdosInfinity.ofErdos_ne_point 0 (hsub (Set.mem_univ _) (Set.mem_univ _))

/-- TBE-OP-5495: `CompleteErdosInfinity ⊕ RSWSpace` is a punctiform, not totally separated, not
countable-dimensional Polish space with a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 :=
  by
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : TopologicalSpace.SeparableSpace RSWSpace := rswSpace_separable
  have _ : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  have _ : PunctiformSpace RSWSpace := rswSpace_punctiform
  have hcdsE : HasCountableDispersionSet CompleteErdosInfinity :=
    ⟨{CompleteErdosInfinity.point}, Set.countable_singleton _,
      CompleteErdosInfinity.isTotallyDisconnected_compl_point⟩
  refine ⟨CompleteErdosInfinity ⊕ RSWSpace, inferInstance, inferInstance, ?_,
    sum_hasCountableDispersionSet_iff.2 ⟨hcdsE, rswSpace_hasCountableDispersionSet⟩,
    sum_punctiform_iff.2 ⟨inferInstance, inferInstance⟩, inferInstance,
    not_totallySeparated_sum_left erdosInf_not_totallySeparated⟩
  rw [sum_countableDimensional_iff]
  exact fun h ↦ rswSpace_not_countableDimensional h.2

end TopologyByExample.OpenProblems.Solutions.TbeOp5495
