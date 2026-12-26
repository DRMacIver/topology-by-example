/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.BranchCones
import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Profiles
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Spaces.SequenceFreeResolution

/-!
# Nonseparable ccc compacta of countable tightness without convergent sequences

Resolve the Suslin double arrow with the binary branch compactum. A minimal
closed subspace mapping onto the double arrow is still nonseparable and
satisfies the countable chain condition. Multiplying by a second copy of
the branch compactum destroys complete normality. A cone with the connected
branch compactum as height space gives the connected version.

Both branch compacta are Deklan Webster's, from `CohenCompacta.Profiles` and
`IntervalBranches.Profiles`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

/-- The zero-dimensional example using a resolution of the Suslin double arrow. -/
public theorem op5898_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000100000000010000000 := by
  obtain ⟨F, _, _, _, hf, ht, hn, -, _, _⟩ := op5935 h.1
  have : Infinite F := not_finite_iff_infinite.mp fun _ ↦ ht inferInstance
  have := hereditarilySeparable_countablyTight (X := F)
  have := hereditarilySeparable_separable (X := F)
  let L := SuslinLine.chosenLine h.2.1
  obtain ⟨X, _, _, _, hx, hs, hw, _, hq, _⟩ := exists_countablyTight_resolution
    (SuslinDoubleArrow.not_separableSpace L) (SuslinDoubleArrow.countableChainCondition L)
    (SuslinDoubleArrow.cardinalityAtMostContinuum L) hf hn
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ hs inferInstance
  have hp : ¬ PerfectlyNormalSpace F := by
    intro _
    have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := F)
    exact ht inferInstance
  exact ⟨X × F, inferInstance, inferInstance, inferInstance, cardinalityAtMostContinuum_prod hx hf,
    not_separable_of_continuous_surj continuous_fst Prod.fst_surjective hs,
    ccc_prod_of_separable_right hw, product_countablyTight_of_compact_t2,
    prod_not_hasNontrivialConvergentSequence hq hn,
    not_completelyNormalSpace_prod_of_not_perfectlyNormal_right hp, inferInstance⟩

/-- The connected example obtained by taking a cone. -/
public theorem op5897_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000100000000000000001 := by
  obtain ⟨X, _, _, _, hx, hs, hw, ht, hn, hp, -⟩ := op5898_of_cohen_tree h
  obtain ⟨Y, t, hk, hd, hy, he, hv, hu, ha, hb, hc⟩ := connected_branch_cone h.1 hx hw hn hp
  exact ⟨Y, t, hk, hd, hy, mt he.mp hs, hv, hu.mpr ht, ha, hb, hc⟩

/-- The disconnected example of positive dimension. -/
public theorem op5896_of_cohen_tree (h : CohenTreeHypothesis) :
    CompactProfile0011001000100000000000000000 := by
  obtain ⟨X, _, _, _, hx, hs, hw, ht, hn, hp, _⟩ := op5897_of_cohen_tree h
  obtain ⟨Y, t, hk, hd, hy, he, hv, hu, ha, hb, hc⟩ := branch_with_isolated_point hx hw hn hp
  exact ⟨Y, t, hk, hd, hy, mt he.mp hs, hv, hu.mpr ht, ha, hb, hc⟩

end TopologyByExample.OpenProblems.Resolved
