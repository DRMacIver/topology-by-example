/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Colors

/-!
# The edge bound for subgraphs of a spherical triangulation

A region of triangles has at least three exposed edges whenever it has any, and each edge
belongs to at most two region boundaries. After joining regions along edges outside the
chosen subgraph, these inequalities and the Euler equation bound its number of edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.SphericalSurface

open Matching Surface

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}
  {A B : Finset (Finset V)} {f : Finset V → Finset V}

/-- The edge count for a triangulation of the sphere. -/
theorem edge_count (h : SphericalSurface K) : #(cells K 2) + 6 = 3 * #(cells K 1) := by
  have ht := card_cells_mul (by decide) h.paired
  rw [show Nat.choose 3 2 = 3 by decide] at ht
  have := h.euler
  omega

section Coloring

variable [DecidableEq V]

private theorem rim_lower (h : SphericalSurface K) (hsep : Separates K B f)
    (hc : 1 < #((cells K 3).image f)) (c : Finset V) (hcc : c ∈ (cells K 3).image f) :
    3 ≤ #{e ∈ B | e ∈ rim (region K f c)} := by
  have hr := region_subset K f c
  have hne : (region K f c).Nonempty := by
    obtain ⟨t, ht, htc⟩ := mem_image.mp hcc
    exact ⟨t, mem_filter.mpr ⟨ht, htc⟩⟩
  have hneq : region K f c ≠ cells K 3 := by
    intro heq
    apply hc.not_ge
    refine card_le_one.mpr ?_
    intro x hx y hy
    obtain ⟨t, ht, rfl⟩ := mem_image.mp hx
    obtain ⟨u, hu, rfl⟩ := mem_image.mp hy
    rw [← heq] at ht hu
    exact (mem_filter.mp ht).2.trans (mem_filter.mp hu).2.symm
  obtain ⟨e, he, hcount⟩ := h.connected _ hr hne hneq
  rw [filter_mem_eq_of_subset (hsep.rim_subset h c)]
  exact three_le_card_rim ((triangles K).mono hr) (h.thin.mono hr)
    ⟨e, (mem_cells.mp he).2, hcount⟩

private theorem rim_upper (h : SphericalSurface K) (e : Finset V) (he : e ∈ cells K 2) :
    #{c ∈ (cells K 3).image f | e ∈ rim (region K f c)} ≤ 2 := by
  have hsub : {c ∈ (cells K 3).image f | e ∈ rim (region K f c)}
      ⊆ (above (cells K 3) e).image f := by
    intro c hc
    obtain ⟨t, ht, het⟩ := (mem_rim.mp (mem_filter.mp hc).2).exists
    obtain ⟨htK, htc⟩ := mem_filter.mp ht
    exact mem_image.mpr ⟨t, mem_above.mpr ⟨htK, het⟩, htc⟩
  exact (card_le_card hsub).trans (card_image_le.trans (h.paired _ he).le)

private theorem color_bound (h : SphericalSurface K) (hB : B ⊆ cells K 2)
    (hsep : Separates K B f) (hc : 1 < #((cells K 3).image f)) :
    #((cells K 3).image f) * 3 ≤ #B * 2 := by
  let C := (cells K 3).image f
  calc
    _ = ∑ _c ∈ C, 3 := by rw [sum_const, Nat.nsmul_eq_mul]
    _ ≤ ∑ c ∈ C, #{e ∈ B | e ∈ rim (region K f c)} := sum_le_sum (h.rim_lower hsep hc)
    _ = ∑ e ∈ B, #{c ∈ C | e ∈ rim (region K f c)} := by
      simp only [card_eq_sum_ones, sum_filter]
      exact sum_comm
    _ ≤ ∑ _e ∈ B, 2 := sum_le_sum fun e he ↦ h.rim_upper e (hB he)
    _ = _ := by rw [sum_const, Nat.nsmul_eq_mul]

end Coloring

private theorem edge_estimate (h : SphericalSurface K)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 2)
    (hBA : ∀ e ∈ B, ∀ p ∈ cells K 1, p ⊆ e → p ∈ A) (ha : A.Nonempty) :
    #B + 6 ≤ 3 * #A ∨ #B + 1 ≤ #A := by
  classical
  obtain ⟨E, f, hBE, hE, hs, hsep, he⟩ := exists_regions h hB
  have hg := hs.card_bound hE hA ha hBE hBA
  by_cases hc : 1 < #((cells K 3).image f)
  · have := h.color_bound hB hsep hc
    omega
  omega

/-- A subgraph of the one-skeleton on at least three vertices has at most three
times as many edges as vertices less six. This bound is attained by the whole graph. -/
theorem subgraph_edges (h : SphericalSurface K)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 2)
    (hBA : ∀ e ∈ B, ∀ p ∈ cells K 1, p ⊆ e → p ∈ A) (hsize : 3 ≤ #A) :
    #B + 6 ≤ 3 * #A := by
  have := h.edge_estimate hA hB hBA (card_pos.mp (by omega))
  omega

/-- A bound valid also for subgraphs on fewer than three vertices. -/
theorem sparse (h : SphericalSurface K)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 2)
    (hBA : ∀ e ∈ B, ∀ p ∈ cells K 1, p ⊆ e → p ∈ A) :
    #B ≤ 3 * #A := by
  classical
  by_cases ha : A.Nonempty
  · have := h.edge_estimate hA hB hBA ha
    omega
  have hempty : B = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    intro e he
    obtain ⟨heK, _⟩ := mem_cells.mp (hB he)
    obtain ⟨x, hx⟩ := (K.isRelLowerSet_faces heK).1
    have hxK := (K.isRelLowerSet_faces heK).2 (singleton_subset_iff.mpr hx)
      (singleton_nonempty x)
    exact ha ⟨{x}, hBA e he _ (mem_cells.mpr ⟨hxK, card_singleton _⟩)
      (singleton_subset_iff.mpr hx)⟩
  rw [hempty, card_empty]
  exact Nat.zero_le _

end TopologyByExample.PL.SphericalSurface
