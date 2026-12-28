/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsLift
public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.WedgeAndTailProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness

/-!
# Five compact profiles from one growth extension

The range of the growth real gives a countable obstruction to radiality
in the compactified tower of Nyikos, Soukup and Veličković. The same model
supplies a Souslin line for the nonseparable cases.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Filter Topology TopologicalSpace Function Cardinal GammaNSpace CompactProfiles
open TowerPaths CompactHausdorff Forcing.Dow.IntervalOrder
open scoped _root_.OnePoint

variable {A : OmegaOne → Set ℕ}

/-- The underlying compactification has at most continuum many points. -/
theorem size (A : OmegaOne → Set ℕ) : #(Base A) ≤ 𝔠 := by
  change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
  rw [mk_option, mk_sum, lift_id, lift_id, mk_nat,
    show #OmegaOne = ℵ₁ from TodorcevicStrongSSpace.cardinality,
    add_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le,
    add_eq_left aleph0_lt_aleph_one.le (one_le_aleph0.trans aleph0_lt_aleph_one.le)]
  exact aleph_one_le_continuum

/-- The discrete tower suffices for all the disconnected cases. -/
theorem discrete_witness (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (hn : Separates A) {c : Set ℕ} (hc : MaximalOn A c) :
    T2Space (Base A) ∧ SeparableSpace (Base A) ∧ ¬ CountablyTightSpace (Base A) ∧
    ¬ RadialSpace (Base A) ∧ CompletelyNormalSpace (Base A) ∧ ScatteredSpace (Base A) := by
  have := completelyNormal_of_separates h hn
  have := t2Space h
  have := locallyCompactSpace h
  have hcut : ∀ α, ∃ V ∈ 𝓝 (∞ : Base A), ∀ x ∈ low A α, x ∉ V :=
    fun α ↦ ⟨_, (low_clopen h α).isClosed.isOpen_compl.mem_nhds (infty_not_low α),
      fun _ hx he ↦ he hx⟩
  exact ⟨inferInstance, SeparableSpace.of_denseRange _ (labels_dense h),
    not_tight_image h continuous_id hcut, not_radial_image h continuous_id hcut hc,
    MrowkaQSetConstruction.completelyNormalSpace_onePoint_of_locallyCompact_t2,
    scatteredSpace_onePoint_iff.mpr (scatteredSpace h)⟩

/-- The three properties of the same decoded tower. -/
theorem witnesses (H : Hypothesis) : ∃ A : OmegaOne → Set ℕ,
    OrdinalCombinatorics.IsIncreasingOmega1Tower A ∧ Separates A ∧ ∃ c, MaximalOn A c := by
  obtain ⟨T, -, hs, he, hp⟩ := H.1
  have h := Read.increasing hs
  exact ⟨_, h, Read.separates hp h, Read.maximal he⟩

/-- The one-point compactification gives the scattered profile. -/
theorem op5922 (H : Hypothesis) : CompactProfile0011011000001100010110000000 := by
  obtain ⟨A, h, hn, c, hc⟩ := witnesses H
  exact ⟨Base A, inferInstance, inferInstance, discrete_witness h hn hc⟩

private theorem not_zero (X : Type) [TopologicalSpace X] [T2Space X] [Nontrivial X]
    [PreconnectedSpace X] : ¬ ZeroDimensionalSpace X := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, hu, hx, hs⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton hxy
  exact hs (hu.eq_univ ⟨x, hx⟩ ▸ Set.mem_univ y) rfl

private theorem zero {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ScatteredSpace X] : ZeroDimensionalSpace X := by
  have : TotallyDisconnectedSpace X := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace X := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

/-- Adding a Cantor summand to the tower compactification removes scatteredness. -/
theorem op5921 (H : Hypothesis) : CompactProfile0011011000001100010010000000 := by
  obtain ⟨A, h, hn, c, hc⟩ := witnesses H
  obtain ⟨ht, hs, hu, hr, hcn, hsc⟩ := discrete_witness h hn hc
  exact ⟨Base A ⊕ (ℕ → Bool), inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨size A, by simp⟩, inferInstance,
    fun h ↦ hu (countablyTightSpace_sum_iff.mp h).1, fun h ↦ hr (radialSpace_sum_iff.mp h).1,
    seqCompactSpace_sum_iff.mpr ⟨compact_t2_scattered_seqCompact, inferInstance⟩,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun h ↦ ContainsCantorSet.not_scattered_cantor (scatteredSpace_sum_iff.mp h).2,
    zeroDimensionalSpace_sum_iff.mpr ⟨zero, inferInstance⟩⟩

/-- Adding the ordinary interval to the tower compactification gives positive dimension. -/
theorem op5919 (H : Hypothesis) : CompactProfile0011011000001100010000000000 := by
  obtain ⟨A, h, hn, c, hc⟩ := witnesses H
  obtain ⟨ht, hs, hu, hr, hcn, hsc⟩ := discrete_witness h hn hc
  exact ⟨Base A ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨size A, mk_unitInterval.le⟩, inferInstance,
    fun h ↦ hu (countablyTightSpace_sum_iff.mp h).1, fun h ↦ hr (radialSpace_sum_iff.mp h).1,
    seqCompactSpace_sum_iff.mpr ⟨compact_t2_scattered_seqCompact, inferInstance⟩,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun h ↦ not_zero _ (zeroDimensionalSpace_sum_iff.mp h).2, not_preconnectedSpace_sum⟩

/-- Adding the split Souslin interval gives a zero-dimensional nonseparable sum. -/
theorem op5894 (H : Hypothesis) :
    CompactProfile0011001000001100010010000000 := by
  obtain ⟨A, h, hn, c, hc⟩ := witnesses H
  obtain ⟨ht, hs, hu, hr, hcn, hsc⟩ := discrete_witness h hn hc
  let L := SuslinLine.chosenLine H.2
  exact ⟨Base A ⊕ SuslinDoubleArrow.Space L, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨size A, SuslinDoubleArrow.cardinalityAtMostContinuum L⟩,
    fun h ↦ SuslinDoubleArrow.not_separableSpace L (separableSpace_sum_iff.mp h).2,
    ccc_sum_iff.mpr ⟨countableChainCondition_of_separableSpace,
      SuslinDoubleArrow.countableChainCondition L⟩,
    fun h ↦ hu (countablyTightSpace_sum_iff.mp h).1, fun h ↦ hr (radialSpace_sum_iff.mp h).1,
    seqCompactSpace_sum_iff.mpr ⟨compact_t2_scattered_seqCompact, inferInstance⟩,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    zeroDimensionalSpace_sum_iff.mpr ⟨zero, inferInstance⟩⟩

/-- The size and chain condition of a compact Souslin interval. -/
theorem interval (s : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinProductCone.Interval s) ≤ 𝔠 ∧
    ∀ S : Set (Set (SuslinProductCone.Interval s)), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let L := SuslinLine.chosenLine s
  exact ⟨(mk_le_of_surjective (SuslinDoubleArrow.surjective_proj L)).trans
    (SuslinDoubleArrow.cardinalityAtMostContinuum L),
    ccc_of_continuous_surjective (SuslinDoubleArrow.continuous_proj L)
      (SuslinDoubleArrow.surjective_proj L) (SuslinDoubleArrow.countableChainCondition L)⟩

/-- The ordinary Souslin interval instead gives a nonseparable sum of positive dimension. -/
theorem op5892 (H : Hypothesis) :
    CompactProfile0011001000001100010000000000 := by
  obtain ⟨A, h, hn, c, hc⟩ := witnesses H
  obtain ⟨ht, hs, hu, hr, hcn, hsc⟩ := discrete_witness h hn hc
  exact ⟨Base A ⊕ SuslinProductCone.Interval H.2, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨size A, (interval H.2).1⟩,
    fun h ↦ SuslinProductCone.interval_not_separable H.2 (separableSpace_sum_iff.mp h).2,
    ccc_sum_iff.mpr ⟨countableChainCondition_of_separableSpace, (interval H.2).2⟩,
    fun h ↦ hu (countablyTightSpace_sum_iff.mp h).1, fun h ↦ hr (radialSpace_sum_iff.mp h).1,
    seqCompactSpace_sum_iff.mpr ⟨compact_t2_scattered_seqCompact, inferInstance⟩,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun h ↦ not_zero _ (zeroDimensionalSpace_sum_iff.mp h).2, not_preconnectedSpace_sum⟩

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
