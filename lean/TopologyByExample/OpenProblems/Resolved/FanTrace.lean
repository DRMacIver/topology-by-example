/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanWindow
import Mathlib.Tactic.Linarith

/-!
# The inequalities for successive projections

The next projection lies between zero and the current residual. If the output
is large enough, the new constraint still fixes the current projection.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

/-- A forward step and its backward equation share the same projections. -/
structure Trace (δ : ℝ) (b : Weight) (x y r : ℕ → ℝ) : Prop where
  move : ∀ i, r (i + 1) = damp δ (window δ b y i (r i)) + x i
  split : ∀ i, r i = y i + window δ b y (i + 1) (r (i + 1))

variable {δ : ℝ} {b : Weight} {x y r : ℕ → ℝ}

theorem Trace.run (h : Trace δ b x y r) (hd : 0 < δ) :
    Run δ b x y r (fun i ↦ window δ b y i (r i)) := by
  let s (i : ℕ) := window δ b y i (r i)
  have nested (i : ℕ) : window δ b y i (s (i+1)) = s (i+1) :=
    window_fix hd b y i (r (i+1)) (cap_mem (floor_nn hd i) (scale_pos hd b i) (y i) _)
  have order (i : ℕ) :
      (0 ≤ y i ∧ 0 ≤ s (i+1) ∧ s (i+1) ≤ s i ∧ s i ≤ r i) ∨
      (y i ≤ 0 ∧ s (i+1) ≤ 0 ∧ s i ≤ s (i+1) ∧ r i ≤ s i) := by
    have hp : 0 ≤ y i * s (i+1) := cap_sign (floor_nn hd i) (scale_pos hd b i) _ _
    have he : r i = y i + s (i+1) := h.split i
    have hm : s i ∈ uIcc 0 (r i) := window_mem hd b y i _
    rw [mem_uIcc] at hm
    rcases mul_nonneg_iff.mp hp with ⟨hy, hs⟩ | ⟨hy, hs⟩
    · have hk := window_mono hd b y i (show s (i+1) ≤ r i by linarith)
      rw [nested] at hk
      exact Or.inl ⟨hy, hs, hk, by rcases hm with ⟨_, ht⟩ | ⟨_, ht⟩ <;> linarith⟩
    · have hk := window_mono hd b y i (show r i ≤ s (i+1) by linarith)
      rw [nested] at hk
      exact Or.inr ⟨hy, hs, hk, by rcases hm with ⟨ht, _⟩ | ⟨ht, _⟩ <;> linarith⟩
  refine ⟨rfl, h.move, h.split, fun i ↦ abs_of_between (window_mem hd b y i _), ?_,
    ?_, ?_, ?_, cap_bound (floor_nn hd 0) (scale_pos hd b 0) _ _⟩
  · intro i
    have he : r i = y i + s (i+1) := h.split i
    apply abs_of_between
    rw [mem_uIcc]
    rcases order i with ⟨hy, hs, _, _⟩ | ⟨hy, hs, _, _⟩
    · exact Or.inl ⟨hy, by linarith⟩
    · exact Or.inr ⟨by linarith, hy⟩
  · intro i
    change |r i - s i| ≤ |y i|
    have he : r i = y i + s (i+1) := h.split i
    rcases order i with ⟨hy, _, hk, hr⟩ | ⟨hy, _, hk, hr⟩
    · rw [abs_of_nonneg hy, abs_of_nonneg (sub_nonneg.mpr hr)]
      linarith
    · rw [abs_of_nonpos hy, abs_of_nonpos (sub_nonpos.mpr hr)]
      linarith
  · intro i
    have he : r i - s (i+1) = y i := sub_eq_of_eq_add (h.split i)
    have hh := window_dist hd b y i (r i) (s (i+1))
    rw [nested, he] at hh
    exact hh
  · intro i hy
    have hp : 0 ≤ y i * s i := by
      rcases order i with ⟨ha, hb, hc, _⟩ | ⟨ha, hb, hc, _⟩
      · exact mul_nonneg ha (hb.trans hc)
      · exact mul_nonneg_of_nonpos_of_nonpos ha (hc.trans hb)
    have hc : floorAt δ i + scaleAt δ b i * FanAverage.q (s i) ≤ |y i| := by
      cases i with
      | zero =>
        change 0 + b.val * FanAverage.q (r 0) ≤ |y 0|
        linarith
      | succ i =>
        change δ + δ * FanAverage.q (s (i+1)) ≤ |y (i+1)|
        linarith [mul_le_mul_of_nonneg_left (FanAverage.q_le_one (s (i+1))) hd.le,
          mul_nonneg b.property.1.le (FanAverage.q_nonneg (r 0))]
    have hf : window δ b y (i+1) (s i) = s i := by
      rw [window, window_fix hd b y i (r i) (v := s i) right_mem_uIcc]
      exact cap_fix (floor_nn hd i) (scale_pos hd b i) hp hc
    have hh := window_dist hd b y (i+1) (s i) (r (i+1))
    rw [hf] at hh
    exact hh

end TopologyByExample.OpenProblems.Solutions.Carry
