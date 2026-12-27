/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Travel
public import Mathlib.Tactic.Linarith

/-!
# A Lipschitz bound in the direction of motion

Take the infimum of a positive continuous cost plus half the distance
along a line. For a cost capped at one the infimum can be taken over
a fixed compact interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Shrinking

open scoped NNReal unitInterval

universe u v w z

variable {X : Type*} [MetricSpace X] [AddCommGroup X] [Module ℝ X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

/-- A positive continuous minorant bounded by one and Lipschitz on each
line in the prescribed direction. The bound equals one on an open
neighbourhood of the zero section. -/
theorem exists_line_bound {m : X × X → ℝ} (hm : Continuous m) (hp : ∀ p, 0 < m p)
    (hz : ∀ x, 1 < m (x, 0)) :
    ∃ b : X × X → ℝ, Continuous b ∧ (∀ p, 0 < b p ∧ b p ≤ 1 ∧ b p ≤ m p) ∧
      (∀ x d (t : ℝ), b (x + t • d, d) ≤ b (x, d) + |t| / 2) ∧
      ∃ V : Set (X × X), IsOpen V ∧ (∀ x, (x, 0) ∈ V) ∧ ∀ p ∈ V, b p = 1 := by
  let J := Set.Icc (-2 : ℝ) 2
  have : Nonempty J := ⟨⟨0, by norm_num [J]⟩⟩
  let f (p : X × X) (t : ℝ) := m (p.1 + t • p.2, p.2) + |t| / 2
  have hf : Continuous (fun p : (X × X) × J ↦ f p.1 p.2) := by unfold f; fun_prop
  obtain ⟨u, hu, he⟩ := exists_continuous_min hf
  let b (p : X × X) := min 1 (u p)
  have hb (p) : 0 < b p := by
    obtain ⟨t, ht⟩ := (he p).1
    unfold b
    rw [ht]
    exact lt_min zero_lt_one (add_pos_of_pos_of_nonneg (hp _)
      (div_nonneg (abs_nonneg (t : ℝ)) zero_le_two))
  have hle (p : X × X) (s : ℝ) : b p ≤ f p s := by
    by_cases hs : |s| ≤ 2
    · exact (min_le_right _ _).trans ((he p).2 ⟨s, abs_le.mp hs⟩)
    refine (min_le_left _ _).trans ?_
    unfold f
    linarith [hp (p.1 + s • p.2, p.2)]
  refine ⟨b, continuous_const.min hu,
    fun p ↦ ⟨hb p, min_le_left _ _, by simpa [f] using hle p 0⟩, ?_,
    {p | 1 < u p}, isOpen_lt continuous_const hu, fun x ↦ ?_, fun p h ↦ min_eq_left h.le⟩
  · intro x d t
    rcases le_total 1 (u (x, d)) with h | h
    · unfold b
      rw [min_eq_left h]
      exact (min_le_left _ _).trans (le_add_of_nonneg_right (by positivity))
    obtain ⟨s, hs⟩ := (he (x, d)).1
    refine (hle _ ((s : ℝ) - t)).trans ?_
    change f (x + t • d, d) (s - t) ≤ min 1 (u (x, d)) + |t| / 2
    rw [min_eq_right h, hs]
    simp only [f, sub_smul, add_assoc, add_sub_cancel]
    linarith [abs_sub (s : ℝ) t]
  obtain ⟨s, hs⟩ := (he (x, 0)).1
  change 1 < u (x, 0)
  rw [hs]
  simp only [f, smul_zero, add_zero]
  linarith [hz x, abs_nonneg (s : ℝ)]

end TopologyByExample.Banach.Shrinking
