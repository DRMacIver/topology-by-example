/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.CombSpace

/-!
# TBE-OP-5497: contractible, countable-dim, not FPP, not locally connected Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455`
using `ℝ × CombSpace`. Both factors are contractible countable-dimensional Polish spaces; `ℝ` lacks
the fixed-point property and `CombSpace` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5497

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5497: `ℝ × CombSpace` is a contractible, countable-dimensional, not locally connected
Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455 :=
  by
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have _ : CountableDimensionalSpace CombSpace :=
    countableDimensional_of_isEmbedding Topology.IsEmbedding.subtypeVal
  have _ : ContractibleSpace ℝ := realLine_contractible
  exact ⟨ℝ × CombSpace, inferInstance, inferInstance,
    prod_contractible_iff.2 ⟨inferInstance, inferInstance⟩,
    prod_countableDimensional, prod_not_fixedPointProperty_of_left realLine_not_fixedPointProperty,
    not_locallyConnected_prod_right CombSpace.not_locallyConnectedSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5497
