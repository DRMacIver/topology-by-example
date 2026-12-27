/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphLifts

/-!
# A rational change of scale ending in a translation

Choose the threshold freely. The two affine lifts agree at the
one graph point over that threshold, so the two closed pieces
fit continuously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

namespace Example

variable {A : Example}

/-- Dilation by r up to s, after which the displacement is constant. -/
def stretch (r : ℚ) (s t : ℝ) : ℝ :=
  if t ≤ s then (r : ℝ) * t else ((r : ℝ) * s - s) + t

theorem continuous_stretch (h : Linear A.graph) (r : ℚ) (s : ℝ) :
    Continuous (A.lift (stretch r s)) := by
  have hh : Continuous (A.lift fun t ↦ (r : ℝ) * t) := by
    simpa using continuous_affine h 0 r
  have ht : Continuous (A.lift fun t ↦ ((r : ℝ) * s - s) + t) := by
    simpa using continuous_affine h ((r : ℝ) * s - s) 1
  have he (p : A.graph) (hp : A.axis p = s) :
      (A.lift (fun t ↦ (r : ℝ) * t)) p =
        (A.lift (fun t ↦ ((r : ℝ) * s - s) + t)) p := by simp [lift, hp]
  have hc := Continuous.if_le hh ht A.continuous_axis continuous_const he
  refine hc.congr (fun p ↦ ?_)
  by_cases hp : A.axis p ≤ s <;> simp [lift, stretch, hp]

theorem stretch_inverse {r : ℚ} (hr : 0 < r) (s : ℝ) :
    LeftInverse (stretch r⁻¹ (r * s)) (stretch r s) := by
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  intro t
  by_cases ht : t ≤ s
  · have he := mul_le_mul_of_nonneg_left ht hr'.le
    simp only [stretch, ht, he, ↓reduceIte, Rat.cast_inv, inv_mul_cancel_left₀ hr'.ne']
  have he : ¬(r : ℝ) * s - s + t ≤ r * s := by linarith
  simp only [stretch, ite_eq_right ht, ite_eq_right he, Rat.cast_inv,
    inv_mul_cancel_left₀ hr'.ne']
  ring

theorem acts_stretch (h : Linear A.graph) {r : ℚ} (hr : 0 < r) (s : ℝ) :
    A.Acts (stretch r s) := by
  refine acts_of_inverse (continuous_stretch h r s)
    (continuous_stretch h r⁻¹ (r * s)) (stretch_inverse hr s) ?_
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  simpa only [inv_inv, Rat.cast_inv, inv_mul_cancel_left₀ hr'.ne'] using
    (stretch_inverse (inv_pos.mpr hr) (r * s))

end Example

end

end TopologyByExample.JonesGraph
