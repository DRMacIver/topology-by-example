/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# The Volterra properties in open subspaces

To extend a dense Gδ set from an open set, adjoin the complement of the
closure of the open set. The resulting dense Gδ set has the original set
as its trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace VolterraSpace

/-- Open embeddings preserve Gδ sets. -/
theorem image_isGδ {f : X → Y} (hf : IsOpenEmbedding f) {A : Set X} (ha : IsGδ A) :
    IsGδ (f '' A) := by
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  rw [hf.injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ hf.isOpenMap _ (hu n)

private theorem extend {f : X → Y} (hf : IsOpenEmbedding f) {A : Set X} (ha : Dense A)
    (ga : IsGδ A) : ∃ B : Set Y, Dense B ∧ IsGδ B ∧ f ⁻¹' B = A := by
  let B := f '' A ∪ (closure (range f))ᶜ
  refine ⟨B, ?_, (image_isGδ hf ga).union isClosed_closure.isOpen_compl.isGδ, ?_⟩
  · intro y
    by_cases hy : y ∈ closure (range f)
    · have hs : range f ⊆ closure B := by
        rintro _ ⟨x, rfl⟩
        exact closure_mono subset_union_left (hf.isEmbedding.isInducing.dense_iff.mp ha x)
      exact closure_minimal hs isClosed_closure hy
    exact subset_closure (Or.inr hy)
  ext x
  have hx : f x ∈ closure (range f) := subset_closure (mem_range_self _)
  simp [B, preimage_union, preimage_image_eq _ hf.injective, hx]

/-- Every open subspace of a Volterra space is Volterra. -/
theorem of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : VolterraSpace Y) :
    VolterraSpace X := by
  intro A B da ga db gb
  obtain ⟨U, du, gu, ha⟩ := extend hf da ga
  obtain ⟨V, dv, gv, hb⟩ := extend hf db gb
  rw [← ha, ← hb, ← preimage_inter]
  exact (h U V du gu dv gv).preimage hf.isOpenMap

/-- A dense open subspace detects the Volterra property. -/
theorem dense_open_iff {f : X → Y} (hf : IsOpenEmbedding f) (hd : DenseRange f) :
    VolterraSpace Y ↔ VolterraSpace X :=
  ⟨of_isOpenEmbedding hf, map hf.continuous hf.isOpenMap hd⟩

/-- A space is Volterra exactly when every nonempty open subspace is weakly Volterra. -/
theorem iff_weakly_open : VolterraSpace X ↔
    ∀ U : Set X, IsOpen U → U.Nonempty → WeaklyVolterraSpace U := by
  constructor
  · intro h U hu hn
    have : Nonempty U := hn.to_subtype
    exact (h.of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal).weakly
  intro h A B da ga db gb
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx⟩ := h U hu hn _ _ (da.preimage hu.isOpenMap_subtypeVal)
    (ga.preimage continuous_subtypeVal) (db.preimage hu.isOpenMap_subtypeVal)
    (gb.preimage continuous_subtypeVal)
  exact ⟨x.val, x.property, hx⟩

end VolterraSpace

/-- The weak Volterra property is unchanged on passing to a dense open subspace. -/
theorem WeaklyVolterraSpace.dense_open_iff {f : X → Y} (hf : IsOpenEmbedding f)
    (hd : DenseRange f) : WeaklyVolterraSpace Y ↔ WeaklyVolterraSpace X := by
  refine ⟨fun h A B da ga db gb ↦ ?_, map hf.continuous hf.isOpenMap⟩
  have ha : Dense (f '' A) := hd.dense_of_mapsTo hf.continuous da (mapsTo_image _ _)
  have hb : Dense (f '' B) := hd.dense_of_mapsTo hf.continuous db (mapsTo_image _ _)
  obtain ⟨_, ⟨x, hx, rfl⟩, y, hy, he⟩ := h _ _ ha (VolterraSpace.image_isGδ hf ga)
    hb (VolterraSpace.image_isGδ hf gb)
  exact ⟨x, hx, hf.injective he ▸ hy⟩

/-- Any open subspace of an almost P-space is almost P. -/
theorem AlmostPSpace.of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (h : AlmostPSpace Y) : AlmostPSpace X := by
  intro A ga hn
  obtain ⟨y, hy⟩ := h _ (VolterraSpace.image_isGδ hf ga) (hn.image f)
  obtain ⟨x, _, rfl⟩ := interior_subset hy
  have hi : x ∈ f ⁻¹' interior (f '' A) := hy
  rw [hf.isOpenMap.preimage_interior_eq_interior_preimage hf.continuous,
    preimage_image_eq _ hf.injective] at hi
  exact ⟨x, hi⟩

end TopologyByExample
