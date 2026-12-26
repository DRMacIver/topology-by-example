/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# A transitive estimate for compressed vectors

A pair of vectors comes with an ambient group displacement. A scalar
between zero and one bounds both the displacement and the error in
approximating the source by a multiple of the target. The estimate
composes by multiplying scalars. It is stable under contractions and
left translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Banach.FreeStage

variable {G E F : Type*} [MetricSpace G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Joint control of the vector error and the ambient displacement. -/
def Approximates (g : G) (x : E) (h : G) (y : E) : Prop :=
  ∃ r ∈ Icc (0 : ℝ) 1, ‖x - r • y‖ ≤ (1 - r) / 2 ∧ r * dist g h ≤ 1 - r

namespace Approximates

variable {g h k : G} {x y z : E}

/-- Exact agreement is an approximation. -/
theorem refl (g : G) (x : E) : Approximates g x g x := by
  exact ⟨1, right_mem_Icc.mpr zero_le_one, by simp, by simp⟩

/-- Successive approximations compose without increasing the error constants. -/
theorem trans (h₁ : Approximates g x h y) (h₂ : Approximates h y k z) :
    Approximates g x k z := by
  obtain ⟨r, ⟨hr, hr'⟩, he, hd⟩ := h₁
  obtain ⟨s, ⟨hs, hs'⟩, he', hd'⟩ := h₂
  refine ⟨r * s, ⟨mul_nonneg hr hs, (mul_le_of_le_one_right hr hs').trans hr'⟩, ?_, ?_⟩
  · rw [mul_smul]
    apply (norm_sub_le_norm_sub_add_norm_sub x (r • y) _).trans
    rw [← smul_sub, norm_smul, Real.norm_of_nonneg hr]
    linarith [mul_le_mul_of_nonneg_left he' hr]
  · have h₃ : r * s * dist g h ≤ r * dist g h :=
      mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hr hs') dist_nonneg
    linarith [mul_le_mul_of_nonneg_left (dist_triangle g h k) (mul_nonneg hr hs),
      mul_le_mul_of_nonneg_left hd' hr, mul_le_mul_of_nonneg_right
        (show r * s ≤ r from mul_le_of_le_one_right hr hs') (dist_nonneg (x := h) (y := k))]

/-- The estimate passes through any homogeneous contraction. -/
theorem map (a : Approximates g x h y) (f : E → F)
    (hl : ∀ x r y, f x - r • f y = f (x - (r : ℝ) • y))
    (hn : ∀ x, ‖f x‖ ≤ ‖x‖) : Approximates g (f x) h (f y) := by
  obtain ⟨r, hr, he, hd⟩ := a
  exact ⟨r, hr, by rw [hl]; exact (hn _).trans he, hd⟩

/-- Left translations preserve the estimate for a left-invariant metric. -/
theorem left [Group G] [IsIsometricSMul G G] (a : Approximates g x h y) (k : G) :
    Approximates (k * g) x (k * h) y := by
  simpa only [Approximates, dist_mul_left] using a

/-- Near the unit vector, the estimate forces a small displacement. -/
theorem dist_lt {ε : ℝ} (a : Approximates g x h y) (hy : ‖y‖ = 1)
    (hx : 1 - min (1 / 4) (ε / 4) < ‖x‖) : dist g h < ε := by
  obtain ⟨r, ⟨hr, _⟩, he, hd⟩ := a
  have hu := norm_le_norm_sub_add x (r • y)
  rw [norm_smul, Real.norm_of_nonneg hr, hy] at hu
  have hr' : 1 / 2 < r := by linarith [min_le_left (1 / 4 : ℝ) (ε / 4)]
  have h' : 1 - r < ε / 2 := by linarith [min_le_right (1 / 4 : ℝ) (ε / 4)]
  linarith [mul_le_mul_of_nonneg_right hr'.le (dist_nonneg (x := g) (y := h))]

end Approximates

end TopologyByExample.Banach.FreeStage
