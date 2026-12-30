/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartShrinking.Surface
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.LeafBundle023
public import TopologyByExample.Theorems.LeafBundle025

/-!
# A collectionwise normal surface which fails shrinking

Countable extent of Good's surface upgrades its normality to
collectionwise normality. Failure of countable metacompactness already
prevents shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

open OrdinalCombinatorics GoodManifold

/-- Good's surface separates collectionwise normality from shrinking
even among spaces modelled locally on Euclidean half-spaces. -/
theorem good_example (h : ClubGuessingStar) :
    CollectionwiseNormalSpace (GoodManifold.Space h) ∧
    LocalModels.Variable true (GoodManifold.Space h) ∧
    ¬ ShrinkingSpace (GoodManifold.Space h) := by
  refine ⟨collectionwiseNormal_of_countableExtent (manifold_extent h)
    ⟨GoodManifold.normalSpace h, inferInstance⟩,
    LocalModels.half_variable_of_variable (charts h).variable, ?_⟩
  intro hs
  have : CountablyParacompactSpace (GoodManifold.Space h) := countably_paracompact_of_shrinking
  exact not_countablyMetacompactSpace h inferInstance

end TopologyByExample.ChartShrinking
