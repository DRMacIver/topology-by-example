/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Alternation
import Mathlib.Tactic.Linarith

/-!
# Finding three turns of comparable heights

For a long sequence of bounded peaks, minimize the peak height plus
distance to the middle index. This gives an interior peak no higher than
either neighbour up to an error of one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

/-- Three successive entries with the middle one close to or below both neighbours. -/
theorem three_turns {N : ℕ} (h : Fin (2 * N + 1) → ℝ)
    (hb : ∀ i, 0 ≤ h i ∧ h i < N) :
    ∃ i j k, i.val + 1 = j.val ∧ j.val + 1 = k.val ∧
      h j ≤ h i + 1 ∧ h j ≤ h k + 1 := by
  let w (i : Fin (2 * N + 1)) := h i + |(i.val : ℝ) - N|
  let m : Fin (2 * N + 1) := ⟨N, by omega⟩
  obtain ⟨j, _, hj⟩ := Finset.univ.exists_min_image w Finset.univ_nonempty
  have hmid : w m < N := by simpa [w, m] using (hb m).2
  have hpen : |(j.val : ℝ) - N| < N := by
    have hlt := (hj m (Finset.mem_univ _)).trans_lt hmid
    unfold w at hlt
    linarith [(hb j).1]
  rw [abs_lt] at hpen
  have hlo : 0 < j.val := by
    exact_mod_cast (show (0 : ℝ) < j.val by linarith)
  have hhi : j.val < 2 * N := by
    exact_mod_cast (show (j.val : ℝ) < 2 * N by linarith)
  have hc (i : Fin (2 * N + 1)) (hi : |(i.val : ℝ) - j.val| ≤ 1) : h j ≤ h i + 1 := by
    have he := hj i (Finset.mem_univ _)
    have hs := abs_sub_le (i.val : ℝ) j.val N
    unfold w at he
    linarith
  let i : Fin (2 * N + 1) := ⟨j.val - 1, by omega⟩
  let k : Fin (2 * N + 1) := ⟨j.val + 1, by omega⟩
  have hi : i.val + 1 = j.val := by simp only [i]; omega
  have hk : j.val + 1 = k.val := rfl
  refine ⟨i, j, k, hi, hk, hc i ?_, hc k ?_⟩
  · have he : (i.val : ℝ) + 1 = j.val := by exact_mod_cast hi
    rw [abs_le]
    constructor <;> linarith
  · have he : (j.val : ℝ) + 1 = k.val := by exact_mod_cast hk
    rw [abs_le]
    constructor <;> linarith

variable {X : Type*} {n : ℕ} {Q : Levels X} {s : X → ℝ} {f : Fin n → X × X}

theorem Optimal.descending (h : Optimal Q s f) (i : Fin n) (x : X)
    (hl : s (f i).1 ≤ s x) (hr : s x ≤ s (f i).2) :
    Q.q (f i).2 ≤ Q.q x ∧ Q.q x ≤ Q.q (f i).1 :=
  ⟨h.trough i x hl (fun j hij ↦ hr.trans ((h.1 i).2.2.2 j hij)),
    h.peak i x (fun j hji ↦ ((h.1 j).2.2.2 i hji).trans hl) hr⟩

theorem Optimal.ascending (h : Optimal Q s f) {i j : Fin n} (hij : i.val + 1 = j.val)
    (x : X) (hl : s (f i).2 ≤ s x) (hr : s x ≤ s (f j).1) :
    Q.q (f i).2 ≤ Q.q x ∧ Q.q x ≤ Q.q (f j).1 := by
  constructor
  · refine h.trough i x ((h.1 i).2.2.1.trans hl) fun k hk ↦ hr.trans ?_
    rcases (show j ≤ k by omega).eq_or_lt with rfl | h'
    · exact le_rfl
    · exact (h.1 j).2.2.1.trans ((h.1 j).2.2.2 k h')
  · refine h.peak j x (fun k hk ↦ le_trans ?_ hl) (hr.trans (h.1 j).2.2.1)
    rcases (show k ≤ i by omega).eq_or_lt with rfl | h'
    · exact le_rfl
    · exact ((h.1 k).2.2.2 i h').trans (h.1 i).2.2.1

end TopologyByExample.MeanChainable
