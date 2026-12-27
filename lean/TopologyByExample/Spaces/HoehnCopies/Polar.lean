/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Direction
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Positive rectangular polar coordinates

Use the rectangular gauge to separate the radius and the direction.
We also record a uniform continuity estimate allowing an arbitrary
change of angle close to the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

/-- The point of angular coordinate `s` and radius `r`. -/
def polar (s r : ℝ) : Plane := (r * (direction s).1, r * (direction s).2)

@[simp] theorem polar_zero (s : ℝ) : polar s 0 = (0, 0) := by simp [polar]

theorem polar_cont : Continuous fun z : Plane ↦ polar z.1 z.2 :=
  (continuous_snd.mul (direction_cont.comp continuous_fst).fst).prodMk
    (continuous_snd.mul (direction_cont.comp continuous_fst).snd)

theorem polar_gauge {s r : ℝ} (hr : 0 ≤ r) : gauge (polar s r) = r * 2 := by
  have he := direction_gauge s
  unfold gauge at he
  simp only [polar, gauge, abs_mul, abs_of_nonneg hr, mul_left_comm 2 r,
    ← mul_max_of_nonneg _ _ hr, he]

theorem polar_inj {s t r u : ℝ} (hr : 0 < r) (hu : 0 < u) (he : polar s r = polar t u) :
    r = u ∧ ∃ k : ℤ, t = s + 3 * k := by
  have h := congrArg gauge he
  rw [polar_gauge hr.le, polar_gauge hu.le] at h
  have hh : r = u := by linarith
  subst u
  obtain ⟨hx, hy⟩ := Prod.mk.inj he
  exact ⟨rfl, direction_inj (Prod.ext (mul_left_cancel₀ hr.ne' hx) (mul_left_cancel₀ hr.ne' hy))⟩

theorem polar_period (s r : ℝ) (k : ℤ) : polar (s + 3 * k) r = polar s r := by
  rw [polar, direction_period]
  rfl

theorem polar_close {ε : ℝ} (D : ℝ) (hε : 0 < ε) :
    ∃ δ > 0, ∀ s ∈ Icc 0 D, ∀ t ∈ Icc 0 D, ∀ r ∈ Icc (0 : ℝ) 3, ∀ u ∈ Icc (0 : ℝ) 3,
      |r - u| < δ → (|s - t| < δ ∨ r < δ ∧ u < δ) → dist (polar s r) (polar t u) < ε := by
  let K : Set Plane := Icc 0 D ×ˢ Icc 0 3
  have hk : IsCompact K := isCompact_Icc.prod isCompact_Icc
  obtain ⟨δ, hδ, hh⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous polar_cont.continuousOn) _ (half_pos hε)
  have h₀ (s : ℝ) (hs : s ∈ Icc 0 D) (r : ℝ) (hr : r ∈ Icc 0 3) (hr' : r < δ) :
      dist (polar s r) ((0, 0) : Plane) < ε / 2 := by
    have h := hh (s,r) ⟨hs, hr⟩ (s,0) ⟨hs, by norm_num⟩ (by
      simpa [Prod.dist_eq, Real.dist_eq, abs_of_nonneg hr.1, hδ] using hr')
    simpa only [polar_zero] using h
  refine ⟨δ, hδ, fun s hs t ht r hr u hu hru hst ↦ ?_⟩
  rcases hst with h | ⟨h, h'⟩
  · exact (hh (s,r) ⟨hs, hr⟩ (t,u) ⟨ht, hu⟩ (by
      simpa only [Prod.dist_eq, Real.dist_eq, max_lt_iff] using And.intro h hru)).trans
        (half_lt_self hε)
  calc
    _ ≤ _ := dist_triangle_right _ _ ((0,0) : Plane)
    _ < _ := by linarith [h₀ s hs r hr h, h₀ t ht u hu h']

end TopologyByExample.HoehnCopies
