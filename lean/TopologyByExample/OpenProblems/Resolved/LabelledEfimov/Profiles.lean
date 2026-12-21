/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Solution
import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.ParacompactScattered

/-!
# Four completely normal compact profiles of uncountable tightness

Use a perfect subspace of the zero-dimensional Fedorchuk space for the
labels. The resulting example has weight at most the continuum and fails
the countable chain condition. Disjoint summands vary dimension and weight.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LabelledEfimov

open EfimovResolution Forcing CompactHausdorff CompactProfiles

private theorem resolution_weight {X : Type} [TopologicalSpace X] [Nonempty X]
    (G : Scheme) (f : ℕ ↪ X) (hw : WeightAtMostContinuum X) :
    WeightAtMostContinuum (Space G f) := by
  have hw' := (Cardinals.weight_le_iff Cardinal.aleph0_lt_continuum.le).mpr hw.out
  have hwH := Cardinals.Standard.weight_omegaOnePlusOne.trans Cardinal.aleph_one_le_continuum
  have hwP := Cardinals.Standard.weight_power_le
    (Cardinals.Standard.mk_omegaOne.le.trans Cardinal.aleph_one_le_continuum) hw'
  refine ⟨(Cardinals.weight_le_iff Cardinal.aleph0_lt_continuum.le).mp
    ((Cardinals.weight_subtype_le (graph G f)).trans ?_)⟩
  rw [Cardinals.weight_prod]
  exact max_le hwH hwP

private theorem labels {X : Type} [TopologicalSpace X] [T1Space X] [Nonempty X]
    [SeparableSpace X] (hx : ∀ x : X, ¬ IsOpen ({x} : Set X)) :
    ∃ f : ℕ ↪ X, DenseTails f := by
  obtain ⟨S, hc, hd⟩ := exists_countable_dense X
  have hi : S.Infinite := by
    intro hs
    have he : S = univ := hs.isClosed.closure_eq.symm.trans hd.closure_eq
    obtain ⟨x⟩ := ‹Nonempty X›
    apply hx x
    rw [← compl_compl ({x} : Set X)]
    exact (hs.subset (he.symm ▸ subset_univ _)).isClosed.isOpen_compl
  let := hc.to_subtype
  let := hi.to_subtype
  let e := Classical.choice (nonempty_equiv_of_countable (α := ℕ) (β := S))
  let f : ℕ ↪ X := ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective⟩
  refine ⟨f, denseTails_of_denseRange hx ?_⟩
  change Dense (range (Subtype.val ∘ e))
  rwa [e.surjective.range_comp, Subtype.range_coe]

private theorem zd_labels (d : OrdinalCombinatorics.Diamond) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      Nonempty X ∧ SeparableSpace X ∧ CompletelyNormalSpace X ∧ ZeroDimensionalSpace X ∧
      (¬HasNontrivialConvergentSequence X) ∧ ∃ f : ℕ ↪ X, DenseTails f := by
  have hns := Fedorchuk.not_scatteredSpace d
  rw [scatteredSpace_iff] at hns
  push Not at hns
  obtain ⟨S, hs, hn⟩ := hns
  let K := closure S
  have : Nonempty K := hn.closure.to_subtype
  have : SeparableSpace K := (Fedorchuk.hereditarilySeparableSpace (h := d)).out K
  have : ZeroDimensionalSpace K :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp isClosed_closure.isCompact,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, ?_, labels ?_⟩
  · rintro ⟨⟨f, p, hi, ht⟩⟩
    exact Fedorchuk.not_hasNontrivialConvergentSequence (h := d)
      ⟨⟨Subtype.val ∘ f, p.val, Subtype.val_injective.comp hi,
        (continuous_subtypeVal.tendsto p).comp ht⟩⟩
  intro x ho
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp ho
  have hx : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V from he.symm ▸ mem_singleton x
  obtain ⟨y, ⟨hy, hyk⟩, hyx⟩ := preperfect_iff_nhds.mp
    hs.perfect_closure.preperfect x.val
    x.property _ (hv.mem_nhds hx)
  have h : (⟨y, hyk⟩ : K) ∈ Subtype.val ⁻¹' V := hy
  rw [he] at h
  exact hyx (congrArg Subtype.val (mem_singleton_iff.mp h))

/-- Under constructibility the zero-dimensional resolution realizes TBE-OP-5807. -/
public theorem op5807 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    CompactProfile0001000000000000010010000000 := by
  obtain ⟨G⟩ := scheme_of_axL hL
  let d := diamond_of_satisfies_axL_univ hL
  obtain ⟨X, t, hk, ht, hn, hs, hc, hz, hq, f, hf⟩ := zd_labels d
  have hw := resolution_weight G f separable_regular_weightAtMostContinuum
  have hnct := not_countablyTight G f
  have hns := no_seq G f hq
  have hi : ¬Finite (Space G f) := by
    intro h
    exact hnct ⟨fun S _ hp ↦ ⟨S, subset_rfl, S.toFinite.countable, hp⟩⟩
  have hlarge : ¬ #(Space G f) ≤ 𝔠 := by
    intro h
    have := ch_compact_t2_cardAtMostContinuum_sequentiallyCompact
      (OrdinalCombinatorics.Diamond.continuum_hypothesis d) h
    exact hns (seqCompact_infinite_hasNontrivialConvergentSequence hi)
  have : ScatteredSpace (OnePoint OmegaOne) :=
    scatteredSpace_onePoint_iff.mpr OmegaOne.scatteredSpace
  have : ZeroDimensionalSpace (OnePoint OmegaOne) :=
    zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
  exact ⟨Space G f, inferInstance, inferInstance, inferInstance, hlarge, hw,
    not_countableChainCondition_of_surjective (height_cont G f) (height_surj G f)
      (not_countableChainCondition_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe
        OmegaOne.not_countableChainCondition), hnct, hns, completelyNormal G f hf,
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing⟩

private theorem nonempty_of_large {X : Type} (h : ¬ #X ≤ 𝔠) : Nonempty X := by
  by_contra he
  have := not_nonempty_iff.mp he
  exact h (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- The connected Fedorchuk space as an extra component yields TBE-OP-5805. -/
public theorem op5805 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    CompactProfile0001000000000000010000000000 := by
  obtain ⟨X, t, hk, ht, hs, hw, hn, hc, hq, hcn, hz⟩ := op5807 hL
  let d := diamond_of_satisfies_axL_univ hL
  have := nonempty_of_large hs
  exact ⟨X ⊕ ConnectedFedorchuk.Space d, inferInstance, inferInstance, inferInstance,
    fun h ↦ hs (cardinalityAtMostContinuum_sum_iff.mp h).1,
    weightAtMostContinuum_sum_iff.mpr ⟨hw, ConnectedFedorchuk.weightAtMostContinuum⟩,
    not_countableChainCondition_of_isOpenEmbedding IsOpenEmbedding.inl hn,
    fun h ↦ hc (countablyTightSpace_sum_iff.mp h).1,
    fun h ↦ (hasNontrivialConvergentSequence_sum_iff.mp h).elim hq
      ConnectedFedorchuk.not_hasNontrivialConvergentSequence, inferInstance,
    fun h ↦ ConnectedFedorchuk.not_zeroDimensionalSpace (zeroDimensionalSpace_sum_iff.mp h).2,
    not_preconnectedSpace_sum⟩

/-- The duplicate of the connected Fedorchuk space yields TBE-OP-5795. -/
public theorem op5795 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    CompactProfile0000000000000000010000000000 := by
  obtain ⟨X, t, hk, ht, hs, hw, hn, hc, hq, hcn, hz⟩ := op5807 hL
  let d := diamond_of_satisfies_axL_univ hL
  have := nonempty_of_large hs
  exact ⟨X ⊕ ConnectedFedorchukDuplicate.Space d, inferInstance, inferInstance, inferInstance,
    fun h ↦ ConnectedFedorchukDuplicate.not_weightAtMostContinuum
      (weightAtMostContinuum_sum_iff.mp h).2,
    fun h ↦ hc (countablyTightSpace_sum_iff.mp h).1,
    fun h ↦ (hasNontrivialConvergentSequence_sum_iff.mp h).elim hq
      ConnectedFedorchukDuplicate.not_hasNontrivialConvergentSequence, inferInstance,
    fun h ↦ ConnectedFedorchukDuplicate.not_zeroDimensionalSpace
      (zeroDimensionalSpace_sum_iff.mp h).2,
    not_preconnectedSpace_sum⟩

/-- The duplicate of the zero-dimensional Fedorchuk space yields TBE-OP-5797. -/
public theorem op5797 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    CompactProfile0000000000000000010010000000 := by
  obtain ⟨X, t, hk, ht, hs, hw, hn, hc, hq, hcn, hz⟩ := op5807 hL
  let d := diamond_of_satisfies_axL_univ hL
  exact ⟨X ⊕ FedorchukDuplicate.Space d, inferInstance, inferInstance, inferInstance,
    fun h ↦ FedorchukDuplicate.not_weightAtMostContinuum (weightAtMostContinuum_sum_iff.mp h).2,
    fun h ↦ hc (countablyTightSpace_sum_iff.mp h).1,
    fun h ↦ (hasNontrivialConvergentSequence_sum_iff.mp h).elim hq
      FedorchukDuplicate.not_hasNontrivialConvergentSequence, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.LabelledEfimov
