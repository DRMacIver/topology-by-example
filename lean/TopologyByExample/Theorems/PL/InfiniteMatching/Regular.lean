/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Link
public import TopologyByExample.Theorems.PL.Surface.Sphere
import TopologyByExample.Theorems.PL.Matching.Sparse

/-!
# Counting at vertices of a finite test family

The Hall inequalities for a selected family and its neighbours use the
link hypotheses only at vertices occurring in these families. This allows
us to work in finite restrictions of an infinite complex without making
any assumption on the links of the other vertices of the restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.InfiniteMatching

open Matching

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {A B C : Finset (Finset V)} {p t : Finset V}

/-- All vertices in the indicated family have spherical links. -/
def Regular (K : PreAbstractSimplicialComplex V) (A : Finset (Finset V)) : Prop :=
  ∀ s ∈ A, ∀ v ∈ s, SphericalSurface (link K {v})

theorem Regular.mono (h : Regular K A) (hs : B ⊆ A) : Regular K B :=
  fun s ht ↦ h s (hs ht)

/-- A point through which a selected face passes has spherical link. -/
theorem Regular.at_point (h : Regular K A) (hp : p ∈ cells K 1)
    (ha : (above A p).Nonempty) : SphericalSurface (link K p) := by
  obtain ⟨v, rfl⟩ := card_eq_one.mp (mem_cells.mp hp).2
  obtain ⟨s, hs⟩ := ha
  obtain ⟨hsA, hvs⟩ := mem_above.mp hs
  exact h s hsA v (singleton_subset_iff.mp hvs)

/-- A face all of whose vertices have spherical links has at most four vertices. -/
theorem rank_of_links (ht : t ∈ K) (h : ∀ v ∈ t, SphericalSurface (link K {v})) : #t ≤ 4 := by
  obtain ⟨v, hv⟩ := face_nonempty ht
  have he := card_erase_of_mem hv
  by_cases hsmall : #t ≤ 1
  · omega
  have hs : t.erase v ∈ link K {v} :=
    mem_link_singleton.mpr ⟨card_pos.mp (by omega), notMem_erase _ _, by rwa [insert_erase hv]⟩
  obtain ⟨s, _, h3, hts⟩ := (h v hv).pure _ hs
  have := card_le_card hts
  omega

/-- Each selected triangle has precisely two tetrahedral cofaces. -/
theorem Regular.paired (h : Regular K B) (ht : t ∈ B) (htK : t ∈ cells K 3) :
    #(above (cells K 4) t) = 2 := by
  obtain ⟨htK, h3⟩ := mem_cells.mp htK
  obtain ⟨v, hv⟩ := face_nonempty htK
  have he : #(t.erase v) = 2 := by rw [card_erase_of_mem hv, h3]
  have hs : t.erase v ∈ cells (link K {v}) 2 := mem_cells.mpr
    ⟨mem_link_singleton.mpr ⟨card_pos.mp (by rw [he]; decide), notMem_erase _ _,
      by rwa [insert_erase hv]⟩, he⟩
  have hi := (h t ht v hv).paired _ hs
  have hd := disjoint_singleton_right.mpr (notMem_erase v t)
  rwa [card_above_link K hd (by decide), singleton_union, insert_erase hv, card_singleton] at hi

/-- In a spherical link, any family of edges has at most three times as many
members as any family of vertices containing all their endpoints. We express
both families by their cofaces in the original complex. -/
theorem sparse_cofaces (h : SphericalSurface (link K p))
    (hB : B ⊆ above (cells K (#p + 2)) p) (hC : C ⊆ above (cells K (#p + 1)) p)
    (hBC : ∀ b ∈ B, ∀ c ∈ above (cells K (#p + 1)) p, c ⊆ b → c ∈ C) :
    #B ≤ 3 * #C := by
  rw [← card_image_sdiff hB, ← card_image_sdiff hC]
  refine h.sparse (image_sdiff_subset_cells hC (by decide))
    (image_sdiff_subset_cells hB (by decide)) ?_
  intro e he t ht hte
  obtain ⟨b, hb, rfl⟩ := mem_image.mp he
  have hpb := (mem_above.mp (hB hb)).2
  have hcb : p ∪ t ⊆ b := union_subset hpb (Subset.trans hte sdiff_subset)
  exact mem_image.mpr ⟨p ∪ t, hBC b hb _ (union_mem_above ht) hcb,
    union_sdiff_cancel_left (mem_cells.mp ht).1.2.1.symm⟩

/-- The full link has exactly three times as many edges as vertices less six. -/
theorem euler_at (hp : p ∈ cells K 1) (h : SphericalSurface (link K p)) :
    #(above (cells K 3) p) + 6 = 3 * #(above (cells K 2) p) := by
  have he := h.edge_count
  rwa [card_cells_link K p (by decide), card_cells_link K p (by decide),
    (mem_cells.mp hp).2] at he

/-- Sparsity for triangle and edge families at a point. -/
theorem sparse_at (hp : p ∈ cells K 1) (h : SphericalSurface (link K p))
    (hB : B ⊆ above (cells K 3) p) (hC : C ⊆ above (cells K 2) p)
    (hBC : ∀ b ∈ B, ∀ c ∈ above (cells K 2) p, c ⊆ b → c ∈ C) :
    #B ≤ 3 * #C := by
  apply sparse_cofaces h
  all_goals rw [(mem_cells.mp hp).2]
  · exact hB
  · exact hC
  · exact hBC

end TopologyByExample.PL.InfiniteMatching
