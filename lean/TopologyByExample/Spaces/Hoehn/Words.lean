/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.Hoehn.Marks

/-!
# Reading the turning words

A word runs from a terminal marker to the first checkpoint, through the
successive blocks of decreasing depths, then to the initial marker.
We expose the formula on either half of every block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

variable {n i j k : ℕ} {d : Arm}

/-- The word through a given checkpoint, before its final end marker. -/
def initialPart (n : ℕ) (d : Arm) : ℕ → ℕ → Peak
  | 0, k => if k = 0 then tip terminal else stem n 0 (lead n - k)
  | i + 1, k =>
    if k ≤ check n d i then initialPart n d i k
    else if k ≤ check n d i + depth n d i then stem n i (k - check n d i)
    else stem n (i + 1) (check n d (i + 1) - k)

private theorem prefix_eq (h : i ≤ j) (hk : k ≤ check n d i) :
    initialPart n d j k = initialPart n d i k := by
  induction j, h using Nat.le_induction with
  | base => rfl
  | succ j hj ih => rw [initialPart, ite_eq_left (hk.trans ((check_strict _ _).monotone hj)), ih]

private theorem prefix_last (n : ℕ) (d : Arm) (i : ℕ) :
    initialPart n d i (check n d i) = tip 0 := by
  cases i with
  | zero =>
    have h : lead n ≠ 0 := by unfold lead; omega
    simp [initialPart, h, stem]
  | succ i =>
    have h : check n d i + depth n d i < check n d (i + 1) := by
      rw [check_succ, depth]
      omega
    rw [initialPart, ite_eq_right (by omega), ite_eq_right (by omega), Nat.sub_self]
    rfl

/-- Outer marks, read from the end of the input arm towards its hub. -/
def word (n : ℕ) (d : Arm) (k : ℕ) : Peak :=
  if k = last n d then tip initial
  else if k ≤ check n d (blocks n) then initialPart n d (blocks n) k
  else stem n (blocks n) (k - check n d (blocks n))

private theorem word_eq (h : i ≤ blocks n) (hk : k ≤ check n d i) :
    word n d k = initialPart n d i k := by
  rw [word, ite_eq_right (hk.trans_lt (check_lt_last d h)).ne,
    ite_eq_left (hk.trans ((check_strict _ _).monotone h)), prefix_eq h hk]

@[simp] theorem word_zero (n : ℕ) (d : Arm) : word n d 0 = tip terminal := by
  rw [word_eq (Nat.zero_le _) (Nat.zero_le _)]
  rfl

@[simp] theorem word_last (n : ℕ) (d : Arm) : word n d (last n d) = tip initial :=
  ite_eq_left rfl

theorem word_lead (d : Arm) (h : j < lead n) : word n d (lead n - j) = stem n 0 j := by
  rw [word_eq (Nat.zero_le _) (show lead n - j ≤ check n d 0 from Nat.sub_le _ _),
    initialPart, ite_eq_right (by omega), Nat.sub_sub_self h.le]

theorem word_check (d : Arm) (h : i ≤ blocks n) : word n d (check n d i) = tip 0 := by
  rw [word_eq h le_rfl, prefix_last]

theorem word_trail (d : Arm) (h : j < lead n) :
    word n d (check n d (blocks n) + j) = stem n (blocks n) j := by
  by_cases hj : j = 0
  · rw [hj, Nat.add_zero, word_check d le_rfl]
    rfl
  rw [word, ite_eq_right (by unfold last; omega), ite_eq_right (by omega), Nat.add_sub_cancel_left]

theorem word_out (h : i < blocks n) (hj : j ≤ depth n d i) :
    word n d (check n d i + j) = stem n i j := by
  by_cases hz : j = 0
  · subst j
    rw [Nat.add_zero, word_check d h.le]
    rfl
  have hk : check n d i + j ≤ check n d (i + 1) := by rw [check_succ]; omega
  rw [word_eq (show i + 1 ≤ blocks n from h) hk, initialPart,
    ite_eq_right (by omega), ite_eq_left (by omega), Nat.add_sub_cancel_left]

theorem word_back (h : i < blocks n) (hj : j ≤ depth n d i) :
    word n d (check n d (i + 1) - j) = stem n (i + 1) j := by
  have hl := depth_lower d h
  have he := check_succ n d i
  rcases hj.eq_or_lt with rfl | hj
  · rw [show check n d (i + 1) - depth n d i = check n d i + depth n d i from by omega,
      word_out h le_rfl, stem_full (by omega), stem_full (by omega)]
  · rw [word_eq (show i + 1 ≤ blocks n from h) (Nat.sub_le _ _), initialPart,
      ite_eq_right (by omega), ite_eq_right (by omega),
      Nat.sub_sub_self (by omega)]

private theorem prefix_internal (i : ℕ) (hk : k ≠ 0) :
    ∃ j, (initialPart n d i k).arm = cyclic j := by
  induction i with
  | zero =>
    rw [initialPart, ite_eq_right hk, stem_arm]
    exact ⟨_, rfl⟩
  | succ i ih =>
    rw [initialPart]
    split
    · exact ih
    · split <;> rw [stem_arm] <;> exact ⟨_, rfl⟩

/-- No internal mark has either end colour. -/
theorem word_internal (hk : 0 < k) (hk' : k < last n d) :
    (word n d k).arm ≠ terminal ∧ (word n d k).arm ≠ initial := by
  rw [word, ite_eq_right hk'.ne]
  split
  · obtain ⟨j, hj⟩ := prefix_internal (n := n) (d := d) (blocks n) hk.ne'
    rw [hj]
    exact ⟨cyclic_ne_terminal _, cyclic_ne_initial _⟩
  rw [stem_arm]
  exact ⟨cyclic_ne_terminal _, cyclic_ne_initial _⟩

end TopologyByExample.Hoehn
