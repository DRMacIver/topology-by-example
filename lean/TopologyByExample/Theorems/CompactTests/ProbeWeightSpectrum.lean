/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeightExamples
public import TopologyByExample.Theorems.CompactTests.ProbeWeightMaps
import Mathlib.Topology.NatEmbedding
import TopologyByExample.Cardinals.MetricDensity

/-!
# Which cardinals occur as least probe weights?

Every minimum in a Hausdorff space is attained by a compactification of the
discrete naturals, all of whose infinite closed subsets have the same weight.
Thus a strictly intermediate minimum gives an Efimov compactification of weight
below the continuum. Conversely any infinite compact Hausdorff space of weight
below the continuum without an injective convergent sequence gives a strictly
intermediate minimum.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals Cardinals.Standard

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Under the continuum hypothesis a minimum can take only the two endpoint
values. No separation assumption is needed. -/
theorem leastWeight_dichotomy_of_ch (h : HasProbe X) (ch : (𝔠 : Cardinal.{u}) = ℵ₁) :
    leastWeight h = ℵ₀ ∨ leastWeight h = 𝔠 := by
  by_cases hs : HasNontrivialConvergentSequence X
  · exact .inl ((leastWeight_eq_aleph0_iff h).mpr hs)
  · exact .inr (le_antisymm (leastWeight_le_continuum h)
      (ch.trans_le (aleph_one_le_iff.mpr (aleph0_lt_leastWeight h hs))))

variable [T2Space X]

/-- The weight of a compact Hausdorff space admitting a probe is minimal precisely
when every infinite closed subspace has the full weight. -/
theorem leastWeight_eq_weight_iff [CompactSpace X] (h : HasProbe X) :
    leastWeight h = weight X ↔
      ∀ A : Set X, IsClosed A → A.Infinite → weight A = weight X := by
  have hm := isLeast_compact_weights h
  constructor
  · intro he A hc hi
    exact le_antisymm (weight_subtype_le A) (he.symm.trans_le (hm.2 ⟨A, hc.isCompact, hi, rfl⟩))
  · intro he
    obtain ⟨A, hc, hi, hw⟩ := hm.1
    exact hw.symm.trans (he A hc.isClosed hi)

/-- Every Hausdorff target with an infinite probe image contains a compactification
of the discrete naturals attaining the minimum, and all its infinite closed subsets
have that same weight. -/
theorem exists_minimal_compactification (h : HasProbe X) :
    ∃ A : Set X, IsCompact A ∧ (∃ f : ℕ → A, IsEmbedding f ∧ DenseRange f) ∧
      weight A = leastWeight h ∧
      ∀ B : Set A, IsClosed B → B.Infinite → weight B = weight A := by
  obtain ⟨S, hc, hi, hw⟩ := (isLeast_compact_weights h).1
  have := hi.to_subtype
  obtain ⟨g, hg⟩ := exists_topology_isEmbedding_nat S
  let e := (Subtype.val : S → X) ∘ g
  have he : IsEmbedding e := IsEmbedding.subtypeVal.comp hg
  let A := closure (range e)
  have hsub : A ⊆ S := closure_minimal (range_subset_iff.mpr fun n ↦ (g n).property) hc.isClosed
  have ha : IsCompact A := hc.of_isClosed_subset isClosed_closure hsub
  let f := Set.codRestrict e A (fun n ↦ subset_closure (mem_range_self n))
  have hf : IsEmbedding f := he.codRestrict _ _
  have hd : DenseRange f :=
    ((denseRange_inclusion_iff (s := range e) subset_closure).mpr subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion _)
  have : Infinite A := Infinite.of_injective f hf.injective
  have := isCompact_iff_compactSpace.mp ha
  have hp : HasProbe A := ⟨_, hasProbeAtMost_weight _⟩
  have hl := leastWeight_le_of_injective hp h continuous_subtypeVal Subtype.val_injective
  have hu : weight A ≤ leastWeight h := (weight_le_of_embedding (.inclusion hsub)).trans_eq hw
  refine ⟨A, ha, ⟨f, hf, hd⟩, le_antisymm hu (hl.trans (leastWeight_le_weight hp)), ?_⟩
  exact (leastWeight_eq_weight_iff hp).mp (le_antisymm (leastWeight_le_weight hp) (hu.trans hl))

/-- An exact criterion for a cardinal to occur as the minimum of a Hausdorff
target. The test on the right only uses compactifications and ordinary weights. -/
theorem exists_leastWeight_iff {κ : Cardinal.{u}} :
    (∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : T2Space Y) (h : HasProbe Y),
      leastWeight h = κ) ↔
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K),
      (∃ f : ℕ → K, IsEmbedding f ∧ DenseRange f) ∧ weight K = κ ∧
      ∀ B : Set K, IsClosed B → B.Infinite → weight B = weight K := by
  constructor
  · rintro ⟨Y, _, _, h, rfl⟩
    obtain ⟨A, hc, he, hw, hb⟩ := exists_minimal_compactification h
    exact ⟨A, inferInstance, isCompact_iff_compactSpace.mp hc, inferInstance, he, hw, hb⟩
  · rintro ⟨K, _, _, _, ⟨f, he, -⟩, rfl, hb⟩
    have : Infinite K := Infinite.of_injective f he.injective
    have h : HasProbe K := ⟨_, hasProbeAtMost_weight _⟩
    exact ⟨K, inferInstance, inferInstance, h, (leastWeight_eq_weight_iff h).mpr hb⟩

/-- A strictly intermediate minimum is attained by a compactification of ℕ
without an injective convergent sequence or an embedded copy of βℕ. -/
theorem exists_efimov_compactification (h : HasProbe X)
    (hl : ℵ₀ < leastWeight h) (hu : leastWeight h < 𝔠) :
    ∃ A : Set X, IsCompact A ∧ (∃ f : ℕ → A, IsEmbedding f ∧ DenseRange f) ∧
      weight A = leastWeight h ∧ ¬ HasNontrivialConvergentSequence A ∧ ¬ ContainsBetaNat A := by
  obtain ⟨A, hc, he, hw, -⟩ := exists_minimal_compactification h
  refine ⟨A, hc, he, hw, ?_, ?_⟩
  · intro hs
    exact hl.not_ge ((hasProbeAtMost_iff h).mp
      ((hasProbeAtMost_aleph0_iff.mpr hs).map_of_injective continuous_subtypeVal
        Subtype.val_injective))
  · intro hb
    obtain ⟨g, hg⟩ := hb.out
    have hlift := lift_weight_le_of_isInducing hg.isInducing
    rw [weight_betaNat, lift_continuum, lift_uzero, hw] at hlift
    exact hu.not_ge hlift

/-- Strictly intermediate minima occur precisely when some infinite compact
Hausdorff space below continuum weight has no injective convergent sequence. -/
theorem exists_intermediate_leastWeight_iff :
    (∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : T2Space Y) (h : HasProbe Y),
      ℵ₀ < leastWeight h ∧ leastWeight h < 𝔠) ↔
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K) (_ : Infinite K),
      weight K < 𝔠 ∧ ¬ HasNontrivialConvergentSequence K := by
  constructor
  · rintro ⟨Y, _, _, h, hl, hu⟩
    obtain ⟨A, hc, ⟨f, he, -⟩, hw, hs, -⟩ := exists_efimov_compactification h hl hu
    exact ⟨A, inferInstance, isCompact_iff_compactSpace.mp hc, inferInstance,
      Infinite.of_injective f he.injective, hw.trans_lt hu, hs⟩
  · rintro ⟨K, _, _, _, _, hu, hs⟩
    obtain ⟨h, hl, hw⟩ := exists_uncountable_leastWeight hs
    exact ⟨K, inferInstance, inferInstance, h, hl, hw.trans_lt hu⟩

end TopologyByExample.CondensedTopology.Weight
