/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Tactic.Ring

/-!
# Sparse families of lines

For all `k`, `h` and `c` and all finite sets `V` there is a family of subsets of `V` with `h`
elements, called lines, such that every point is on at most `k` lines, all but a bounded number of
points are on exactly `k` lines, and the lines form a forest on every set of at most `c` points.
This is the greedy construction of regular graphs of large girth of P. Erdős and H. Sachs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Finset

namespace TopologyByExample.OpenProblems.Resolved.SparseLines

variable {V : Type} [DecidableEq V]

/-- The lines through a point. -/
@[expose] def through (L : Finset (Finset V)) (x : V) : Finset (Finset V) := {e ∈ L | x ∈ e}

/-- The number of edges of a forest which spans the lines on the set `C`. -/
@[expose] def edges (L : Finset (Finset V)) (C : Finset V) : ℕ := ∑ e ∈ L, (#(e ∩ C) - 1)

/-- The lines form a forest on every set of at most `c` points. -/
@[expose] def Sparse (c : ℕ) (L : Finset (Finset V)) : Prop :=
  ∀ C : Finset V, C.Nonempty → #C ≤ c → edges L C + 1 ≤ #C

/-- The points which can be reached from `x` with at most `n` lines inside `C`. -/
private def ball (L : Finset (Finset V)) (C : Finset V) (x : V) : ℕ → Finset V
  | 0 => {x}
  | n + 1 => ball L C x n ∪ C ∩ (ball L C x n).biUnion fun y ↦ (through L y).biUnion id

private theorem ball_succ (L : Finset (Finset V)) (C : Finset V) (x : V) (n : ℕ) :
    ball L C x (n + 1) =
      ball L C x n ∪ C ∩ (ball L C x n).biUnion fun y ↦ (through L y).biUnion id := rfl

private theorem mem_ball (L : Finset (Finset V)) (C : Finset V) (x : V) (n : ℕ) :
    x ∈ ball L C x n := by
  induction n with
  | zero => exact mem_singleton_self x
  | succ n ih => exact mem_union_left _ ih

private theorem ball_subset (L : Finset (Finset V)) {C : Finset V} {x : V} (hx : x ∈ C) (n : ℕ) :
    ball L C x n ⊆ C := by
  induction n with
  | zero => exact singleton_subset_iff.2 hx
  | succ n ih => exact union_subset ih inter_subset_left

private theorem ball_mono (L : Finset (Finset V)) {C C' : Finset V} (h : C ⊆ C') (x : V) (n : ℕ) :
    ball L C x n ⊆ ball L C' x n := by
  induction n with
  | zero => exact Subset.rfl
  | succ n ih => exact union_subset_union ih (inter_subset_inter h
      (biUnion_subset_biUnion_of_subset_left _ ih))

private theorem mem_ball_succ {L : Finset (Finset V)} {C : Finset V} {x y z : V} {n : ℕ}
    {e : Finset V} (hy : y ∈ ball L C x n) (he : e ∈ L) (hye : y ∈ e) (hz : z ∈ e) (hzC : z ∈ C) :
    z ∈ ball L C x (n + 1) :=
  mem_union_right _ (mem_inter.2 ⟨hzC, mem_biUnion.2 ⟨y, hy, mem_biUnion.2
    ⟨e, mem_filter.2 ⟨he, hye⟩, hz⟩⟩⟩)

private theorem card_ball {L : Finset (Finset V)} {k h : ℕ} (hk : ∀ x, #(through L x) ≤ k)
    (hh : ∀ e ∈ L, #e = h) (C : Finset V) (x : V) (n : ℕ) :
    #(ball L C x n) ≤ (1 + k * h) ^ n := by
  induction n with
  | zero => simp [ball]
  | succ n ih =>
    have h1 (y : V) : #((through L y).biUnion id) ≤ k * h :=
      (card_biUnion_le_card_mul _ _ h fun e he ↦ (hh e (mem_filter.1 he).1).le).trans
        (Nat.mul_le_mul_right _ (hk y))
    calc #(ball L C x (n + 1)) ≤ #(ball L C x n) + #(ball L C x n) * (k * h) :=
          (card_union_le _ _).trans (Nat.add_le_add_left ((card_le_card inter_subset_right).trans
            (card_biUnion_le_card_mul _ _ _ fun y _ ↦ h1 y)) _)
      _ = #(ball L C x n) * (1 + k * h) := by ring
      _ ≤ (1 + k * h) ^ (n + 1) := by
          rw [pow_succ]
          exact Nat.mul_le_mul_right _ ih

/-- In a set with at most `c` points the balls of radius `c` are closed. -/
private theorem ball_closed {L : Finset (Finset V)} {C : Finset V} {x : V} (hx : x ∈ C) {c : ℕ}
    (hc : #C ≤ c) {e : Finset V} (he : e ∈ L) {y z : V} (hz : z ∈ C) (hye : y ∈ e)
    (hze : z ∈ e) (hy : y ∈ ball L C x c) : z ∈ ball L C x c := by
  have key (n : ℕ) : n + 1 ≤ #(ball L C x n) ∨ ball L C x (n + 1) = ball L C x n := by
    induction n with
    | zero => exact Or.inl (card_pos.2 ⟨x, mem_ball L C x 0⟩)
    | succ n ih =>
      by_cases h : ball L C x (n + 1) = ball L C x n
      · refine Or.inr ?_
        rw [ball_succ L C x (n + 1), h, ← ball_succ, h]
      · refine Or.inl ((ih.resolve_right h).trans_lt (card_lt_card ?_))
        exact subset_union_left.ssubset_of_ne (Ne.symm h)
  rcases key c with h | h
  · have h1 := card_le_card (ball_subset L hx c)
    omega
  · rw [← h]
    exact mem_ball_succ hy he hye hze hz

private theorem edges_eq_add {L : Finset (Finset V)} {C B : Finset V} (hB : B ⊆ C)
    (h : ∀ e ∈ L, e ∩ C ⊆ B ∨ Disjoint (e ∩ C) B) :
    edges L C = edges L B + edges L (C \ B) := by
  unfold edges
  rw [← sum_add_distrib]
  refine sum_congr rfl fun e he ↦ ?_
  rcases h e he with h | h
  · have h1 : e ∩ B = e ∩ C := Subset.antisymm (inter_subset_inter_left hB)
      fun x hx ↦ mem_inter.2 ⟨(mem_inter.1 hx).1, h hx⟩
    have h2 : e ∩ (C \ B) = ∅ := by
      ext x
      simp only [mem_inter, mem_sdiff, notMem_empty, iff_false]
      exact fun ⟨hx, hxC, hxB⟩ ↦ hxB (h (mem_inter.2 ⟨hx, hxC⟩))
    rw [h1, h2, card_empty]
    omega
  · have h1 : e ∩ (C \ B) = e ∩ C := by
      ext x
      simp only [mem_inter, mem_sdiff]
      exact ⟨fun hx ↦ ⟨hx.1, hx.2.1⟩, fun hx ↦ ⟨hx.1, hx.2, disjoint_left.1 h (mem_inter.2 hx)⟩⟩
    have h2 : e ∩ B = ∅ := by
      ext x
      simp only [mem_inter, notMem_empty, iff_false]
      exact fun ⟨hx, hxB⟩ ↦ disjoint_left.1 h (mem_inter.2 ⟨hx, hB hxB⟩) hxB
    rw [h1, h2, card_empty]
    omega

/-- The points of `e` are far from each other. -/
private def Far [Fintype V] (L : Finset (Finset V)) (c : ℕ) (e : Finset V) : Prop :=
  ∀ S ⊆ e, S.Nonempty → ∃ x ∈ S, ∀ y ∈ S, y ≠ x → y ∉ ball L univ x c

private theorem edges_insert {L : Finset (Finset V)} {e : Finset V} (he : e ∉ L) (C : Finset V) :
    edges (insert e L) C = (#(e ∩ C) - 1) + edges L C := sum_insert he

private theorem Sparse.insert [Fintype V] {L : Finset (Finset V)} {c : ℕ} (h : Sparse c L)
    {e : Finset V} (he : e ∉ L) (hfar : Far L c e) : Sparse c (insert e L) := by
  intro C
  induction hn : #C using Nat.strong_induction_on generalizing C with
  | ind n ih =>
    intro hC hc
    subst hn
    rw [edges_insert he]
    by_cases h1 : #(e ∩ C) ≤ 1
    · have := h C hC hc
      omega
    obtain ⟨x, hx, hxy⟩ := hfar (e ∩ C) inter_subset_left (card_pos.1 (by omega))
    obtain ⟨hxe, hxC⟩ := mem_inter.1 hx
    let B := ball L C x c
    have hBC : B ⊆ C := ball_subset L hxC c
    have hxB : x ∈ B := mem_ball L C x c
    have h2 : (e ∩ C).erase x ⊆ e ∩ (C \ B) := by
      intro y hy
      obtain ⟨hne, hy⟩ := mem_erase.1 hy
      obtain ⟨hye, hyC⟩ := mem_inter.1 hy
      exact mem_inter.2 ⟨hye, mem_sdiff.2 ⟨hyC, fun h ↦
        hxy y hy hne (ball_mono L (subset_univ C) x c h)⟩⟩
    have h3 : e ∩ (C \ B) ⊆ (e ∩ C).erase x := by
      intro y hy
      obtain ⟨hye, hy⟩ := mem_inter.1 hy
      obtain ⟨hyC, hyB⟩ := mem_sdiff.1 hy
      exact mem_erase.2 ⟨fun h ↦ hyB (h ▸ hxB), mem_inter.2 ⟨hye, hyC⟩⟩
    have h4 : #(e ∩ (C \ B)) = #(e ∩ C) - 1 := by
      rw [Subset.antisymm h3 h2, card_erase_of_mem hx]
    have h5 : (C \ B).Nonempty := by
      have : 0 < #(e ∩ (C \ B)) := by omega
      exact (card_pos.1 this).mono inter_subset_right
    have h6 : #(C \ B) + #B = #C := card_sdiff_add_card_eq_card hBC
    have h7 : 0 < #B := card_pos.2 ⟨x, hxB⟩
    have h8 := ih #(C \ B) (by omega) (C \ B) rfl h5 (by omega)
    have h9 := h B ⟨x, hxB⟩ (by omega)
    rw [edges_insert he] at h8
    have h10 : edges L C = edges L B + edges L (C \ B) := by
      refine edges_eq_add hBC fun f hf ↦ ?_
      by_cases h : Disjoint (f ∩ C) B
      · exact Or.inr h
      · obtain ⟨y, hy, hyB⟩ := not_disjoint_iff.1 h
        exact Or.inl fun z hz ↦ ball_closed hxC hc hf (mem_inter.1 hz).2 (mem_inter.1 hy).1
          (mem_inter.1 hz).1 hyB
    omega

private theorem exists_far [Fintype V] {L : Finset (Finset V)} {k h c : ℕ}
    (hk : ∀ x, #(through L x) ≤ k) (hh : ∀ e ∈ L, #e = h) {D : Finset V} {n : ℕ}
    (hD : n * (1 + k * h) ^ c < #D) (j : ℕ) (hj : j ≤ n) : ∃ e ⊆ D, #e = j ∧ Far L c e := by
  induction j with
  | zero => exact ⟨∅, empty_subset _, rfl, fun S hS hne ↦ (hne.ne_empty (subset_empty.1 hS)).elim⟩
  | succ j ih =>
    obtain ⟨e, heD, hej, he⟩ := ih (by omega)
    have h1 : #(e.biUnion fun x ↦ ball L univ x c) < #D := by
      refine lt_of_le_of_lt (card_biUnion_le_card_mul _ _ _ fun x _ ↦ card_ball hk hh _ x c) ?_
      rw [hej]
      exact (Nat.mul_le_mul_right _ (by omega)).trans_lt hD
    obtain ⟨y, hyD, hy⟩ := exists_mem_notMem_of_card_lt_card h1
    have hy' (x) (hx : x ∈ e) : y ∉ ball L univ x c := fun h ↦ hy (mem_biUnion.2 ⟨x, hx, h⟩)
    have hye : y ∉ e := fun h ↦ hy' y h (mem_ball L univ y c)
    refine ⟨insert y e, insert_subset hyD heD, by rw [card_insert_of_notMem hye, hej], ?_⟩
    intro S hS hne
    rcases (S.erase y).eq_empty_or_nonempty with h2 | h2
    · obtain ⟨x, hx⟩ := hne
      have h3 (z) (hz : z ∈ S) : z = y := by
        by_contra h
        exact notMem_empty z (h2 ▸ mem_erase.2 ⟨h, hz⟩)
      exact ⟨x, hx, fun z hz h ↦ (h ((h3 z hz).trans (h3 x hx).symm)).elim⟩
    · obtain ⟨x, hx, hxS⟩ := he (S.erase y) (fun z hz ↦
        (mem_insert.1 (hS (mem_erase.1 hz).2)).resolve_left (mem_erase.1 hz).1) h2
      refine ⟨x, (mem_erase.1 hx).2, fun z hz hzx ↦ ?_⟩
      by_cases hzy : z = y
      · rw [hzy]
        exact hy' x ((mem_insert.1 (hS (mem_erase.1 hx).2)).resolve_left (mem_erase.1 hx).1)
      · exact hxS z (mem_erase.2 ⟨hzy, hz⟩) hzx

/-- Existence of sparse families of lines. -/
theorem exists_lines [Fintype V] (k c : ℕ) {h : ℕ} (hh : 2 ≤ h) (hc : 1 ≤ c) :
    ∃ L : Finset (Finset V), (∀ e ∈ L, #e = h) ∧ (∀ x, #(through L x) ≤ k) ∧ Sparse c L ∧
      #{x | #(through L x) < k} ≤ h * (1 + k * h) ^ c := by
  classical
  let F : Finset (Finset (Finset V)) :=
    {L | (∀ e ∈ L, #e = h) ∧ (∀ x, #(through L x) ≤ k) ∧ Sparse c L}
  have hF : F.Nonempty := by
    refine ⟨∅, mem_filter.2 ⟨mem_univ _, by simp, by simp [through], fun C hC _ ↦ ?_⟩⟩
    have := card_pos.2 hC
    simpa [edges] using hC
  obtain ⟨L, hL, hmax⟩ := F.exists_max_image card hF
  obtain ⟨-, h1, h2, h3⟩ := mem_filter.1 hL
  refine ⟨L, h1, h2, h3, ?_⟩
  by_contra hlt
  obtain ⟨e, heD, he, hfar⟩ := exists_far (c := c) h2 h1 (not_le.1 hlt) h le_rfl
  have heL : e ∉ L := fun heL ↦ by
    obtain ⟨x, hx, hxe⟩ := hfar e Subset.rfl (card_pos.1 (by omega))
    obtain ⟨y, hy, hyx⟩ := exists_mem_ne (by omega : 1 < #e) x
    refine hxe y hy hyx ?_
    have h4 : y ∈ ball L univ x (0 + 1) :=
      mem_ball_succ (mem_ball L univ x 0) heL hx hy (mem_univ y)
    have h5 (n : ℕ) : y ∈ ball L univ x (n + 1) := by
      induction n with
      | zero => exact h4
      | succ n ih => exact mem_union_left _ ih
    obtain ⟨d, rfl⟩ : ∃ d, c = d + 1 := ⟨c - 1, by omega⟩
    exact h5 d
  have h4 : insert e L ∈ F := by
    refine mem_filter.2 ⟨mem_univ _, fun f hf ↦ ?_, fun x ↦ ?_, h3.insert heL hfar⟩
    · rcases mem_insert.1 hf with rfl | hf
      · exact he
      · exact h1 f hf
    · unfold through
      rw [filter_insert]
      split_ifs with hx
      · exact (card_insert_le _ _).trans (mem_filter.1 (heD hx)).2
      · exact h2 x
  have h5 := hmax _ h4
  rw [card_insert_of_notMem heL] at h5
  omega

end TopologyByExample.OpenProblems.Resolved.SparseLines
