/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedCompacta.Model
public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.OpenProblems.Resolved.MixedCompacta.Branches
import TopologyByExample.OpenProblems.Resolved.MixedCompacta.Tower
import TopologyByExample.Forcing.EfimovSpace.Bridge
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Operators.Sum

/-!
# Four small completely normal compacta in the sorted mixed extension

The tower gives uncountable tightness and the branch compactum prevents
sequential compactness. Add a split Souslin interval for nonseparability
with the countable chain condition, and a real interval for positive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.MixedCompacta

open CompactHausdorff CompactProfiles

/-- The two main summands already give TBE-OP-5918. -/
theorem op5918 (h : Hypothesis) : CompactProfile0011011000000100010010000000 := by
  obtain ⟨hp, -, ht, hw, hb, hr⟩ := h
  obtain ⟨X, _, _, _, hn, hx, _, hu, hz, hc⟩ := tower_space ht hw hb
  obtain ⟨Y, _, _, _, hm, hy, _, hq, hd⟩ := branch_space hp hr.treeSplitting
  exact ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, hy⟩, inferInstance,
    fun he ↦ hu (countablyTightSpace_sum_iff.mp he).1,
    fun he ↦ hq (seqCompactSpace_sum_iff.mp he).2,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hc),
    completelyNormalSpace_sum_iff.mpr ⟨hn, hm⟩,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, hd⟩⟩

/-- The split Souslin interval makes the sum nonseparable and preserves ccc. -/
theorem op5891 (h : Hypothesis) : CompactProfile0011001000000100010010000000 := by
  obtain ⟨X, _, _, _, hx, _, hu, hq, hc, hn, hz⟩ := op5918 h
  let L := SuslinLine.chosenLine h.2.1
  exact ⟨X ⊕ SuslinDoubleArrow.Space L, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, SuslinDoubleArrow.cardinalityAtMostContinuum L⟩,
    fun hs ↦ SuslinDoubleArrow.not_separableSpace L (separableSpace_sum_iff.mp hs).2,
    ccc_sum_iff.mpr ⟨countableChainCondition_of_separableSpace,
      SuslinDoubleArrow.countableChainCondition L⟩,
    fun he ↦ hu (countablyTightSpace_sum_iff.mp he).1,
    fun he ↦ hq (seqCompactSpace_sum_iff.mp he).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hc),
    completelyNormalSpace_sum_iff.mpr ⟨hn, inferInstance⟩,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, inferInstance⟩⟩

private theorem interval_positive : ¬ ZeroDimensionalSpace unitInterval := by
  intro _
  exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected

private theorem inhabited {X : Type} [TopologicalSpace X]
    (h : HasNontrivialConvergentSequence X) : Nonempty X :=
  let ⟨⟨_, x, _, _⟩⟩ := h
  ⟨x⟩

/-- The separable sum with a connected component of positive dimension. -/
theorem op5916 (h : Hypothesis) : CompactProfile0011011000000100010000000000 := by
  obtain ⟨X, _, _, _, hx, _, hu, hq, hc, hn, -⟩ := op5918 h
  have := inhabited hc
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, mk_unitInterval.le⟩, inferInstance,
    fun he ↦ hu (countablyTightSpace_sum_iff.mp he).1,
    fun he ↦ hq (seqCompactSpace_sum_iff.mp he).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hc),
    completelyNormalSpace_sum_iff.mpr ⟨hn, inferInstance⟩,
    fun he ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp he).2, not_preconnectedSpace_sum⟩

/-- The nonseparable ccc sum with a connected component of positive dimension. -/
theorem op5889 (h : Hypothesis) : CompactProfile0011001000000100010000000000 := by
  obtain ⟨X, _, _, _, hx, hs, hd, hu, hq, hc, hn, -⟩ := op5891 h
  have := inhabited hc
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, mk_unitInterval.le⟩,
    fun he ↦ hs (separableSpace_sum_iff.mp he).1,
    ccc_sum_iff.mpr ⟨hd, countableChainCondition_of_separableSpace⟩,
    fun he ↦ hu (countablyTightSpace_sum_iff.mp he).1,
    fun he ↦ hq (seqCompactSpace_sum_iff.mp he).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hc),
    completelyNormalSpace_sum_iff.mpr ⟨hn, inferInstance⟩,
    fun he ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp he).2, not_preconnectedSpace_sum⟩

end TopologyByExample.OpenProblems.Resolved.MixedCompacta
