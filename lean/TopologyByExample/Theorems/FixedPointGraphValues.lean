/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.Linarith

/-!
# Extending the data for a graph shift

Extend old coordinates and displacements across an injective projection
of a compact space. Clamping the former and cutting off the latter keeps
the support in the desired strip without changing any prescribed motion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]

/-- A bounded continuous extension on the portion where a function
already satisfies a prescribed bound. -/
theorem extend_clamped {z : X → E} (hz : IsClosedEmbedding z) {a : X → ℝ} (ha : Continuous a)
    {A : ℝ} (hA : 0 ≤ A) :
    ∃ b : E → ℝ, Continuous b ∧ (∀ y, |b y| ≤ A) ∧ ∀ x, |a x| ≤ A → b (z x) = a x := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' hz (⟨a, ha⟩ : C(X, ℝ))
  refine ⟨fun y ↦ max (-A) (min A (g y)), by fun_prop, fun y ↦ ?_, fun x hx ↦ ?_⟩
  · exact abs_le.mpr ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
  · change max (-A) (min A (g (z x))) = a x
    rw [show g (z x) = a x from congrFun hg x, min_eq_right (abs_le.mp hx).2,
      max_eq_right (abs_le.mp hx).1]

/-- Extend prescribed shifts without disturbing stationary assignments.
The shift vanishes outside the open half-unit ball of the base. -/
theorem graph_shift_values [CompactSpace X] {z : X → E} (hz : Continuous z)
    (hi : Function.Injective z) {u w : X → ℝ} (hu : Continuous u) (hw : Continuous w)
    {A : ℝ} (hA : 0 ≤ A) (hb : ∀ x, |w x| ≤ min A (1 / 4))
    (hm : ∀ x, w x ≠ 0 → |u x| ≤ 1 / 6 ∧ ‖z x‖ ≤ 1 / 4) :
    ∃ s v : E → ℝ, Continuous s ∧ Continuous v ∧ (∀ y, |s y| ≤ 1 / 6) ∧
      (∀ y, |v y| ≤ min A (1 / 4)) ∧ (∀ y, 1 / 2 ≤ ‖y‖ → v y = 0) ∧
      ∀ x, v (z x) = w x ∧ (u x = s (z x) ∨ v (z x) = 0) := by
  obtain ⟨s, hs, hs', he⟩ := extend_clamped (hz.isClosedEmbedding hi) hu
    (show (0 : ℝ) ≤ 1 / 6 by norm_num)
  obtain ⟨d, hd, hd', hd''⟩ := extend_clamped (hz.isClosedEmbedding hi) hw
    (le_min hA (show (0 : ℝ) ≤ 1 / 4 by norm_num))
  let β (y : E) := max 0 (min 1 (2 - 4 * ‖y‖))
  refine ⟨s, fun y ↦ β y * d y, hs, by unfold β; fun_prop, hs', fun y ↦ ?_, fun y hy ↦ ?_,
    fun x ↦ ?_⟩
  · rw [abs_mul, abs_of_nonneg (show 0 ≤ β y from le_max_left _ _)]
    exact (mul_le_of_le_one_left (abs_nonneg _) (max_le zero_le_one
      (min_le_left _ _))).trans (hd' y)
  · dsimp only [β]
    rw [max_eq_left ((min_le_right _ _).trans (by linarith)), zero_mul]
  · dsimp only
    rw [hd'' x (hb x)]
    by_cases h : w x = 0
    · simp [h]
    obtain ⟨h₁, h₂⟩ := hm x h
    have : β (z x) = 1 := by
      unfold β
      rw [min_eq_left (by linarith), max_eq_right zero_le_one]
    rw [this, one_mul]
    exact ⟨rfl, Or.inl (he x h₁).symm⟩

end TopologyByExample.FixedPointIndex
