/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Diagonal union of countably many sequences of disjoint finite blocks

To combine countably many groupings, use a late block from each of the first several
sequences. At each step finitely many earlier choices must be avoided. A common
sufficiently late index works because each individual sequence has disjoint blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.SelectionPrinciples

/-- One sequence of pairwise disjoint finite blocks can eventually include a late
block from each of countably many such sequences. -/
theorem diagonal_blocks {α : Type*} (B : ℕ → ℕ → Set α) (U : Set α)
    (hf : ∀ i n, (B i n).Finite ∧ (B i n).Nonempty ∧ B i n ⊆ U)
    (hd : ∀ i, Pairwise fun n m ↦ Disjoint (B i n) (B i m)) :
    ∃ C : ℕ → Set α, (∀ n, (C n).Finite ∧ (C n).Nonempty ∧ C n ⊆ U) ∧
      Pairwise (fun n m ↦ Disjoint (C n) (C m)) ∧
      ∀ i k, ∀ᶠ n in atTop, ∃ m ≥ k, B i m ⊆ C n := by
  classical
  let R (p : ℕ × ℕ) := ⋃ i ∈ Iic p.1, B i p.2
  have hr (p) : (R p).Finite :=
    (finite_Iic p.1).biUnion fun i _ ↦ (hf i p.2).1
  have late (p : ℕ × ℕ) (l : ℕ) : ∀ᶠ k in atTop, Disjoint (R p) (R (l, k)) := by
    have hv (x : α) (i : ℕ) : ∀ᶠ k in atTop, x ∉ B i k := by
      by_cases h : ∃ m, x ∈ B i m
      · obtain ⟨m, hm⟩ := h
        filter_upwards [eventually_gt_atTop m] with k hk
        exact disjoint_left.mp (hd i hk.ne) hm
      exact Eventually.of_forall fun k hx ↦ h ⟨k, hx⟩
    have ha : ∀ᶠ k in atTop, ∀ x ∈ R p, ∀ i ∈ Iic l, x ∉ B i k :=
      (hr p).eventually_all.mpr fun x _ ↦
        (finite_Iic l).eventually_all.mpr fun i _ ↦ hv x i
    filter_upwards [ha] with k hk
    exact disjoint_left.mpr fun x hx h ↦ by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
      exact hk x hx i hi hxi
  obtain ⟨f, hle, h⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × ℕ ↦ p.1 ≤ p.2)
    (fun p q ↦ p.1 < q.1 ∧ Disjoint (R p) (R q)) (fun s _ ↦ by
      let l := s.sup Prod.fst + 1
      obtain ⟨k, hk, hk'⟩ := ((eventually_ge_atTop l).and
        (s.eventually_all.mpr fun p _ ↦ late p l)).exists
      exact ⟨(l, k), hk, fun p hp ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), hk' p hp⟩⟩)
  have hmono : StrictMono (fun n ↦ (f n).1) := fun _ _ hij ↦ (h _ _ hij).1
  refine ⟨fun n ↦ R (f n), fun n ↦ ⟨hr _, ?_, ?_⟩, fun i j hij ↦ ?_, fun i k ↦ ?_⟩
  · exact (hf 0 (f n).2).2.1.mono (subset_biUnion_of_mem
      (u := fun i ↦ B i (f n).2) (mem_Iic.mpr (Nat.zero_le _)))
  · exact iUnion₂_subset fun i _ ↦ (hf i _).2.2
  · rcases lt_or_gt_of_ne hij with hi | hi
    · exact (h i j hi).2
    exact (h j i hi).2.symm
  · filter_upwards [hmono.tendsto_atTop.eventually (eventually_ge_atTop (max i k))] with n hn
    exact ⟨_, ((le_max_right _ _).trans hn).trans (hle n),
      subset_biUnion_of_mem (u := fun j ↦ B j (f n).2)
        (mem_Iic.mpr ((le_max_left _ _).trans hn))⟩

end TopologyByExample.SelectionPrinciples
