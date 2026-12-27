/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionBasic

/-!
# Connected grids and dense enlargements

A grid counts as one connected piece even when the
coordinates indexing the fibres are disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{0}}

theorem connected_over {S U : Set X} (hs : IsPreconnected S) (hu : IsOpen U)
    (hsu : S ⊆ closure U) (hus : U ⊆ closure S) :
    IsPreconnected (toBase (J := ideal X κ) ⁻¹' S) := by
  apply IdealRefinement.isPreconnected hs
  rintro E he V hv ⟨x, hx, h⟩
  obtain ⟨z, hz⟩ := mem_closure_iff.mp (hsu h) V hv hx
  obtain ⟨p, hp, hp'⟩ := open_piece (hv.inter hu) ⟨z, hz⟩ (mem_ideal.mp he).1
  obtain ⟨q, ⟨hq, heq⟩, hq'⟩ := mem_closure_iff.mp (hus hp.2)
    (V \ closure E) (hv.sdiff isClosed_closure) ⟨hp.1, hp'⟩
  exact ⟨q, ⟨hq, hq'⟩, fun h ↦ heq (subset_closure h)⟩

theorem grid {U A : Set X} {V B : Set Y}
    (hu : IsPreconnected U) (hv : IsPreconnected V) (ha : A.Nonempty) (hb : B.Nonempty)
    (hau : A ⊆ U) (hbv : B ⊆ V) : IsPreconnected (A ×ˢ V ∪ U ×ˢ B) := by
  obtain ⟨x, hx⟩ := ha
  obtain ⟨y, hy⟩ := hb
  apply isPreconnected_of_forall (x, y)
  rintro ⟨a, b⟩ (⟨ha, h⟩ | ⟨h, hb⟩)
  · refine ⟨{a} ×ˢ V ∪ U ×ˢ {y}, union_subset_union
      (prod_mono (singleton_subset_iff.mpr ha) Subset.rfl)
      (prod_mono Subset.rfl (singleton_subset_iff.mpr hy)),
      .inr ⟨hau hx, rfl⟩, .inl ⟨rfl, h⟩, ?_⟩
    exact (isPreconnected_singleton.prod hv).union (a, y) ⟨rfl, hbv hy⟩ ⟨hau ha, rfl⟩
      (hu.prod isPreconnected_singleton)
  · refine ⟨{x} ×ˢ V ∪ U ×ˢ {b}, union_subset_union
      (prod_mono (singleton_subset_iff.mpr hx) Subset.rfl)
      (prod_mono Subset.rfl (singleton_subset_iff.mpr hb)),
      .inl ⟨rfl, hbv hy⟩, .inr ⟨h, rfl⟩, ?_⟩
    exact (isPreconnected_singleton.prod hv).union (x, b) ⟨rfl, hbv hb⟩ ⟨hau hx, rfl⟩
      (hu.prod isPreconnected_singleton)

end TopologyByExample.ThinDeletion
