/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Repeating supported homeomorphisms on separated balls

Translate a homeomorphism supported in one ball to every ball of a
separated family. A uniform margin between supports gives uniform
continuity on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Metric

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E]
    {C : Set E} {b R : ℝ} {g : E ≃ₜ E} {x c : E}

open Classical in
/-- The translates of a single map on the open balls of a given family. -/
def copies (C : Set E) (b : ℝ) (g : E ≃ₜ E) (x : E) : E :=
  if h : ∃ c ∈ C, dist x c < b then g (x - h.choose) + h.choose else x

theorem copies_near (hC : C.Pairwise fun c d ↦ 2 * b ≤ dist c d)
    (hc : c ∈ C) (hx : dist x c < b) : copies C b g x = g (x - c) + c := by
  have h : ∃ c ∈ C, dist x c < b := ⟨c, hc, hx⟩
  have he : h.choose = c := by
    by_contra hn
    linarith [hC h.choose_spec.1 hc hn, h.choose_spec.2, dist_triangle_left h.choose c x]
  rw [copies, dite_eq_left h, he]

theorem copies_far (hg : ∀ x, R ≤ ‖x‖ → g x = x)
    (hx : ∀ c ∈ C, R ≤ dist x c) : copies C b g x = x := by
  unfold copies
  split
  next h =>
    rw [hg _ (by rw [← dist_eq_norm]; exact hx _ h.choose_spec.1), sub_add_cancel]
  next => rfl

theorem copies_left (hC : C.Pairwise fun c d ↦ 2 * b ≤ dist c d)
    (hR : R < b) (hg : ∀ x, R ≤ ‖x‖ → g x = x) :
    LeftInverse (copies C b g.symm) (copies C b g) := by
  intro x
  by_cases h : ∃ c ∈ C, dist x c < b
  · obtain ⟨c, hc, hx⟩ := h
    have hi : ‖g (x - c)‖ < b := by
      by_contra! hn
      have he := g.injective (hg _ (hR.le.trans hn))
      rw [he, ← dist_eq_norm] at hn
      exact hx.not_ge hn
    rw [copies_near hC hc hx, copies_near hC hc (x := g (x - c) + c)
      (by rw [dist_eq_norm, add_sub_cancel_right]; exact hi),
      add_sub_cancel_right, g.symm_apply_apply, sub_add_cancel]
  · have hx (f : E ≃ₜ E) : copies C b f x = x := dite_eq_right h
    rw [hx, hx]

/-- The repeated map is uniformly continuous with a modulus coming from one ball. -/
theorem copies_uniform [ProperSpace E] (hC : C.Pairwise fun c d ↦ 2 * b ≤ dist c d)
    (hR : R < b) (hg : ∀ x, R ≤ ‖x‖ → g x = x) : UniformContinuous (copies C b g) := by
  apply Metric.uniformContinuous_iff.mpr
  intro ε hε
  have hu := (isCompact_closedBall (0 : E) b).uniformContinuousOn_of_continuous
    g.continuous.continuousOn
  obtain ⟨δ, hδ, he⟩ := Metric.uniformContinuousOn_iff.mp hu ε hε
  refine ⟨min δ (min ε (b - R)), lt_min hδ (lt_min hε (sub_pos.mpr hR)), ?_⟩
  intro x y hd
  rw [lt_min_iff, lt_min_iff] at hd
  by_cases hn : ∃ c ∈ C, dist x c < R ∨ dist y c < R
  · obtain ⟨c, hc, hn⟩ := hn
    have hx : dist x c < b := by
      rcases hn with h | h <;> linarith [dist_triangle x y c]
    have hy : dist y c < b := by
      rcases hn with h | h <;> linarith [dist_triangle_left y c x]
    rw [copies_near hC hc hx, copies_near hC hc hy, dist_eq_norm,
      add_sub_add_right_eq_sub, ← dist_eq_norm]
    refine he _ (mem_closedBall_zero_iff.mpr (dist_eq_norm x c ▸ hx.le))
      _ (mem_closedBall_zero_iff.mpr (dist_eq_norm y c ▸ hy.le)) ?_
    rw [dist_eq_norm, sub_sub_sub_cancel_right, ← dist_eq_norm]
    exact hd.1
  · push Not at hn
    rw [copies_far hg (fun c hc ↦ (hn c hc).1), copies_far hg (fun c hc ↦ (hn c hc).2)]
    exact hd.2.1

end TopologyByExample.FixedPointIndex.CollarFill
