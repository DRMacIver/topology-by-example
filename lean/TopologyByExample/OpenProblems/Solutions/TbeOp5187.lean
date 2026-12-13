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
# TBE-OP-5187: a first countable, Lindelöf, totally disconnected space, not compact or separable

We prove that some totally disconnected space is first countable and Lindelöf but neither compact
nor separable. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the discrete space `ℕ`. The product of a compact space and a Lindelöf space is
Lindelöf; first countability and total disconnectedness pass to the product; a dense countable set
would project to one in the duplicate; and compactness of the product would make its image `ℕ`
compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5187

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5187 holds: the product of the Alexandroff duplicate of the Cantor set with `ℕ` is first
countable, Lindelöf and totally disconnected but neither compact nor separable. -/
theorem proved :
    OtherPropertiesRowMUA5x048TotallyDisconnectedAndFirstCountableAndNotSeparH0EDA18 := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × ℕ, inferInstance,
    not_compactSpace_prod (fun h ↦ noncompact_univ ℕ h.isCompact_univ), inferInstance,
    inferInstance, fun h ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := ℕ)), inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5187
