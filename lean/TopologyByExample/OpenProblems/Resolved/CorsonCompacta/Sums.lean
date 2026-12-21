/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.GraphSeparation
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# Disconnected profiles of completely normal Corson compacta

The Alexandroff duplicate of Cantor space breaks the countable chain condition
while preserving first countability. A large Fort space raises the weight and
a copy of the unit interval gives the positive-dimensional examples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CorsonAnswers

open CompactHausdorff CompactProfiles

theorem nonempty_of_bad_subspace {X : Type} [TopologicalSpace X]
    (h : ¬ HereditarilyParacompactSpace X) : Nonempty X := by
  by_contra hem
  have := not_nonempty_iff.mp hem
  exact h ⟨fun _ ↦ inferInstance⟩

theorem not_eberlein {X : Type} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (h : ¬ HereditarilyParacompactSpace X) : ¬ EberleinCompactSpace X := by
  intro he
  have := eberleinCompact_ccc_metrizable hccc
  exact h metrizable_hereditarilyParacompact

private theorem interval_positive : ¬ ZeroDimensionalSpace unitInterval := by
  intro h
  exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected

private theorem interval_corson : CorsonCompactSpace unitInterval :=
  have : EberleinCompactSpace unitInterval := compact_metrizable_eberleinCompact
  eberleinCompact_corsonCompact

private theorem interval_small : #unitInterval ≤ 𝔠 :=
  (Cardinal.mk_subtype_le _).trans Cardinal.mk_real.le

local notation "D" => AlexandroffDuplicateCantor.Space

private theorem duplicate_normal : CompletelyNormalSpace D :=
  have := AlexandroffDuplicateCantor.hereditarilyParacompactSpace
  hereditarilyParacompact_t2_completelyNormal

private theorem duplicate_corson : CorsonCompactSpace D :=
  have := AlexandroffDuplicateCantor.eberleinCompactSpace
  eberleinCompact_corsonCompact

/-- TBE-OP-5905. The ccc example of positive dimension which is not first countable. -/
theorem op5905 (h : Model) : CompactProfile0011001011111100010000000010 := by
  obtain ⟨X, t, hc, ht, hccc, hf, hn, hcn, -, hcor⟩ := exists_ccc h
  have := nonempty_of_bad_subspace hn
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    ccc_sum_iff.mpr ⟨hccc, countableChainCondition_of_separableSpace⟩,
    fun hh ↦ hf (firstCountableTopology_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hh ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp hh).2,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, interval_corson⟩, not_preconnectedSpace_sum⟩

/-- TBE-OP-5908. The first-countable ccc example of positive dimension. -/
theorem op5908 (h : Model) : CompactProfile0011001111111100010000000010 := by
  obtain ⟨X, t, hc, ht, hccc, hf, hn, hcn, -, hcor⟩ := op5910 h
  have := nonempty_of_bad_subspace hn
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    ccc_sum_iff.mpr ⟨hccc, countableChainCondition_of_separableSpace⟩,
    firstCountableTopology_sum_iff.mpr ⟨hf, inferInstance⟩,
    fun hh ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hh ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp hh).2,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, interval_corson⟩, not_preconnectedSpace_sum⟩

/-- TBE-OP-5875. A non-ccc zero-dimensional example of size at most continuum. -/
theorem op5875 (h : Model) : CompactProfile0011000011111100010010000010 := by
  obtain ⟨X, t, hc, ht, hccc, hf, hn, hcn, hz, hcor⟩ := exists_ccc h
  have : FrechetUrysohnSpace X := corsonCompact_frechetUrysohn
  exact ⟨X ⊕ D, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨compact_t2_frechetUrysohn_ccc_cardAtMostContinuum
      hccc, AlexandroffDuplicateCantor.cardinalityAtMostContinuum⟩,
    fun hh ↦ AlexandroffDuplicateCantor.not_countableChainCondition (ccc_sum_iff.mp hh).2,
    fun hh ↦ hf (firstCountableTopology_sum_iff.mp hh).1,
    fun hh ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, duplicate_normal⟩,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, AlexandroffDuplicateCantor.zeroDimensionalSpace⟩,
    fun hh ↦ not_eberlein hccc hn (eberleinCompactSpace_sum_iff.mp hh).1,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, duplicate_corson⟩⟩

/-- TBE-OP-5882. A first-countable non-ccc zero-dimensional example. -/
theorem op5882 (h : Model) : CompactProfile0011000111111100010010000010 := by
  obtain ⟨X, t, hc, ht, hccc, hf, hn, hcn, hz, hcor⟩ := op5910 h
  exact ⟨X ⊕ D, inferInstance, inferInstance, inferInstance,
    fun hh ↦ AlexandroffDuplicateCantor.not_countableChainCondition (ccc_sum_iff.mp hh).2,
    firstCountableTopology_sum_iff.mpr ⟨hf, AlexandroffDuplicateCantor.firstCountableTopology⟩,
    fun hh ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, duplicate_normal⟩,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, AlexandroffDuplicateCantor.zeroDimensionalSpace⟩,
    fun hh ↦ not_eberlein hccc hn (eberleinCompactSpace_sum_iff.mp hh).1,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, duplicate_corson⟩⟩

/-- TBE-OP-5871. A non-ccc example of positive dimension and size at most continuum. -/
theorem op5871 (h : Model) : CompactProfile0011000011111100010000000010 := by
  obtain ⟨X, t, hc, ht, hs, hccc, hf, hn, hcn, -, he, hcor⟩ := op5875 h
  have := nonempty_of_bad_subspace hn
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hs, interval_small⟩,
    fun hh ↦ hccc (ccc_sum_iff.mp hh).1,
    fun hh ↦ hf (firstCountableTopology_sum_iff.mp hh).1,
    fun hh ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hh ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp hh).2,
    fun hh ↦ he (eberleinCompactSpace_sum_iff.mp hh).1,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, interval_corson⟩, not_preconnectedSpace_sum⟩

/-- TBE-OP-5878. A first-countable non-ccc example of positive dimension. -/
theorem op5878 (h : Model) : CompactProfile0011000111111100010000000010 := by
  obtain ⟨X, t, hc, ht, hccc, hf, hn, hcn, -, he, hcor⟩ := op5882 h
  have := nonempty_of_bad_subspace hn
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    fun hh ↦ hccc (ccc_sum_iff.mp hh).1, firstCountableTopology_sum_iff.mpr ⟨hf, inferInstance⟩,
    fun hh ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hh ↦ interval_positive (zeroDimensionalSpace_sum_iff.mp hh).2,
    fun hh ↦ he (eberleinCompactSpace_sum_iff.mp hh).1,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, interval_corson⟩, not_preconnectedSpace_sum⟩

/-- TBE-OP-5802. A zero-dimensional example of weight greater than continuum. -/
theorem op5802 (h : Model) : CompactProfile0000000011111100010010000010 := by
  obtain ⟨X, t, hc, ht, hccc, -, hn, hcn, hz, hcor⟩ := exists_ccc h
  have := FortTwoToC.hereditarilyParacompactSpace
  have := FortTwoToC.eberleinCompactSpace
  exact ⟨X ⊕ FortTwoToC.Space, inferInstance, inferInstance, inferInstance,
    fun hh ↦ FortTwoToC.not_weightAtMostContinuum (weightAtMostContinuum_sum_iff.mp hh).2,
    fun hh ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hh).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, hereditarilyParacompact_t2_completelyNormal⟩,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, FortTwoToC.zeroDimensionalSpace⟩,
    fun hh ↦ not_eberlein hccc hn (eberleinCompactSpace_sum_iff.mp hh).1,
    corsonCompactSpace_sum_iff.mpr ⟨hcor, eberleinCompact_corsonCompact⟩⟩

end TopologyByExample.OpenProblems.Resolved.CorsonAnswers
