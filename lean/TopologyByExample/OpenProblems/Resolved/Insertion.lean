/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Tactic

/-!
# Countably many stops

Let `s i`, for `i` in a countable set, be points of `[0, 1]`. We show that a point can move from `0`
to `1` in the unit interval such that it rests at the points `s i` for a while. For each `i` there
is a clock which runs from `0` to `1` during a rest at `s i`. At each time at most one of the clocks
runs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

/-- There is a motion with rests at countably many given points. -/
theorem exists_stops {ι : Type*} [Countable ι] (s : ι → unitInterval) :
    ∃ (g : unitInterval → ℝ) (v : ι → unitInterval → unitInterval), Continuous g ∧
      (∀ i, Continuous (v i)) ∧ g 0 = 0 ∧ g 1 = 1 ∧ (∀ i, v i 0 = 0) ∧ (∀ i, v i 1 = 1) ∧
      ∀ t i, v i t ≠ 0 → v i t ≠ 1 → g t = s i ∧ ∀ j, j ≠ i → v j t = 0 ∨ v j t = 1 := by
  classical
  have := Encodable.ofCountable ι
  obtain ⟨c, hc, C, hC, -⟩ := posSumOfEncodable (one_pos (α := ℝ)) ι
  -- the order of the stops
  let R (j i : ι) : Prop := (s j : ℝ) < s i ∨ (s j = s i ∧ Encodable.encode j < Encodable.encode i)
  have hirr (i : ι) : ¬ R i i := by simp [R]
  have htri (i j : ι) (h : j ≠ i) : R j i ∨ R i j := by
    rcases lt_trichotomy (s j) (s i) with h1 | h1 | h1
    · exact Or.inl (Or.inl h1)
    · rcases lt_trichotomy (Encodable.encode j) (Encodable.encode i) with h2 | h2 | h2
      · exact Or.inl (Or.inr ⟨h1, h2⟩)
      · exact absurd (Encodable.encode_injective h2) h
      · exact Or.inr (Or.inr ⟨h1.symm, h2⟩)
    · exact Or.inr (Or.inl h1)
  have htrans {i j k : ι} (h : R k j) (h' : R j i) : R k i := by
    rcases h with h | ⟨h, h2⟩ <;> rcases h' with h' | ⟨h', h2'⟩
    · exact Or.inl (h.trans h')
    · exact Or.inl (h' ▸ h)
    · exact Or.inl (h ▸ h')
    · exact Or.inr ⟨h.trans h', h2.trans h2'⟩
  have hle {i j : ι} (h : R j i) : (s j : ℝ) ≤ s i := by
    rcases h with h | ⟨h, -⟩
    · exact h.le
    · rw [h]
  -- the total length of the earlier stops
  let P (i : ι) : ℝ := ∑' j, if R j i then c j else 0
  have hsum (p : ι → Prop) [DecidablePred p] : Summable fun j ↦ if p j then c j else 0 := by
    refine hC.summable.of_nonneg_of_le (fun j ↦ ?_) fun j ↦ ?_ <;> split_ifs
    exacts [(hc j).le, le_rfl, le_rfl, (hc j).le]
  have hP0 (i : ι) : 0 ≤ P i := tsum_nonneg fun j ↦ by
    split_ifs
    exacts [(hc j).le, le_rfl]
  have hadd (i : ι) : P i + c i = ∑' j, if R j i ∨ j = i then c j else 0 := by
    rw [← tsum_ite_eq i c, ← (hsum _).tsum_add (hsum _)]
    refine tsum_congr fun j ↦ ?_
    by_cases h : j = i
    · subst h
      simp [hirr]
    · simp [h]
  have hPlt {i j : ι} (h : R j i) : P j + c j ≤ P i := by
    rw [hadd]
    refine (hsum _).tsum_le_tsum (fun k ↦ ?_) (hsum _)
    by_cases h1 : R k j ∨ k = j
    · have h2 : R k i := by
        rcases h1 with h1 | rfl
        exacts [htrans h1 h, h]
      rw [ite_eq_left h1, ite_eq_left h2]
    · rw [ite_eq_right h1]
      split_ifs
      exacts [(hc k).le, le_rfl]
  have hPC (i : ι) : P i + c i ≤ C := by
    rw [hadd, ← hC.tsum_eq]
    refine (hsum _).tsum_le_tsum (fun k ↦ ?_) hC.summable
    split_ifs
    exacts [le_rfl, (hc k).le]
  have hC0 : 0 ≤ C := hC.nonneg fun i ↦ (hc i).le
  -- the clocks
  let S (i : ι) : ℝ := s i + P i
  have hS0 (i : ι) : 0 ≤ S i := add_nonneg (s i).property.1 (hP0 i)
  have hS1 (i : ι) : S i + c i ≤ 1 + C := by
    have := hPC i
    have := (s i).property.2
    change (s i : ℝ) + P i + c i ≤ 1 + C
    linarith
  have hSlt {i j : ι} (h : R j i) : S j + c j ≤ S i := by
    have := hPlt h
    have := hle h
    change (s j : ℝ) + P j + c j ≤ s i + P i
    linarith
  let w (i : ι) (x : ℝ) : unitInterval := projIcc 0 1 zero_le_one ((x - S i) / c i)
  have hw (i : ι) : Continuous (w i) := by
    refine continuous_projIcc.comp ?_
    fun_prop
  have hw0 {i : ι} {x : ℝ} (h : x ≤ S i) : w i x = 0 :=
    projIcc_of_le_left _ (div_nonpos_of_nonpos_of_nonneg (by linarith) (hc i).le)
  have hw1 {i : ι} {x : ℝ} (h : S i + c i ≤ x) : w i x = 1 :=
    projIcc_of_right_le _ ((one_le_div (hc i)).2 (by linarith))
  have hbound (i : ι) (x : ℝ) : ‖c i * w i x‖ ≤ c i := by
    rw [Real.norm_of_nonneg (mul_nonneg (hc i).le (w i x).property.1)]
    exact mul_le_of_le_one_right (hc i).le (w i x).property.2
  let G (x : ℝ) : ℝ := x - ∑' i, c i * w i x
  have hG : Continuous G := by
    refine continuous_id.sub (continuous_tsum (fun i ↦ ?_) hC.summable hbound)
    have := hw i
    fun_prop
  have key (x : ℝ) (i : ι) (h0 : w i x ≠ 0) (h1 : w i x ≠ 1) :
      G x = s i ∧ ∀ j, j ≠ i → w j x = 0 ∨ w j x = 1 := by
    have h2 : S i < x := not_le.1 fun h ↦ h0 (hw0 h)
    have h3 : x < S i + c i := not_le.1 fun h ↦ h1 (hw1 h)
    have h4 {j : ι} (h : R j i) : w j x = 1 := hw1 ((hSlt h).trans h2.le)
    have h5 {j : ι} (h : R i j) : w j x = 0 := hw0 (h3.le.trans (hSlt h))
    refine ⟨?_, fun j hj ↦ (htri i j hj).elim (fun h ↦ Or.inr (h4 h)) fun h ↦ Or.inl (h5 h)⟩
    have h6 : (w i x : ℝ) = (x - S i) / c i := by
      change ((projIcc 0 1 _ _ : unitInterval) : ℝ) = _
      rw [projIcc_of_mem _ ⟨div_nonneg (by linarith) (hc i).le,
        (div_le_one (hc i)).2 (by linarith)⟩]
    have h7 : ∑' j, c j * (w j x : ℝ) = P i + (x - S i) := by
      rw [← tsum_ite_eq i fun _ ↦ x - S i, ← (hsum _).tsum_add]
      · refine tsum_congr fun j ↦ ?_
        by_cases hj : j = i
        · subst hj
          rw [ite_eq_right (hirr j), ite_eq_left rfl, h6, mul_div_cancel₀ _ (hc j).ne', zero_add]
        · rw [ite_eq_right hj, add_zero]
          rcases htri i j hj with h | h
          · rw [h4 h, ite_eq_left h]
            simp
          · rw [h5 h, ite_eq_right fun h' ↦ hirr _ (htrans h h')]
            simp
      · exact (hasSum_ite_eq i _).summable
    change x - ∑' j, c j * (w j x : ℝ) = _
    rw [h7]
    change x - (P i + (x - (s i + P i))) = _
    ring
  refine ⟨fun t ↦ G (t * (1 + C)), fun i t ↦ w i (t * (1 + C)), hG.comp (by fun_prop),
    fun i ↦ (hw i).comp (by fun_prop), ?_, ?_, fun i ↦ hw0 ?_, fun i ↦ hw1 ?_, fun t i ↦ key _ i⟩
  · change (0 : unitInterval) * (1 + C) - ∑' i, c i * (w i _ : ℝ) = 0
    rw [show ((0 : unitInterval) : ℝ) * (1 + C) = 0 by simp,
      tsum_congr fun i ↦ show c i * (w i 0 : ℝ) = 0 by rw [hw0 (hS0 i)]; simp, tsum_zero, sub_zero]
  · change (1 : unitInterval) * (1 + C) - ∑' i, c i * (w i _ : ℝ) = 1
    rw [show ((1 : unitInterval) : ℝ) * (1 + C) = 1 + C by simp,
      tsum_congr fun i ↦ show c i * (w i (1 + C) : ℝ) = c i by rw [hw1 (hS1 i)]; simp, hC.tsum_eq,
      add_sub_cancel_right]
  · simpa using hS0 i
  · simpa using hS1 i

end TopologyByExample.OpenProblems.Resolved.EvenCovers
