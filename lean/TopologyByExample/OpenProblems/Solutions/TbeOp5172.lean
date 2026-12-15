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
# TBE-OP-5172: a Lindelöf, locally path connected regular space, not separable or $T_0$

We prove that some space is Lindelöf, locally path connected and regular but neither separable nor
$T_0$. The witness is the product of the compact uncountable star `CompactUncountableStar` (compact,
Hausdorff, locally arc connected, and not separable since it fails the countable chain condition)
with the two-point indiscrete space. The product is compact, local path connectedness and regularity
pass to the product, a dense countable set would project to one in the star, and the two points over
a point of the star are topologically indistinguishable. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5172

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5172 holds: the product of the compact uncountable star with the two-point indiscrete
space is Lindelöf, locally path connected and regular but neither separable nor $T_0$. -/
theorem proved :
    OtherPropertiesRowMUA5x028NotT0AndRegularAndLocallyPathConnectedAndNotSepH81D864 := by
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.nonempty
  have := CompactUncountableStar.t2Space
  exact ⟨CompactUncountableStar × IndiscreteBool, inferInstance, inferInstance, inferInstance,
    inferInstance, fun h ↦ compactUncountableStar_not_separableSpace
      (separableSpace_of_prod_left (Y := IndiscreteBool)), not_t0Space_prod_indiscreteBool⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5172
