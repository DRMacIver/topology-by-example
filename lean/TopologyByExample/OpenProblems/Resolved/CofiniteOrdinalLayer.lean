/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.CofiniteLayerMaps
import TopologyByExample.Operators.CofiniteLayerTransfers
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.TinyBundle044
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeTransfers

/-!
# The first uncountable ordinal with a cofinite real layer

The old ordinal is a closed subspace. The new layer supplies a countable dense set
and paths within every open set. A cone factor separates local connectedness and
local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CofiniteOrdinalLayer

private abbrev X := CofiniteLayer OmegaOne ℝ

local instance : Nonempty X := ⟨CofiniteLayer.fresh 0⟩
local instance : InjectivelyPathConnectedSpace X := CofiniteLayer.injectivelyPathConnected
local instance : LocallyInjectivelyPathConnectedSpace X :=
  CofiniteLayer.locallyInjectivelyPathConnected
local instance : SeparableSpace X := CofiniteLayer.separable
local instance : SeqCompactSpace X := CofiniteLayer.seqCompactSpace_iff.mpr inferInstance
local instance : CountablyCompactSpace X :=
  CofiniteLayer.countablyCompactSpace_iff.mpr inferInstance
local instance : WeaklyLocallyCompactSpace X :=
  CofiniteLayer.weaklyLocallyCompactSpace_iff.mpr inferInstance

private theorem not_sigma : ¬SigmaCompactSpace X := by
  intro h
  have := CofiniteLayer.sigmaCompactSpace_iff.mp h
  exact OmegaOne.not_lindelofSpace inferInstance

/-- The cofinite layer preserves sequential compactness for TBE-OP-11666. -/
public theorem sequential : FrontierMined.GeneralObstructionRowMUA11666 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, not_sigma, inferInstance⟩

/-- The same space has compact neighbourhoods for TBE-OP-11717. -/
public theorem neighbourhoods : FrontierMined.GeneralObstructionRowMUA11717 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, not_sigma, inferInstance,
    inferInstance⟩

/-- Singletons fail to be Gδ sets, giving TBE-OP-11680. -/
public theorem singletons : FrontierMined.GeneralObstructionRowMUA11680 :=
  ⟨X, inferInstance, inferInstance, fun h ↦
    CofiniteLayer.not_gdelta_singleton (CofiniteLayer.fresh 0 : X)
      (h.closed_gdelta isClosed_singleton), inferInstance, inferInstance, not_sigma,
    inferInstance, inferInstance⟩

private abbrev C := UniformCone (CofiniteTopology ℕ)

/-- The cone on the countable cofinite space gives the extra factor for TBE-OP-11729. -/
public theorem cone_product : FrontierMined.GeneralObstructionRowMUA11729 := by
  have := CofiniteNat.locallyConnectedSpace
  have : LocallyConnectedSpace C := UniformCone.locallyConnectedSpace
  have : InjectivelyPathConnectedSpace C := UniformCone.injectivelyPathConnectedSpace_any
  have : T1Space C := UniformCone.t1Space
  have : SeparableSpace C := UniformCone.separableSpace_iff.mpr inferInstance
  have : SeqCompactSpace C := UniformCone.seqCompactSpace_iff.mpr inferInstance
  have hn : ¬LocallyPathConnectedSpace C := by
    intro h
    have := UniformCone.locallyPathConnectedSpace_of (X := CofiniteTopology ℕ)
    exact CofiniteNat.not_pathConnectedSpace
      (pathPreconnectedSpace_iff_pathConnectedSpace.mp
        pathPreconnectedSpace_of_locallyPathConnectedSpace)
  refine ⟨X × C, inferInstance, inferInstance, inferInstance,
    locallyConnectedSpace_prod_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun h ↦ hn (locallyPathConnectedSpace_prod_iff.mp h).2, inferInstance, ?_, inferInstance⟩
  intro h
  exact not_sigma (sigmaCompactSpace_of_surjective (X := X × C) continuous_fst Prod.fst_surjective)

end TopologyByExample.OpenProblems.Resolved.CofiniteOrdinalLayer
