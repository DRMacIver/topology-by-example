/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CubicalParity
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Ordered vertex tests on a grid

One vertex test records the side of a separating level. The remaining
tests represent an ordered list of labels. Stop at a specified label,
requiring the earlier tests to be false, with a differential in each
slot of a distinguished subset. In the coboundary, one more slot is
differentiated. This formula keeps the order of multiplication fixed,
including when several tests vary across the same grid cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset

noncomputable section

namespace TopologyByExample.Gate

open CubicalParity

/-- One level test and a sequence of label tests. -/
structure Tests where
  /-- Binary level test at a vertex. -/
  level : Vertex → ZMod 2
  /-- Binary test for the presence of each label at a vertex. -/
  flag : ℕ → Vertex → ZMod 2

namespace Tests

variable (t : Tests)

/-- Scan labels below `j`, placing a differential in each slot listed in `S`. -/
def scan (S : Finset ℕ) : ℕ → Cochain
  | 0 => initial t.level
  | j+1 =>
    if j ∈ S then diff (scan S j) (t.flag j)
    else times (scan S j) (1 + t.flag j)

/-- Stop at the first positive label, allowing earlier differential slots. -/
def stop (S : Finset ℕ) (j : ℕ) : Cochain := times (t.scan S j) (t.flag j)

/-- A label at or beyond the end of a scan has no effect. -/
theorem scan_insert (S : Finset ℕ) {i j : ℕ} (h : j ≤ i) :
    t.scan (insert i S) j = t.scan S j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have he : j ≠ i := Nat.ne_of_lt h
    simp [scan, he, ih (Nat.le_of_succ_le h)]

/-- The coboundary of a scan adds one differential slot. -/
theorem cob_scan (S : Finset ℕ) (j : ℕ) :
    cob (t.scan S j) = ∑ i ∈ range j \ S, t.scan (insert i S) j := by
  induction j with
  | zero => simp [scan]
  | succ j ih =>
    by_cases hj : j ∈ S
    · have he : range (j+1) \ S = range j \ S := by
        rw [range_add_one]
        ext i
        by_cases hi : i = j <;> simp [hi, hj]
      rw [scan, ite_eq_left hj, cob_diff, ih, diff_sum, he]
      exact sum_congr rfl fun i _ ↦ by simp [scan, hj]
    · have he : range (j+1) \ S = insert j (range j \ S) := by
        rw [range_add_one]
        ext i
        by_cases hi : i = j <;> simp [hi, hj]
      rw [scan, ite_eq_right hj, cob_times, diff_one_add, ih, times_sum, he,
        sum_insert (by simp), add_comm]
      congr 1
      · simp [scan, t.scan_insert S (le_refl j)]
      · refine sum_congr rfl fun i hi ↦ ?_
        have hne : j ≠ i := (mem_range.mp (mem_sdiff.mp hi).1).ne'
        simp [scan, hne, hj]

/-- The terminal test also contributes its own differential. -/
theorem cob_stop (S : Finset ℕ) (j : ℕ) :
    cob (t.stop S j) = (∑ i ∈ range j \ S, t.stop (insert i S) j) +
      t.scan (insert j S) (j+1) := by
  rw [stop, cob_times, cob_scan, times_sum, scan, t.scan_insert S (le_refl j)]
  simp [stop]

/-- Continuing an ordered scan one more step partitions it into a stop
and a longer scan. -/
theorem next (S : Finset ℕ) (i : ℕ) (hi : i ∉ S) :
    t.scan S i = t.stop S i + t.scan S (i+1) := by
  simp [stop, scan, hi, times_partition]

/-- Expansion of the possible first positive labels over a finite interval. -/
theorem expansion (S : Finset ℕ) {j m : ℕ} (h : j ≤ m) (hs : S ⊆ range j) :
    t.scan S j = (∑ k ∈ Ico j m, t.stop S k) + t.scan S m := by
  induction m, h using Nat.le_induction with
  | base => simp
  | succ m h ih =>
    have hm : m ∉ S := fun hmem ↦ h.not_gt (mem_range.mp (hs hmem))
    rw [ih, t.next S m hm, sum_Ico_succ_top h, add_assoc]

/-- All scanned tests are false somewhere, each differentiated
test is also true somewhere, and the separating level varies. -/
structure Trace (S : Finset ℕ) (j : ℕ) (x : Vertex) (D : Finset ℕ) : Prop where
  cross : ∀ c, VariesFrom t.level x D c
  off : ∀ i < j, VariesFrom (t.flag i) x D 1
  on : ∀ i ∈ S, i < j → VariesFrom (t.flag i) x D 0

/-- A nonzero scan records all the specified tests on its cube. -/
theorem trace {S D : Finset ℕ} {j : ℕ} {x : Vertex} (h : Seen (t.scan S j) x D) :
    t.Trace S j x D := by
  induction j with
  | zero =>
    have hi : Seen (initial t.level) x D := h
    exact ⟨hi.initial, fun _ h ↦ (Nat.not_lt_zero _ h).elim,
      fun _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ j ih =>
    rw [scan] at h
    split at h
    · obtain ⟨hs, hv⟩ := h.diff
      obtain ⟨hc, hf, ht⟩ := ih hs
      refine ⟨hc, fun i hi ↦ ?_, fun i hm hi ↦ ?_⟩
      · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with l | rfl
        · exact hf i l
        · exact hv 1
      · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with l | rfl
        · exact ht i hm l
        · exact hv 0
    · rename_i hj
      obtain ⟨hs, v, hv, hne⟩ := h.times
      obtain ⟨hc, hf, ht⟩ := ih hs
      refine ⟨hc, fun i hi ↦ ?_, fun i hm hi ↦ ?_⟩
      · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with l | rfl
        · exact hf i l
        · exact ⟨v, hv, fun he ↦ hne (by simp [he, cancel])⟩
      · exact ht i hm (lt_of_le_of_ne (Nat.le_of_lt_succ hi) (ne_of_mem_of_not_mem hm hj))

/-- A stop records the preceding scan and a positive terminal test. -/
theorem stop_trace {S D : Finset ℕ} {j : ℕ} {x : Vertex} (h : t.stop S j x D ≠ 0) :
    t.Trace S j x D ∧ VariesFrom (t.flag j) x D 0 := by
  have hs : Seen (times (t.scan S j) (t.flag j)) x D := ⟨D, Subset.rfl, h⟩
  exact ⟨t.trace hs.times.1, hs.times.2⟩

end Tests

end TopologyByExample.Gate
