/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTracePresentation
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation

/-!
# Separation in a γℕ-space

The old copy of the first uncountable ordinal restricts each disjoint
pair of closed sets. One member of the pair splits into a compact set
and a clopen set of isolated integers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.Presentation

open Set Filter Topology FranklinRajagopalanInitial

variable {X X' Y : Type} [TopologicalSpace X] [TopologicalSpace X'] [TopologicalSpace Y]

/-- Changing the labelling of the remainder. -/
def along (P : Presentation X Y) (e : X' ≃ₜ X) : Presentation X' Y where
  old := P.old ∘ e
  added := P.added
  embedding := P.embedding.comp e.isClosedEmbedding
  inj := P.inj
  apart _ _ := P.apart _ _
  covers y := by
    rcases P.covers y with ⟨x, rfl⟩ | h
    · exact Or.inl ⟨e.symm x, congrArg _ (e.apply_symm_apply x)⟩
    exact Or.inr h
  isolated := P.isolated
  dense := P.dense

theorem countably_paracompact [CountablyCompactSpace X] (P : Presentation X Y) :
    CountablyParacompactSpace Y := by
  refine countablyParacompactSpace_of_isCountablyCompact (K := range P.old) ?_ ?_
  · rw [← image_univ]
    exact (isCountablyCompact_univ_iff.mpr inferInstance).image P.embedding.continuous
  intro y hy
  obtain ⟨n, rfl⟩ := (P.covers y).resolve_left hy
  exact P.isolated n

variable (P : Presentation OmegaOne Y) {A B : Set Y}

theorem disjoint_bound (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    BddAbove (P.old ⁻¹' A) ∨ BddAbove (P.old ⁻¹' B) := by
  have he := isClosedEmbedding_indexPoint
  have h := exists_forall_le_of_disjoint
    (he.isClosedMap _ (ha.preimage P.embedding.continuous))
    (he.isClosedMap _ (hb.preimage P.embedding.continuous))
    (Disjoint.image (hd.preimage P.old) he.injective.injOn (subset_univ _) (subset_univ _))
  rcases h with ⟨a, h⟩ | ⟨b, h⟩
  · exact Or.inl ⟨a, fun x hx ↦ h x (mem_image_of_mem _ hx)⟩
  exact Or.inr ⟨b, fun x hx ↦ h x (mem_image_of_mem _ hx)⟩

variable [T2Space Y] [LocallyCompactSpace Y]

theorem separated (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    (h : BddAbove (P.old ⁻¹' A)) : SeparatedNhds A B := by
  obtain ⟨a, h⟩ := h
  obtain ⟨K, hc, ho, he⟩ := P.lift (OmegaOne.isCompact_Iic a) (OmegaOne.isOpen_Iic a)
  have hs : IsOpen (A \ K) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases P.covers y with ⟨x, rfl⟩ | ⟨n, rfl⟩
    · exact (hy.2 (he.symm.subset (h hy.1))).elim
    exact mem_of_superset ((P.isolated n).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  have hsep := separatedNhds_union_of_isCompact_of_isClopen
    (hc.of_isClosed_subset (ha.inter hc.isClosed) inter_subset_right)
    ⟨ha.sdiff ho, hs⟩ hb (hd.mono_left inter_subset_left) (hd.mono_left sdiff_subset)
  rwa [inter_union_sdiff] at hsep

include P in
theorem normal : NormalSpace Y where
  normal _ _ ha hb hd := by
    rcases P.disjoint_bound ha hb hd with h | h
    · exact P.separated ha hb hd h
    exact (P.separated hb ha hd.symm h).symm

end TopologyByExample.CompactTraces.Presentation
