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
# TBE-OP-5162: a Lindelöf, locally path connected $T_1$ space, not completely normal or separable

We prove that some $T_1$ space is Lindelöf and locally path connected but neither completely normal
nor separable. The witness is the product of the compact uncountable star `CompactUncountableStar`
(compact, Hausdorff, locally arc connected, and not separable since it fails the countable chain
condition) with the cofinite topology on `ℝ` (compact, $T_1$, locally path connected, and not
normal). The product of two compact spaces is compact, local path connectedness and $T_1$ pass to
the product, complete normality of the product would pass to its factor the cofinite line, and a
dense countable set would project to one in the star. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5162

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5162 holds: the product of the compact uncountable star with the cofinite topology on `ℝ`
is a Lindelöf, locally path connected $T_1$ space that is neither completely normal nor
separable. -/
theorem proved :
    OtherPropertiesRowMUA5x015T1AndNotCompletelyNormalAndLocallyPathConnectedHFA0ED8 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  have := CofiniteReal.locallyPathConnectedSpace
  exact ⟨CompactUncountableStar × CofiniteTopology ℝ, inferInstance, fun h ↦
    cofiniteReal_not_normalSpace
      (completelyNormalSpace_of_completelyNormalSpace_prod_right
        (X := CompactUncountableStar)).toNormalSpace,
    inferInstance, inferInstance, fun h ↦ compactUncountableStar_not_separableSpace
      (separableSpace_of_prod_left (Y := CofiniteTopology ℝ)), inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5162
