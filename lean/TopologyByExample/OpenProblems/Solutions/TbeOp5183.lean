/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Operators.ProductTransfers

/-!
# TBE-OP-5183: a first countable regular space, neither completely regular nor separable

We prove that some space is first countable and regular but neither completely regular nor
separable. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew` (first countable, regular, not completely regular) with the
Alexandroff duplicate of the Cantor set (compact Hausdorff, first countable, and not separable since
it fails the countable chain condition). First countability and regularity pass to the product,
while complete regularity and separability of the product would pass to the factors. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5183

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5183 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with the
Alexandroff duplicate of the Cantor set is first countable and regular but neither completely
regular nor separable. -/
theorem proved :
    OtherPropertiesRowMUA4x043RegularAndNotCompletelyRegularAndFirstCountableHE41737 := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  have := deletedRatNiemytzkiCorkscrew_firstCountable
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  exact ⟨DeletedRatNiemytzkiCorkscrew × AlexandroffDuplicateCantor.Space, inferInstance,
    fun h ↦ deletedRatNiemytzkiCorkscrew_not_completelyRegular
      (completelyRegularSpace_prod_iff.1 h).1, inferInstance, inferInstance,
    fun h ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_right (X := DeletedRatNiemytzkiCorkscrew))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5183
