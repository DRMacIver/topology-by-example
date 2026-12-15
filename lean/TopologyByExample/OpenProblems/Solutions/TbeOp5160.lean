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
# TBE-OP-5160: a Lindelöf, locally path connected $T_1$ space, not separable or sequentially compact

We prove that some $T_1$ space is Lindelöf and locally path connected but neither separable nor
sequentially compact. The witness is the product of the compact uncountable star
`CompactUncountableStar` (compact, Hausdorff, locally arc connected, and not separable since it
fails the countable chain condition) with `ℝ`. The product of a compact space and a Lindelöf space
is Lindelöf, local path connectedness and $T_1$ pass to the product, a dense countable set would
project to one in the star, and sequential compactness of the product would make its image `ℝ`
sequentially compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5160

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5160 holds: the product of the compact uncountable star with `ℝ` is a Lindelöf, locally
path connected $T_1$ space that is neither separable nor sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA5x013T1AndLocallyPathConnectedAndNotSeparableAndLindH0E7556 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  exact ⟨CompactUncountableStar × ℝ, inferInstance, inferInstance, inferInstance,
    fun h ↦ compactUncountableStar_not_separableSpace (separableSpace_of_prod_left (Y := ℝ)),
    not_seqCompactSpace_prod_real, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5160
