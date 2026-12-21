/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Decode
public import TopologyByExample.OpenProblems.Resolved.CompactSequenceFreeClosures
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.TailCleanupMainClosures

/-!
# Small completely normal compacta in the Cohen model

Embedding in the Boolean cube makes the example zero-dimensional. A stalk
duplicate supplies uncountably many disjoint opens while preserving countable
tightness. The remaining examples are finite sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.Forcing.SmallSplitting

open Set Cardinal TopologicalSpace BinarySplitting CompactHausdorff
open OpenProblems.CompactProfiles OpenProblems.Resolved.CompactSequenceFreeClosures

/-- The zero-dimensional hereditarily separable example. -/
public theorem op5935 (h : CohenHypothesis) :
    CompactProfile0011011000100000011010000000 := by
  obtain ⟨hc, D, hs⟩ := hypothesis_of_reals (realHypothesis h)
  let V := D.chart
  have hr := D.reflection hs
  let _ := V.topology
  exact ⟨Branch, V.topology, V.compact, V.embedding.t2Space,
    (card_branch.trans hc).le, V.not_seqCompact V.embedding hr,
    V.noConvergentSequence V.embedding hr, V.completelyNormal V.embedding hr,
    V.hereditarilySeparable V.embedding hr, zeroDimensionalSpace_of_isInducing
      V.embedding.isInducing⟩

private theorem interval_positive : ¬ ZeroDimensionalSpace unitInterval := by
  intro _
  exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected

/-- A disconnected hereditarily separable example of positive dimension. -/
public theorem op5939 (h : CohenHypothesis) :
    CompactProfile0011011000100100011000000000 := by
  obtain ⟨X, _, _, _, hx, hn, hs, hc, hh, _⟩ := op5941_iff_op5935.mpr (op5935 h)
  have : Nonempty X := let ⟨f, _, _, _⟩ := hs.out; ⟨f 0⟩
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, mk_unitInterval.le⟩,
    fun e ↦ hn (seqCompactSpace_sum_iff.mp e).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hs),
    completelyNormalSpace_sum_iff.mpr ⟨hc, inferInstance⟩,
    hereditarilySeparableSpace_sum_iff.mpr ⟨hh, secondCountable_hereditarilySeparable⟩,
    fun e ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp e).2,
    not_preconnectedSpace_sum⟩

/-- Adding the ordinal compactum gives uncountable tightness. -/
public theorem op5861 (h : CohenHypothesis) :
    CompactProfile0011000000000100010010000000 := by
  obtain ⟨X, _, _, _, hx, hn, hs, hc, _, hz⟩ := op5941_iff_op5935.mpr (op5935 h)
  have ho : CompletelyNormalSpace (OnePoint OmegaOne) :=
    (Homeomorph.completelyNormalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mpr inferInstance
  have hd : ZeroDimensionalSpace (OnePoint OmegaOne) := inferInstance
  exact ⟨X ⊕ OnePoint OmegaOne, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, omegaOnePlusOne_cardinalityAtMostContinuum⟩,
    fun e ↦ OmegaOne.not_countableChainCondition
      (ccc_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe (ccc_sum_iff.mp e).2),
    fun e ↦ TailCleanupMainClosures.not_countablyTightSpace_onePoint_omegaOne
      (countablyTightSpace_sum_iff.mp e).2, fun e ↦ hn (seqCompactSpace_sum_iff.mp e).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hs),
    completelyNormalSpace_sum_iff.mpr ⟨hc, ho⟩, zeroDimensionalSpace_sum_iff.mpr ⟨hz, hd⟩⟩

/-- An interval summand gives the positive-dimensional variant. -/
public theorem op5859 (h : CohenHypothesis) :
    CompactProfile0011000000000100010000000000 := by
  obtain ⟨X, _, _, _, hx, he, ht, hn, hs, hc, _⟩ := op5861 h
  have : Nonempty X := let ⟨f, _, _, _⟩ := hs.out; ⟨f 0⟩
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, mk_unitInterval.le⟩,
    fun e ↦ he (ccc_sum_iff.mp e).1, fun e ↦ ht (countablyTightSpace_sum_iff.mp e).1,
    fun e ↦ hn (seqCompactSpace_sum_iff.mp e).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hs),
    completelyNormalSpace_sum_iff.mpr ⟨hc, inferInstance⟩,
    fun e ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp e).2,
    not_preconnectedSpace_sum⟩

/-- Duplication destroys ccc while preserving countable tightness and the
absence of nontrivial convergent sequences. -/
public theorem op5867 (h : CohenHypothesis) :
    CompactProfile0011000000100000010010000000 := by
  obtain ⟨X, _, _, _, hx, hn, hs, _, hh, _⟩ := op5935 h
  have ht : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have hunc : ¬ Countable X := fun _ ↦ hn seqCompactSpace_of_compactSpace_of_countable
  have : Uncountable X := not_countable_iff.mp hunc
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  refine ⟨StalkDuplicate X univ X p, inferInstance, StalkDuplicate.compactSpace,
    StalkDuplicate.t2Space, ?_, StalkDuplicate.not_ccc
      (fun h ↦ hunc (countable_univ_iff.mp h)) hpq.symm, StalkDuplicate.countablyTightSpace,
    StalkDuplicate.not_hasNontrivialConvergentSequence hs hs,
    StalkDuplicate.completelyNormalSpace, StalkDuplicate.zeroDimensionalSpace⟩
  unfold StalkDuplicate
  exact cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, cardinalityAtMostContinuum_prod
    ((mk_le_of_injective Subtype.val_injective).trans hx)
    ((mk_le_of_injective Subtype.val_injective).trans hx)⟩

/-- An interval summand gives a disconnected non-ccc example of positive
dimension and countable tightness. -/
public theorem op5868 (h : CohenHypothesis) :
    CompactProfile0011000000100100010000000000 := by
  obtain ⟨X, _, _, _, hx, he, ht, hn, hs, hc, _⟩ := op5870_iff_op5867.mpr (op5867 h)
  have : Nonempty X := let ⟨f, _, _, _⟩ := hs.out; ⟨f 0⟩
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, mk_unitInterval.le⟩,
    fun e ↦ he (ccc_sum_iff.mp e).1, countablyTightSpace_sum_iff.mpr
      ⟨ht, hereditarilySeparable_countablyTight (h := secondCountable_hereditarilySeparable)⟩,
    fun e ↦ hn (seqCompactSpace_sum_iff.mp e).1,
    hasNontrivialConvergentSequence_sum_iff.mpr (.inl hs),
    completelyNormalSpace_sum_iff.mpr ⟨hc, inferInstance⟩,
    fun e ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp e).2,
    not_preconnectedSpace_sum⟩

end TopologyByExample.Forcing.SmallSplitting
