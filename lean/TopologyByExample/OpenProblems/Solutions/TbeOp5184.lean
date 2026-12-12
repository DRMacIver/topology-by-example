/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Operators.ProductTransfers

/-!
# TBE-OP-5184: a regular separable space, neither completely regular nor first countable

We prove that some space is regular and separable but neither completely regular nor first
countable. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew` (regular, separable, not completely regular) with the sequential fan
(countable, zero-dimensional, not first countable). Regularity and separability pass to the product,
while complete regularity and first countability of the product would pass to the factors. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5184

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5184 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with the
sequential fan is regular and separable but neither completely regular nor first countable. -/
theorem proved :
    OtherPropertiesRowMUA4x044RegularAndNotCompletelyRegularAndNotFirstCountaH78AA18 := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  have : Nonempty SequentialFan := ⟨(none : Option (ℕ × ℕ))⟩
  exact ⟨DeletedRatNiemytzkiCorkscrew × SequentialFan, inferInstance,
    fun h ↦ deletedRatNiemytzkiCorkscrew_not_completelyRegular
      (completelyRegularSpace_prod_iff.1 h).1,
    fun h ↦ SequentialFan.not_firstCountableTopology
      (firstCountableTopology_of_prod_right (X := DeletedRatNiemytzkiCorkscrew)),
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5184
