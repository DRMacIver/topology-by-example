/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Counting

/-!
# Hall bounds from numerical conditions on links

The two classes consist of vertices and triangles on one side and edges and tetrahedra
on the other. For any family of triangles, count their incident edges one vertex at a time.
At each selected vertex, every incident edge is available. Euler's formula in its link
strengthens the bound there by six, enough to pay for that vertex in Hall's inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}

/-- Numerical conditions on a three-dimensional complex. The last two fields say
that each vertex link has three times as many edges as vertices less six,
and each of its subgraphs has at most three times as many edges as vertices. -/
structure ThreeCounts (K : PreAbstractSimplicialComplex V) : Prop where
  /-- All faces have dimension at most three. -/
  rank : ∀ s ∈ K, s.card ≤ 4
  /-- Every triangle is a facet of two tetrahedra. -/
  paired : ∀ s ∈ cells K 3, #(above (cells K 4) s) = 2
  /-- The Euler equation in each vertex link. -/
  euler : ∀ p ∈ cells K 1, #(above (cells K 3) p) + 6 = 3 * #(above (cells K 2) p)
  /-- The edge bound for subgraphs of vertex links. -/
  sparse : ∀ p ∈ cells K 1, ∀ B C : Finset (Finset V), B ⊆ above (cells K 3) p →
    C ⊆ above (cells K 2) p →
    (∀ b ∈ B, ∀ c ∈ above (cells K 2) p, c ⊆ b → c ∈ C) → #B ≤ 3 * #C

variable {A B C D : Finset (Finset V)}

omit [Finite V] in
/-- Restricting to selected faces does not change the cofaces at a point if all
the ambient cofaces were selected. -/
theorem above_eq_of_subset {p : Finset V} (hA : A ⊆ B)
    (h : ∀ b ∈ B, p ⊆ b → b ∈ A) :
    above A p = above B p := by
  refine Subset.antisymm (above_mono hA p) (fun b hb ↦ ?_)
  obtain ⟨hbB, hpb⟩ := mem_above.mp hb
  exact mem_above.mpr ⟨h b hbB hpb, hpb⟩

namespace ThreeCounts

private theorem vertex_bound [DecidableEq V] (h : ThreeCounts K)
    (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2)
    (hAC : ∀ a ∈ A, ∀ c ∈ cells K 2, a ⊆ c → c ∈ C)
    (hBC : ∀ b ∈ B, ∀ c ∈ cells K 2, c ⊆ b → c ∈ C)
    (p : Finset V) (hp : p ∈ cells K 1) :
    #(above B p) + (if p ∈ A then 6 else 0) ≤ 3 * #(above C p) := by
  by_cases hpA : p ∈ A
  · rw [ite_eq_left hpA, above_eq_of_subset hC (hAC p hpA), ← h.euler p hp]
    exact Nat.add_le_add_right (card_le_card (above_mono hB p)) _
  rw [ite_eq_right hpA, Nat.add_zero]
  refine h.sparse p hp _ _ (above_mono hB p) (above_mono hC p) ?_
  intro b hb c hc hcb
  obtain ⟨hc2, hpc⟩ := mem_above.mp hc
  exact mem_above.mpr ⟨hBC b (mem_above.mp hb).1 c hc2 hcb, hpc⟩

private theorem edge_bound (h : ThreeCounts K)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2)
    (hAC : ∀ a ∈ A, ∀ c ∈ cells K 2, a ⊆ c → c ∈ C)
    (hBC : ∀ b ∈ B, ∀ c ∈ cells K 2, c ⊆ b → c ∈ C) :
    #B * 3 + #A * 6 ≤ 3 * (#C * 2) := by
  classical
  have ha : (cells K 1).filter (· ∈ A) = A := by
    ext a
    rw [mem_filter, and_iff_right_of_imp (fun h ↦ hA h)]
  have hs := sum_le_sum (h.vertex_bound hB hC hAC hBC)
  rw [sum_add_distrib, ← sum_filter, ha, sum_const, Nat.nsmul_eq_mul,
    ← Finset.mul_sum, sum_above hB (by decide), sum_above hC (by decide),
    Nat.choose_one_right, Nat.choose_one_right] at hs
  exact hs

private theorem tetrahedron_bound (h : ThreeCounts K) (hB : B ⊆ cells K 3)
    (hD : D ⊆ cells K 4) (hBD : ∀ b ∈ B, ∀ d ∈ cells K 4, b ⊆ d → d ∈ D) :
    #B * 2 ≤ #D * 4 := by
  calc
    _ = ∑ _b ∈ B, 2 := by rw [sum_const, Nat.nsmul_eq_mul]
    _ = ∑ b ∈ B, #(above D b) := by
      refine sum_congr rfl fun b hb ↦ ?_
      rw [above_eq_of_subset hD (hBD b hb), h.paired b (hB hb)]
    _ ≤ ∑ b ∈ cells K 3, #(above D b) := sum_le_sum_of_subset hB
    _ = #D * 4 := by rw [sum_above hD (by decide)]; rfl

/-- Hall's inequality for any selection of vertices and triangles, allowing
arbitrary supersets of their incident edges and tetrahedra. -/
theorem hall (h : ThreeCounts K)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2) (hD : D ⊆ cells K 4)
    (hAC : ∀ a ∈ A, ∀ c ∈ cells K 2, a ⊆ c → c ∈ C)
    (hBC : ∀ b ∈ B, ∀ c ∈ cells K 2, c ⊆ b → c ∈ C)
    (hBD : ∀ b ∈ B, ∀ d ∈ cells K 4, b ⊆ d → d ∈ D) :
    #A + #B ≤ #C + #D := by
  have := h.edge_bound hA hB hC hAC hBC
  have := h.tetrahedron_bound hB hD hBD
  omega

/-- Even-dimensional and odd-dimensional faces are equinumerous. -/
theorem balanced (h : ThreeCounts K) :
    #(cells K 1) + #(cells K 3) = #(cells K 2) + #(cells K 4) := by
  have he := sum_congr rfl h.euler
  rw [sum_add_distrib, ← Finset.mul_sum, sum_const, Nat.nsmul_eq_mul,
    sum_above (Subset.refl (cells K 3)) (by decide),
    sum_above (Subset.refl (cells K 2)) (by decide),
    Nat.choose_one_right, Nat.choose_one_right] at he
  have ht := card_cells_mul (by decide) h.paired
  rw [show Nat.choose 4 3 = 4 by decide] at ht
  omega

end ThreeCounts

end TopologyByExample.PL.Matching
