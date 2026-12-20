/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Theorems.WeakExtension
import TopologyByExample.Spaces.LeafBundle018
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# Injective paths and diagonal selection in a weakly first countable space

The closed extension of the symmetric fan is path connected and locally
path connected. An indiscrete factor of continuum size supplies injective
paths in the product and in its open subsets over path-connected sets.
The fan still embeds, so even the fourth diagonal selection property fails.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems

open FrontierMined RadialMore Topology

private abbrev IReal := WithTopology ℝ ⊤

private theorem large_real : ¬CardinalityLessThanContinuum IReal := by
  rw [CardinalityLessThanContinuum, Cardinal.mk_congr (WithTopology.equiv ℝ ⊤),
    Cardinal.mk_real]
  exact lt_irrefl _

private abbrev FanProduct := ClosedExtension SymmetricFan.Point × IReal

private theorem weak_fanProduct : Weak FanProduct := by
  have := SymmetricFan.symmetrizable
  have : Weak SymmetricFan.Point := weak_symm
  have : Weak (ClosedExtension SymmetricFan.Point) := weak_closedExtension
  exact weak_prod_indiscrete

private theorem fanProduct_fails : ¬Alpha.Space .half FanProduct := by
  intro h
  have := Alpha.three_four (Alpha.two_three (Alpha.half_two h))
  exact SymmetricFan.not_alphaFour (Alpha.of_embedding
    ((isEmbedding_prodMkLeft (Classical.arbitrary IReal)).comp ClosedExtension.isEmbedding_some))

/-- A weakly first countable injectively path-connected space failing α₁. -/
public theorem op11287 : RankedTriple0136 :=
  ⟨FanProduct, inferInstance, fun h ↦ fanProduct_fails (Alpha.one_half h),
    injectivelyPathConnectedSpace_prod_indiscrete_of_not_small large_real, weak_fanProduct⟩

/-- The same product is locally injectively path connected and fails α₁.₅. -/
public theorem op11299 : RankedTriple0181 :=
  ⟨FanProduct, inferInstance, fanProduct_fails,
    locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small large_real, weak_fanProduct⟩

end TopologyByExample.OpenProblems
