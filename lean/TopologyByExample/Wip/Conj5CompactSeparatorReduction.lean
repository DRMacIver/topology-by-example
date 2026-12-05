/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5CompactSeparatorReductionPoint

/-!
# Removing compact countable separators

From a nontrivial metrizable biconnected space without a dispersion point,
removing at most one point eliminates all compact countable dispersion sets
and all compact countable separators. The resulting open subspace retains
nontriviality, biconnectedness, and absence of dispersion points. If the
original space is Polish, so is the resulting subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] [Nontrivial X] [BiconnectedSpace X]

omit [MetricSpace X] [Nontrivial X] [BiconnectedSpace X] in
private theorem image_compl_in_compl (F : Set X) (S : Set (Fᶜ : Set X)) :
    Subtype.val '' Sᶜ = (F ∪ Subtype.val '' S)ᶜ := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩ (hF | ⟨z, hz, heq⟩)
    · exact y.property hF
    · exact hy (Subtype.val_injective heq ▸ hz)
  · intro hx
    have hxF : x ∈ Fᶜ := fun h ↦ hx (Or.inl h)
    exact ⟨⟨x, hxF⟩, fun h ↦ hx (Or.inr ⟨⟨x, hxF⟩, h, rfl⟩), rfl⟩

/-- Removing at most one point eliminates all compact countable dispersion
sets while preserving nontriviality, biconnectedness, and absence of dispersion
points in a metrizable space. -/
theorem exists_compl_atMostOne_no_compact_countable_dispersion_set
    (hnd : ¬HasDispersionPoint X) :
    ∃ F : Set X, F.Subsingleton ∧ IsOpen Fᶜ ∧ Nontrivial (Fᶜ : Set X) ∧
      BiconnectedSpace (Fᶜ : Set X) ∧ ¬HasDispersionPoint (Fᶜ : Set X) ∧
      ∀ S : Set (Fᶜ : Set X), IsCompact S → S.Countable →
        ¬IsTotallyDisconnected Sᶜ := by
  classical
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  suffices ∃ F : Set X, F.Subsingleton ∧
      ∀ S : Set (Fᶜ : Set X), IsCompact S → S.Countable →
        ¬IsTotallyDisconnected Sᶜ by
    obtain ⟨F, hF, hprop⟩ := this
    obtain ⟨hconn, hnd'⟩ := isPreconnected_and_not_hasDispersionPoint_compl_finite hnd hF.finite
    exact ⟨F, hF, hF.finite.isClosed.isOpen_compl,
      hF.finite.infinite_compl.nontrivial.coe_sort,
      biconnectedSpace_of_isPreconnected hconn, hnd', hprop⟩
  by_cases hex : ∃ K : Set X, IsCompact K ∧ K.Countable ∧ IsTotallyDisconnected Kᶜ
  · obtain ⟨K, hKc, hKcount, hKt⟩ := hex
    obtain ⟨p, _, hp⟩ := exists_mem_every_compact_countable_dispersion_set hnd hKc hKcount hKt
    refine ⟨{p}, subsingleton_singleton, ?_⟩
    intro S hSc hScount hSt
    let M : Set X := Subtype.val '' S
    have hMc : IsCompact M := hSc.image continuous_subtypeVal
    have hMcount : M.Countable := hScount.image _
    have hpM : p ∉ M := by
      rintro ⟨x, _, hx⟩
      exact x.property (mem_singleton_iff.mpr hx)
    have hdisj : Disjoint ({p} : Set X) M := disjoint_singleton_left.mpr hpM
    have hMt : IsTotallyDisconnected ({p} ∪ M)ᶜ := by
      rw [← image_compl_in_compl]
      exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hSt
    rcases isTotallyDisconnected_compl_left_or_right_of_compact_countable_partition hnd
      (isCompact_singleton (x := p)) hMc (countable_singleton p) hMcount hdisj hMt with h | h
    · exact hnd ⟨p, h⟩
    · exact hpM (hp M hMc hMcount h)
  · refine ⟨∅, subsingleton_empty, ?_⟩
    intro S hSc hScount hSt
    apply hex
    refine ⟨Subtype.val '' S, hSc.image continuous_subtypeVal, hScount.image _, ?_⟩
    have htd : IsTotallyDisconnected ((∅ : Set X) ∪ Subtype.val '' S)ᶜ := by
      rw [← image_compl_in_compl]
      exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hSt
    simpa only [empty_union] using htd

/-- Removing at most one point from a nontrivial Polish biconnected space
without a dispersion point leaves a nontrivial Polish biconnected space
without dispersion points or compact countable separators. -/
theorem exists_compl_atMostOne_no_compact_countable_separator [PolishSpace X]
    (hnd : ¬HasDispersionPoint X) :
    ∃ F : Set X, F.Subsingleton ∧ IsOpen Fᶜ ∧ PolishSpace (Fᶜ : Set X) ∧
      Nontrivial (Fᶜ : Set X) ∧ BiconnectedSpace (Fᶜ : Set X) ∧
      ¬HasDispersionPoint (Fᶜ : Set X) ∧
      ∀ S : Set (Fᶜ : Set X), IsCompact S → S.Countable → ¬ClosedSeparator S := by
  obtain ⟨F, hF, hopen, hnontriv, hbic, hnd', hprop⟩ :=
    exists_compl_atMostOne_no_compact_countable_dispersion_set hnd
  let : Nontrivial (Fᶜ : Set X) := hnontriv
  let : BiconnectedSpace (Fᶜ : Set X) := hbic
  refine ⟨F, hF, hopen, hopen.polishSpace, hnontriv, hbic, hnd', ?_⟩
  intro S hSc hScount hsep
  exact hprop S hSc hScount
    (isTotallyDisconnected_compl_of_compact_countable_separator hnd' hSc hScount hsep)

end TopologyByExample
