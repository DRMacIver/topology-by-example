/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenI0.Combination
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# One-step approximation and arbitrary accuracy

An approximation with error at most one half of the original bound can be
iterated on rescaled residuals. The total mass remains bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section

variable {E : Set ℤ}

/-- An approximation on a part of the given set of integers. -/
def Fits (S : Set E) (V : Set Circle) (f : E → ℂ) (C ε : ℝ) : Prop :=
  ∃ p : Trig, p.Inside V ∧ p.mass ≤ C ∧ ∀ n ∈ S, ‖f n - p.eval n.val‖ ≤ ε

/-- Approximation of every unit-bounded function with error at most one half. -/
def Step (S : Set E) (V : Set Circle) (C : ℝ) : Prop :=
  0 ≤ C ∧ ∀ f : E → ℂ, (∀ n ∈ S, ‖f n‖ ≤ 1) → Fits S V f C (1 / 2)

/-- Arbitrarily accurate approximation of all individual characters, at bounded cost. -/
def Characters (S : Set E) (V : Set Circle) : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ z : Circle, ∀ ε > 0, Fits S V (fun n ↦ wave z n.val) C ε

variable {S : Set E} {V : Set Circle} {C : ℝ}

theorem twice_norm (z : ℂ) : ‖2 * z‖ = 2 * ‖z‖ := by simp

theorem Step.iterate (h : Step S V C) (m : ℕ) (f : E → ℂ) (hf : ∀ n ∈ S, ‖f n‖ ≤ 1) :
    Fits S V f (2 * C) ((1 / 2 : ℝ) ^ m) := by
  induction m generalizing f with
  | zero =>
    obtain ⟨p, hp, hm, he⟩ := h.2 f hf
    exact ⟨p, hp, by linarith [h.1], fun n hn ↦ (he n hn).trans (by norm_num)⟩
  | succ m ih =>
    obtain ⟨p, hp, hm, he⟩ := h.2 f hf
    let g (n : E) := 2 * (f n - p.eval n.val)
    have hg (n : E) (hn : n ∈ S) : ‖g n‖ ≤ 1 := by
      unfold g
      rw [twice_norm]
      linarith [he n hn]
    obtain ⟨q, hq, hqm, hqe⟩ := ih g hg
    refine ⟨p.append (q.scale (1 / 2)), hp.append (hq.scale _), ?_, fun n hn ↦ ?_⟩
    · rw [Trig.mass_append, Trig.mass_scale, norm_div, norm_one, Complex.norm_ofNat]
      linarith
    · rw [Trig.eval_append, Trig.eval_scale, pow_succ]
      have e : f n - (p.eval n.val + 1 / 2 * q.eval n.val) =
          (g n - q.eval n.val) * (1 / 2) := by unfold g; ring
      rw [e, norm_mul, norm_div, norm_one, Complex.norm_ofNat]
      exact mul_le_mul_of_nonneg_right (hqe _ hn) (by norm_num)

theorem Step.characters (h : Step S V C) : Characters S V := by
  refine ⟨2 * C, mul_nonneg zero_le_two h.1, fun z ε hε ↦ ?_⟩
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (one_half_lt_one : (1 / 2 : ℝ) < 1)
  obtain ⟨p, hp, hpm, he⟩ := h.iterate m (fun n ↦ wave z n.val)
    (fun _ _ ↦ (norm_wave _ _).le)
  exact ⟨p, hp, hpm, fun n hn ↦ (he n hn).trans hm.le⟩

end
end TopologyByExample.OpenI0
