/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram

/-!
# Luzin sets and uncountable families in Polish spaces

Transfer existence of Luzin sets along a dense Gδ embedding. In the
absence of Luzin sets, every uncountable indexed family in a crowded
Polish space has uncountably many terms in one closed nowhere dense
set, even when the indexing map has repeated values.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SetTheory

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [PolishSpace X]

/-- Existence of a Luzin subset is independent of the choice of nonempty
crowded Polish space. -/
theorem exists_luzin_iff (hc : ¬ HasIsolatedPoint X) :
    (∃ L : Set X, IsLuzinSet L) ↔ ExistsLuzinSet := by
  obtain ⟨e, he, hd, hg⟩ := exists_isEmbedding_baire_dense_gdelta (P := X) hc
  constructor
  · rintro ⟨L, hl, hm⟩
    refine ⟨e ⁻¹' L, fun h ↦ hl ?_, fun M hn ↦ ?_⟩
    · have ht := hm _ (isMeagre_compl_of_dense_isGδ hd hg)
      refine (ht.union (h.image e)).mono fun x hx ↦ ?_
      by_cases hr : x ∈ range e
      · obtain ⟨y, rfl⟩ := hr
        exact .inr ⟨y, hx, rfl⟩
      exact .inl ⟨hx, hr⟩
    · refine ((hm _ (he.isInducing.isMeagre_image hn)).preimage he.injective).mono ?_
      intro x hx
      exact ⟨hx.1, mem_image_of_mem e hx.2⟩
  rintro ⟨L, hl, hm⟩
  refine ⟨e '' L, fun h ↦ hl (countable_of_injective_of_countable_image he.injective.injOn h),
    fun M hn ↦ ((hm _ (isMeagre_preimage_of_isEmbedding_dense he hd hn)).image e).mono ?_⟩
  rintro _ ⟨⟨y, hy, rfl⟩, h⟩
  exact ⟨y, ⟨hy, h⟩, rfl⟩

/-- Thin an uncountable indexed family into one closed nowhere dense set. -/
theorem uncountable_nowhere_dense (h : ¬ ExistsLuzinSet) (hc : ¬ HasIsolatedPoint X)
    {α : Type*} {A : Set α} (hu : ¬ A.Countable) (f : α → X) :
    ∃ F : Set X, IsClosed F ∧ IsNowhereDense F ∧ ¬ (A ∩ f ⁻¹' F).Countable := by
  by_contra! hn
  have small {M : Set X} (hm : IsMeagre M) : (A ∩ f ⁻¹' M).Countable := by
    obtain ⟨S, hd, ht, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
    refine (ht.biUnion (fun V hv ↦ hn (closure V) isClosed_closure (hd V hv).closure)).mono ?_
    intro x hx
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (hs hx.2)
    exact mem_iUnion₂.mpr ⟨V, hv, hx.1, subset_closure hy⟩
  refine h ((exists_luzin_iff hc).mp ⟨f '' A, fun ht ↦ hu ?_, fun M hm ↦ ?_⟩)
  · have hm : IsMeagre (f '' A) := by
      have hd (x : X) : IsNowhereDense ({x} : Set X) :=
        (isClosed_isNowhereDense_iff_compl.mpr ⟨isClosed_singleton.isOpen_compl,
          dense_compl_singleton_iff_not_open.mpr (fun h ↦ hc ⟨x, h⟩)⟩).2
      exact (isMeagre_biUnion ht fun x _ ↦ (hd x).isMeagre).mono
        fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, rfl⟩
    refine (small hm).mono ?_
    intro x hx
    exact ⟨hx, mem_image_of_mem _ hx⟩
  refine ((small hm).image f).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, h⟩
  exact ⟨x, ⟨hx, h⟩, rfl⟩

end TopologyByExample.SetTheory
