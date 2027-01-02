/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Resolution
public import TopologyByExample.Theorems.AlphaFibres.Comparison
import all TopologyByExample.Theorems.AlphaMoving.Quotients

/-!
# Separable fibres after resolving one point

Project a compact separable set to the old space and include the
old point at infinity. Its full preimage differs from the original
set by an open subset of the new compact metrizable fibre. Hence
only countably many additional tests are needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint TopologicalSpace

namespace TopologyByExample.Alpha.Resolution

variable {Y K : Type} [TopologicalSpace Y] [TopologicalSpace K] {r : Y → K}

omit [TopologicalSpace Y] [TopologicalSpace K] in
private theorem full_preimage (G : Set (Source r)) :
    project r ⁻¹' insert ∞ (project r '' G) = (project r ⁻¹' {∞}) ∪ G := by
  ext a
  refine ⟨fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_, ?_⟩
  · obtain ⟨b, hb, he⟩ := (show project r a ∈ insert ∞ (project r '' G) from h).resolve_left hn
    have hab := injective_away r hn (by rw [mem_compl_iff, mem_preimage, he]; exact hn) he.symm
    exact hab.symm ▸ hb
  exact fun h ↦ h.imp_right (mem_image_of_mem _)

variable [CompactSpace K] [MetrizableSpace K]

private theorem edge_diff {G : Set (Source r)} (hg : IsClosed G) :
    IsSigmaCompact ((project r ⁻¹' {∞}) \ G) := by
  have he : (project r ⁻¹' {∞}) \ G = edge r '' (edge r ⁻¹' G)ᶜ := by
    rw [fibre]
    ext a
    constructor
    · rintro ⟨⟨t, rfl⟩, ht⟩
      exact ⟨t, ht, rfl⟩
    rintro ⟨t, ht, rfl⟩
    exact ⟨mem_range_self _, ht⟩
  rw [he]
  apply IsSigmaCompact.image (embedding r).continuous
  obtain ⟨U, hu, he⟩ := (hg.preimage (embedding r).continuous).isGδ.eq_iInter_nat
  rw [he, compl_iInter]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hu n).isClosed_compl.isCompact

variable [T2Space Y] [WeaklyLocallyCompactSpace Y] [Nonempty K] {k : Kind}

/-- It suffices to test the old compactum on compact separable sets
containing infinity. Separability is witnessed inside each set. -/
theorem lift_separable (hr : Continuous r)
    (h : ∀ H D : Set (OnePoint Y), IsCompact H → ∞ ∈ H → D.Countable → D ⊆ H →
      H ⊆ closure D → Selects k (Collapse.mk H ∞)) :
    SeparableImages k (Source r) := by
  have := compact hr
  let p := project r
  have hp : IsProperMap p :=
    (show Continuous p from continuous_fst.comp continuous_subtypeVal).isProperMap
  apply (fibreImages_iff (C := fun A _ ↦ SeparableSpace A) (fun _ ↦ inferInstance)).mpr
  intro G hg _ hG a ha
  obtain ⟨B, hb, hd⟩ := exists_countable_dense G
  let H := insert ∞ (p '' G)
  let D := insert ∞ ((p ∘ Subtype.val) '' B)
  have hi : ∞ ∈ H := mem_insert _ _
  have hh : IsCompact H := (hg.image hp.continuous).insert _
  have hs : D ⊆ H := insert_subset_insert (by
    rintro _ ⟨g, _, rfl⟩
    exact mem_image_of_mem p g.property)
  have hD : H ⊆ closure D := by
    refine insert_subset (subset_closure (mem_insert _ _)) ?_
    rintro _ ⟨x, hx, rfl⟩
    exact closure_mono (subset_insert _ _) (image_closure_subset_closure_image
      (hp.continuous.comp continuous_subtypeVal) ⟨⟨x, hx⟩, hd _, rfl⟩)
  have ht := h H D hh hi ((hb.image _).insert _) hs hD
  let q := Collapse.mk H ∘ p
  have he : q ⁻¹' {Collapse.mk H ∞} = (p ⁻¹' {∞}) ∪ G := by
    rw [show q = Collapse.mk H ∘ p from rfl, preimage_comp, collapse_fibre hi]
    exact full_preimage G
  have hq : InjOn q (q ⁻¹' {Collapse.mk H ∞})ᶜ := by
    intro x hx y hy hxy
    have hn : p x ∉ H := fun h ↦ hx (Collapse.mk_eq_mk_of_mem h hi)
    rw [he] at hx hy
    exact injective_away r (fun h ↦ hx (.inl h)) (fun h ↦ hy (.inl h))
      (Collapse.eq_of_mk_eq_mk_of_notMem hxy hn)
  refine Fibres.compare_sigma (Collapse.continuous_mk.comp hp.continuous)
    ((Collapse.isClosedMap_mk hh.isClosed).comp hp.isClosedMap)
    (Collapse.surjective_mk.comp (onto r)) hq ?_ Collapse.continuous_mk
    (Collapse.isClosedMap_mk hg.isClosed) Collapse.surjective_mk ?_ ?_ ?_ ht
  · rw [he]
    exact (hp.isCompact_preimage isCompact_singleton).union hg
  · rw [collapse_fibre ha]
    exact hg
  · rw [collapse_fibre ha, he]
    exact fun _ hx ↦ (hx.2 (.inr hx.1)).elim
  rw [collapse_fibre ha, he, union_sdiff_right]
  exact edge_diff hg.isClosed

end TopologyByExample.Alpha.Resolution
