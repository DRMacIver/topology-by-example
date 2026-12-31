/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.InfiniteMatching.Regular
public import TopologyByExample.Theorems.PL.Matching.Bounds

/-!
# Incidence bounds in both directions

If all edges of the selected triangles are included, sparsity in the
vertex links bounds the number of triangles. In the opposite direction,
if all triangles on the selected edges are included, apply sparsity to
the complementary subgraphs in those links and subtract from Euler's
equality for the full links.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.InfiniteMatching

open Matching

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {A B C D : Finset (Finset V)}

private theorem forward_point (hA' : Regular K A) (hB' : Regular K B)
    (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2)
    (hAC : ∀ a ∈ A, ∀ c ∈ cells K 2, a ⊆ c → c ∈ C)
    (hBC : ∀ b ∈ B, ∀ c ∈ cells K 2, c ⊆ b → c ∈ C)
    (p : Finset V) (hp : p ∈ cells K 1) :
    #(above B p) + (if p ∈ A then 6 else 0) ≤ 3 * #(above C p) := by
  by_cases hpA : p ∈ A
  · have hl := hA'.at_point hp ⟨p, mem_above.mpr ⟨hpA, Subset.rfl⟩⟩
    rw [ite_eq_left hpA, above_eq_of_subset hC (hAC p hpA), ← euler_at hp hl]
    exact Nat.add_le_add_right (card_le_card (above_mono hB p)) _
  rw [ite_eq_right hpA, Nat.add_zero]
  rcases (above B p).eq_empty_or_nonempty with he | he
  · rw [he, card_empty]
    exact Nat.zero_le _
  refine sparse_at hp (hB'.at_point hp he) (above_mono hB p) (above_mono hC p) ?_
  intro b hb c hc hcb
  obtain ⟨hc2, hpc⟩ := mem_above.mp hc
  exact mem_above.mpr ⟨hBC b (mem_above.mp hb).1 c hc2 hcb, hpc⟩

private theorem reverse_point (hA' : Regular K A)
    (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2)
    (hCA : ∀ c ∈ C, ∀ a ∈ cells K 1, a ⊆ c → a ∈ A)
    (hCB : ∀ c ∈ C, ∀ b ∈ cells K 3, c ⊆ b → b ∈ B)
    (p : Finset V) (hp : p ∈ cells K 1) :
    3 * #(above C p) ≤ #(above B p) + (if p ∈ A then 6 else 0) := by
  by_cases hpA : p ∈ A
  · rw [ite_eq_left hpA]
    have hl := hA'.at_point hp ⟨p, mem_above.mpr ⟨hpA, Subset.rfl⟩⟩
    have hsub : #(above (cells K 3) p \ above B p) ≤
        3 * #(above (cells K 2) p \ above C p) := by
      refine sparse_at hp hl sdiff_subset sdiff_subset ?_
      intro b hb c hc hcb
      obtain ⟨hb3, hbn⟩ := mem_sdiff.mp hb
      obtain ⟨hbk, hpb⟩ := mem_above.mp hb3
      exact mem_sdiff.mpr ⟨hc, fun hcC ↦ hbn
        (mem_above.mpr ⟨hCB c (mem_above.mp hcC).1 b hbk hcb, hpb⟩)⟩
    rw [card_sdiff_of_subset (above_mono hB p),
      card_sdiff_of_subset (above_mono hC p)] at hsub
    have := euler_at hp hl
    have := card_le_card (above_mono hC p)
    omega
  have he : above C p = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun c hc ↦ ?_
    obtain ⟨hc, hpc⟩ := mem_above.mp hc
    exact hpA (hCA c hc p hp hpc)
  rw [he, card_empty, Nat.mul_zero]
  exact Nat.zero_le _

private theorem sum_contributions (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) :
    (∑ p ∈ cells K 1, (#(above B p) + (if p ∈ A then 6 else 0))) = #B * 3 + #A * 6 := by
  rw [sum_add_distrib, ← sum_filter, filter_mem_eq_of_subset hA, sum_const, Nat.nsmul_eq_mul,
    sum_above hB (by decide), Nat.choose_one_right]

/-- Count edges required by families of vertices and triangles. -/
theorem forward_edges (hA' : Regular K A) (hB' : Regular K B)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2)
    (hAC : ∀ a ∈ A, ∀ c ∈ cells K 2, a ⊆ c → c ∈ C)
    (hBC : ∀ b ∈ B, ∀ c ∈ cells K 2, c ⊆ b → c ∈ C) :
    #B * 3 + #A * 6 ≤ 3 * (#C * 2) := by
  have hs := sum_le_sum (forward_point hA' hB' hB hC hAC hBC)
  rwa [sum_contributions hA hB, ← Finset.mul_sum, sum_above hC (by decide),
    Nat.choose_one_right] at hs

/-- Count vertices and triangles required by a family of edges. -/
theorem reverse_edges (hA' : Regular K A)
    (hA : A ⊆ cells K 1) (hB : B ⊆ cells K 3) (hC : C ⊆ cells K 2)
    (hCA : ∀ c ∈ C, ∀ a ∈ cells K 1, a ⊆ c → a ∈ A)
    (hCB : ∀ c ∈ C, ∀ b ∈ cells K 3, c ⊆ b → b ∈ B) :
    3 * (#C * 2) ≤ #B * 3 + #A * 6 := by
  have hs := sum_le_sum (reverse_point hA' hB hC hCA hCB)
  rwa [sum_contributions hA hB, ← Finset.mul_sum, sum_above hC (by decide),
    Nat.choose_one_right] at hs

/-- Count tetrahedra required by a family of triangles. -/
theorem forward_tetrahedra (hB' : Regular K B) (hB : B ⊆ cells K 3)
    (hD : D ⊆ cells K 4) (hBD : ∀ b ∈ B, ∀ d ∈ cells K 4, b ⊆ d → d ∈ D) :
    #B * 2 ≤ #D * 4 := by
  calc
    _ = ∑ _b ∈ B, 2 := by rw [sum_const, Nat.nsmul_eq_mul]
    _ = ∑ b ∈ B, #(above D b) := by
      refine sum_congr rfl fun b hb ↦ ?_
      rw [above_eq_of_subset hD (hBD b hb), hB'.paired hb (hB hb)]
    _ ≤ ∑ b ∈ cells K 3, #(above D b) := sum_le_sum_of_subset hB
    _ = #D * 4 := by rw [sum_above hD (by decide)]; rfl

/-- Count triangles required by a family of tetrahedra. -/
theorem reverse_tetrahedra (hB' : Regular K B) (hB : B ⊆ cells K 3)
    (hD : D ⊆ cells K 4) (hDB : ∀ d ∈ D, ∀ b ∈ cells K 3, b ⊆ d → b ∈ B) :
    #D * 4 ≤ #B * 2 := by
  calc
    _ = ∑ b ∈ cells K 3, #(above D b) := by rw [sum_above hD (by decide)]; rfl
    _ = ∑ b ∈ B, #(above D b) := by
      refine (sum_subset hB fun b hb hn ↦ card_eq_zero.mpr ?_).symm
      refine eq_empty_iff_forall_notMem.mpr fun d hd ↦ ?_
      obtain ⟨hd, hbd⟩ := mem_above.mp hd
      exact hn (hDB d hd b hb hbd)
    _ ≤ ∑ _b ∈ B, 2 := by
      refine sum_le_sum fun b hb ↦ ?_
      exact (card_le_card (above_mono hD b)).trans_eq (hB'.paired hb (hB hb))
    _ = _ := by rw [sum_const, Nat.nsmul_eq_mul]

end TopologyByExample.PL.InfiniteMatching
