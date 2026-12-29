/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Hall
public import TopologyByExample.Theorems.PL.Surface.Sphere
import TopologyByExample.Theorems.PL.Matching.Link
import TopologyByExample.Theorems.PL.Matching.Sparse

/-!
# Matching the faces of a triangulated three-manifold

Spherical vertex links give the rank bound and triangle multiplicities, as well as
the full and partial edge counts in each link. This yields a perfect matching of
the nonempty faces of the complex along cover relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}

namespace Matching

omit [DecidableEq V] in
private theorem through_vertex {s : Finset V} (hs : s ∈ K) :
    ∃ p ∈ cells K 1, p ⊆ s := by
  obtain ⟨x, hx⟩ := face_nonempty hs
  have hsub := singleton_subset_iff.mpr hx
  exact ⟨{x}, mem_cells.mpr ⟨face_of_subset hs hsub (singleton_nonempty _), card_singleton _⟩,
    hsub⟩

/-- A complex with spherical vertex links has dimension at most three. -/
theorem rank_le_four_of_links (h : ∀ p ∈ cells K 1, SphericalSurface (link K p))
    (s : Finset V) (hs : s ∈ K) : s.card ≤ 4 := by
  obtain ⟨p, hp, hps⟩ := through_vertex hs
  have hp1 := (mem_cells.mp hp).2
  by_cases hsmall : #s ≤ 1
  · omega
  have hd : #(s \ p) = #s - #p := card_sdiff_of_subset hps
  have hm : s \ p ∈ link K p :=
    ⟨card_pos.mp (by omega), disjoint_sdiff_self_left, by rw [union_sdiff_of_subset hps]; exact hs⟩
  obtain ⟨t, _, ht3, hst⟩ := (h p hp).pure _ hm
  have := card_le_card hst
  omega

/-- Every triangle is included in exactly two tetrahedra if all vertex links
are spherical. -/
theorem paired_of_links (h : ∀ p ∈ cells K 1, SphericalSurface (link K p))
    (t : Finset V) (ht : t ∈ cells K 3) : #(above (cells K 4) t) = 2 := by
  obtain ⟨p, hp, hpt⟩ := through_vertex (mem_cells.mp ht).1
  have hp1 := (mem_cells.mp hp).2
  have ht' : t ∈ above (cells K (#p + 2)) p := by
    rw [hp1]
    exact mem_above.mpr ⟨ht, hpt⟩
  have hpair := (h p hp).paired _ (sdiff_mem_cells ht' (by decide))
  rw [card_above_link K disjoint_sdiff_self_left (by decide), union_sdiff_of_subset hpt,
    hp1] at hpair
  exact hpair

private theorem sparse_of_link {p : Finset V} (hp : p ∈ cells K 1)
    (h : SphericalSurface (link K p))
    (B C : Finset (Finset V)) (hB : B ⊆ above (cells K 3) p) (hC : C ⊆ above (cells K 2) p)
    (hBC : ∀ b ∈ B, ∀ c ∈ above (cells K 2) p, c ⊆ b → c ∈ C) : #B ≤ 3 * #C := by
  have hp1 := (mem_cells.mp hp).2
  have hB' : B ⊆ above (cells K (#p + 2)) p := by rw [hp1]; exact hB
  have hC' : C ⊆ above (cells K (#p + 1)) p := by rw [hp1]; exact hC
  rw [← card_image_sdiff hB, ← card_image_sdiff hC]
  refine h.sparse (image_sdiff_subset_cells hC' (by decide))
    (image_sdiff_subset_cells hB' (by decide)) ?_
  intro e he t ht hte
  obtain ⟨b, hb, rfl⟩ := mem_image.mp he
  have hpt := union_mem_above ht
  rw [hp1] at hpt
  have hpb := (mem_above.mp (hB hb)).2
  have hptb : p ∪ t ⊆ b := union_subset hpb (Subset.trans hte sdiff_subset)
  exact mem_image.mpr ⟨p ∪ t, hBC b hb _ hpt hptb,
    union_sdiff_cancel_left (mem_cells.mp ht).1.2.1.symm⟩

/-- The numerical matching conditions hold for a complex with spherical vertex links. -/
theorem ThreeCounts.of_spherical_links (h : ∀ p ∈ cells K 1, SphericalSurface (link K p)) :
    ThreeCounts K where
  rank := rank_le_four_of_links h
  paired := paired_of_links h
  euler p hp := by
    have he := (h p hp).edge_count
    rw [card_cells_link K p (by decide), card_cells_link K p (by decide),
      (mem_cells.mp hp).2] at he
    exact he
  sparse p hp := sparse_of_link hp (h p hp)

end Matching

/-- A finite simplicial complex with spherical vertex links has a perfect matching
of the nonempty faces by pairs differing in one vertex. -/
theorem exists_face_matching_of_spherical_links (K : PreAbstractSimplicialComplex V)
    (h : ∀ v : V, {v} ∈ K → SphericalSurface (link K {v})) :
    ∃ m : K.faces → K.faces, Function.Involutive m ∧ ∀ i, i ⋖ m i ∨ m i ⋖ i := by
  apply exists_face_matching K
  apply ThreeCounts.of_spherical_links
  intro p hp
  obtain ⟨hpK, hp1⟩ := mem_cells.mp hp
  obtain ⟨v, rfl⟩ := card_eq_one.mp hp1
  exact h v hpK

end TopologyByExample.PL
