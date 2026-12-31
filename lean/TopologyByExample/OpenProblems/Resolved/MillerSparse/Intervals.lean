/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Decode
public import TopologyByExample.OpenProblems.Resolved.Helpers.GammaSets

/-!
# Intervals missed by reaping sets

Reap the two colors of a sequence of disjoint intervals. On arbitrarily late intervals
a marker then has at most one point, and the same holds for each sufficiently late selector.
Discarding an initial segment of the list of selectors keeps the hitting property for
single infinite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MillerSparse

open Set Filter SelectionPrinciples

/-- Sparseness transfers the condition that an interval contains at most one point. -/
theorem Spaced.transfer {x y : Set ℕ} (h : Spaced x y) :
    ∀ᶠ a in atTop, ∀ b, (Icc a b ∩ y).Subsingleton → (Icc a b ∩ x).Subsingleton := by
  obtain ⟨k, hk⟩ := h
  filter_upwards [eventually_gt_atTop k] with a ha
  intro b hy
  have ordered (m n : ℕ) (hm : m ∈ Icc a b ∩ x) (hn : n ∈ Icc a b ∩ x) : ¬ m < n := by
    intro hmn
    obtain ⟨i, hi, j, hj, hmi, hij, hjn⟩ := hk m hm.2 n hn.2 (ha.trans_le hm.1.1) hmn
    exact hij.ne (hy (show i ∈ Icc a b ∩ y from
      ⟨⟨hm.1.1.trans hmi.le, (hij.trans hjn).le.trans hn.1.2⟩, hi⟩)
      ⟨⟨hm.1.1.trans (hmi.trans hij).le, hjn.le.trans hn.1.2⟩, hj⟩)
  exact fun {m} hm {n} hn ↦ le_antisymm (not_lt.mp (ordered n m hn hm))
    (not_lt.mp (ordered m n hm hn))

/-- A spaced set cannot contain a full tail. -/
theorem Spaced.infinite_compl {x y : Set ℕ} (h : Spaced x y) : xᶜ.Infinite := by
  obtain ⟨k, hk⟩ := h
  apply infinite_of_forall_exists_gt
  intro n
  let m := max k n + 1
  by_cases hm : m ∈ x
  · refine ⟨m + 1, fun h ↦ ?_, by unfold m; omega⟩
    obtain ⟨i, _, j, _, hmi, hij, hj⟩ := hk m hm _ h (by unfold m; omega) (by omega)
    omega
  exact ⟨m, hm, by unfold m; omega⟩

namespace Matrix

variable (M : Matrix)

/-- A marker meets arbitrarily late prescribed intervals in at most one point. -/
theorem marker (f : ℕ → ℕ) :
    ∃ j, ∀ i ≥ j, ∀ k, ∃ m ≥ k, (Icc m (f m) ∩ M.Y i).Subsingleton := by
  let a (n : ℕ) := (fun m ↦ max m (f m) + 1)^[n] 0
  have ha (n : ℕ) : a (n + 1) = max (a n) (f (a n)) + 1 := Function.iterate_succ_apply' _ _ _
  have hs : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ by rw [ha]; omega
  let A := {t | ∃ n : ℕ, n % 2 = 0 ∧ t ∈ Icc (a n) (f (a n))}
  have odd (k : ℕ) : Disjoint (Icc (a (2 * k + 1)) (f (a (2 * k + 1)))) A := by
    refine disjoint_left.mpr fun t ht h ↦ ?_
    obtain ⟨n, he, htn⟩ := h
    rw [mem_Icc] at ht htn
    rcases le_or_gt n (2 * k) with h | h
    · have := hs.monotone (show n + 1 ≤ 2 * k + 1 by omega)
      have := ha n
      omega
    have := hs.monotone (show 2 * k + 1 + 1 ≤ n by omega)
    have := ha (2 * k + 1)
    omega
  obtain ⟨j, hj⟩ := M.reaps A
  refine ⟨j, fun i hi k ↦ ?_⟩
  obtain ⟨l, hl⟩ := eventually_atTop.1 (M.left i j hi).transfer
  let t := max l k
  obtain ⟨m, hm, hd⟩ : ∃ m ≥ t, Disjoint (Icc m (f m)) (M.B j) := by
    rcases hj with h | h
    · exact ⟨_, (show t ≤ 2 * t + 1 by omega).trans hs.le_apply, (odd t).mono_right h⟩
    exact ⟨a (2 * t), (show t ≤ 2 * t by omega).trans hs.le_apply,
      disjoint_left.mpr fun _ ht hb ↦ disjoint_left.mp h hb ⟨2 * t, by omega, ht⟩⟩
  refine ⟨m, (le_max_right _ _).trans hm, hl m ((le_max_left _ _).trans hm) (f m) ?_⟩
  rw [disjoint_iff_inter_eq_empty.mp hd]
  exact subsingleton_empty

/-- Start a list at `j`, allowing it to repeat its first value. -/
def tail (j i : OmegaOne) : Set ℕ := M.X (max j i)

/-- Passing to a tail preserves the upper bounds given by the markers. -/
theorem tail_spaced (j i a : OmegaOne) (h : a ≤ i) : Spaced (M.tail j i) (M.Y a) :=
  M.right _ _ (h.trans (le_max_right _ _))

/-- A countable list of complements rules out the discarded initial segment. -/
theorem tail_hits (j : OmegaOne) {A : Set ℕ} (ha : A.Infinite) :
    ∃ i, (A ∩ M.tail j i).Infinite := by
  let C := insert A ((fun i ↦ (M.X i)ᶜ) '' Iio j)
  have hc : C.Countable := ((OmegaOne.countable_Iio j).image _).insert _
  obtain ⟨e, he⟩ := hc.exists_eq_range (show C.Nonempty from ⟨A, mem_insert _ _⟩)
  have hi (n) : (e n).Infinite := by
    have hm : e n ∈ C := he.symm ▸ mem_range_self n
    rcases hm with h | ⟨i, _, h⟩
    · exact (show e n = A from h).symm ▸ ha
    exact h ▸ (M.right i i le_rfl).infinite_compl
  obtain ⟨_, ⟨i, rfl⟩, h⟩ := M.hits e hi
  have hit (s) (hs : s ∈ C) : (s ∩ M.X i).Infinite := by
    obtain ⟨n, rfl⟩ := (show s ∈ range e from he ▸ hs)
    exact h n
  have hji : j ≤ i := by
    by_contra! hlt
    have := hit _ (mem_insert_of_mem _
      (mem_image_of_mem (fun i ↦ (M.X i)ᶜ) (show i ∈ Iio j from hlt)))
    simp at this
  exact ⟨i, by rw [tail, max_eq_right hji]; exact hit _ (mem_insert _ _)⟩

end Matrix

end TopologyByExample.Forcing.MillerSparse
