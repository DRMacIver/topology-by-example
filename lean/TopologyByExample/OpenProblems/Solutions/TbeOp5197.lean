/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# TBE-OP-5197: a Lindelöf, locally path connected Hausdorff space, not compact or separable

We prove that some Hausdorff space is Lindelöf and locally path connected but neither compact nor
separable. The witness is the product of the compact uncountable star `CompactUncountableStar`
(compact, Hausdorff, locally arc connected, and not separable since it fails the countable chain
condition) with `ℝ`. The product of a compact space and a Lindelöf space is Lindelöf, local path
connectedness and the Hausdorff property pass to the product, a dense countable set would project to
one in the star, and compactness of the product would make its image `ℝ` compact. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5197

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5197 holds: the product of the compact uncountable star with `ℝ` is a Lindelöf, locally
path connected Hausdorff space that is neither compact nor separable. -/
theorem proved :
    OtherPropertiesRowMUA5x060T2AndLocallyPathConnectedAndNotSeparableAndLindH3282F1 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  exact ⟨CompactUncountableStar × ℝ, inferInstance,
    not_compactSpace_prod (fun h ↦ noncompact_univ ℝ h.isCompact_univ), inferInstance,
    inferInstance,
    fun h ↦ compactUncountableStar_not_separableSpace (separableSpace_of_prod_left (Y := ℝ)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5197
