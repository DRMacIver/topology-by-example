/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Deletion
public import TopologyByExample.Theorems.PL.Matching.Counting

/-!
# Euler characteristic of a punctured spherical surface

Count incident edge-triangle pairs at the deleted vertex in two ways.
Each edge contributes two triangles and each triangle contributes two edges.
Deletion thus removes equally many edges and triangles, and a single vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching Surface

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}
  {e t : Finset V} {v : V}

namespace Surface

/-- Faces removed by deleting a vertex are precisely its cofaces. -/
theorem card_cells_deletion (K : PreAbstractSimplicialComplex V) (v : V) (n : ℕ) :
    #(cells (deletion K v) n) + #(above (cells K n) {v}) = #(cells K n) := by
  classical
  have heq : cells (deletion K v) n = cells K n \ above (cells K n) {v} := by
    ext s
    rw [mem_sdiff, mem_cells_deletion, mem_above, singleton_subset_iff]
    exact and_congr_right fun h ↦ by rw [and_iff_right h]
  rw [heq]
  exact card_sdiff_add_card_eq_card (fun _ hs ↦ (mem_above.mp hs).1)

/-- A vertex lies on two edges in each incident triangle. -/
theorem incident_edges_in_triangle (h : t ∈ above (cells K 3) {v}) :
    #(below (above (cells K 2) {v}) t) = 2 := by
  classical
  obtain ⟨ht, hv⟩ := mem_above.mp h
  obtain ⟨htK, ht3⟩ := mem_cells.mp ht
  have hvt := singleton_subset_iff.mp hv
  have he2 : (t.erase v).card = 2 := by rw [card_erase_of_mem hvt, ht3]
  have heq : below (above (cells K 2) {v}) t = (t.powersetCard 2).erase (t.erase v) := by
    ext e
    rw [mem_erase, mem_powersetCard, mem_below, mem_above, mem_cells, singleton_subset_iff]
    constructor
    · rintro ⟨⟨⟨_, he⟩, hv'⟩, het⟩
      exact ⟨fun h' ↦ notMem_erase _ _ (h' ▸ hv'), het, he⟩
    · rintro ⟨hne, het, he⟩
      refine ⟨⟨⟨face_of_subset htK het (card_pos.mp (by rw [he]; decide)), he⟩, ?_⟩, het⟩
      by_contra hve
      exact hne (opposite_eq ht3 he het hvt hve).symm
  rw [heq, card_erase_of_mem (mem_powersetCard.mpr ⟨erase_subset _ _, he2⟩),
    card_powersetCard, ht3]
  decide

end Surface

namespace SphericalSurface

/-- At every vertex the numbers of incident edges and triangles agree. -/
theorem edges_eq_triangles (h : SphericalSurface K) (v : V) :
    #(above (cells K 2) {v}) = #(above (cells K 3) {v}) := by
  have hval : ∀ e ∈ above (cells K 2) {v}, #(above (above (cells K 3) {v}) e) = 2 := by
    intro e he
    obtain ⟨heK, hve⟩ := mem_above.mp he
    have heq : above (above (cells K 3) {v}) e = above (cells K 3) e := by
      ext t
      rw [mem_above, mem_above, mem_above]
      exact ⟨fun g ↦ ⟨g.1.1, g.2⟩, fun g ↦ ⟨⟨g.1, Subset.trans hve g.2⟩, g.2⟩⟩
    rw [heq, h.paired _ heK]
  have hs := sum_above_eq_sum_below (above (cells K 2) {v}) (above (cells K 3) {v})
  rw [sum_congr rfl hval, sum_congr rfl (fun _ ht ↦ incident_edges_in_triangle ht),
    sum_const, sum_const, Nat.nsmul_eq_mul, Nat.nsmul_eq_mul] at hs
  omega


/-- A vertex deletion in a spherical surface has Euler characteristic one. -/
theorem deletion_euler (h : SphericalSurface K) (hv : {v} ∈ K) :
    #(cells (deletion K v) 1) + #(cells (deletion K v) 3) =
      #(cells (deletion K v) 2) + 1 := by
  have h1 : above (cells K 1) {v} = {{v}} := by
    ext e
    rw [mem_singleton, mem_above, mem_cells]
    exact ⟨fun g ↦ (eq_of_subset_of_card_le g.2
      (by rw [g.1.2, card_singleton])).symm,
      by rintro rfl; exact ⟨⟨hv, card_singleton _⟩, Subset.rfl⟩⟩
  have hv' := card_cells_deletion K v 1
  rw [h1, card_singleton] at hv'
  have he := card_cells_deletion K v 2
  have hf := card_cells_deletion K v 3
  have := h.edges_eq_triangles v
  have := h.euler
  omega

end SphericalSurface

end TopologyByExample.PL
