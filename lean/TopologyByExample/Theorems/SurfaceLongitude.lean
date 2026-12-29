/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePole
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Ring

/-!
# Oriented stereographic coordinates

Choose a pole off a given closed arc. One of the two orientations
of stereographic projection is strictly increasing along the arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

/-- A signed stereographic coordinate on a punctured circle. -/
structure Longitude where
  /-- The omitted point. -/
  pivot : Circle
  /-- Orientation. -/
  sign : ℝ
  /-- The orientation has square one. -/
  square : sign * sign = 1

namespace Longitude

variable (p : Longitude)

/-- The real coordinate of a point away from the pole. -/
def read (z : Circle) : ℝ := p.sign * pole ((p.pivot⁻¹ * z : Circle) : ℂ)

/-- The circle point at a given coordinate. -/
def write (t : ℝ) : Circle := p.pivot * cayley (p.sign * t)

theorem read_write (t : ℝ) : p.read (p.write t) = t := by
  unfold read write
  rw [inv_mul_cancel_left, pole_cayley, ← mul_assoc, p.square, one_mul]

theorem write_ne (t : ℝ) : p.write t ≠ p.pivot := by
  intro h
  exact cayley_ne (p.sign * t) (mul_left_cancel (h.trans (mul_one p.pivot).symm))

theorem injective_write : Injective p.write :=
  LeftInverse.injective p.read_write

theorem continuous_write : Continuous p.write :=
  continuous_const.mul (continuous_cayley.comp (continuous_const.mul continuous_id))

variable {p} {z : Circle}

theorem write_read (hz : z ≠ p.pivot) : p.write (p.read z) = z := by
  have h : p.pivot⁻¹ * z ≠ 1 := mt inv_mul_eq_one.mp hz.symm
  unfold write read
  rw [← mul_assoc, p.square, one_mul, cayley_pole h, mul_inv_cancel_left]

theorem continuousAt_read (hz : z ≠ p.pivot) : ContinuousAt p.read z := by
  have h : p.pivot⁻¹ * z ≠ 1 := mt inv_mul_eq_one.mp hz.symm
  exact continuousAt_const.mul
    ((continuousAt_pole_coe h).comp (continuousAt_const.mul continuousAt_id))

theorem increasing {a d : ℝ} (had : a ≤ d) {γ : ℝ → Circle}
    (hc : ContinuousOn γ (Icc a d)) (hi : InjOn γ (Icc a d)) {q : Circle}
    (hq : q ∉ γ '' Icc a d) :
    ∃ p : Longitude, p.pivot = q ∧ StrictMonoOn (p.read ∘ γ) (Icc a d) := by
  let p : Longitude := ⟨q, 1, one_mul _⟩
  have hn (t : ℝ) (ht : t ∈ Icc a d) : γ t ≠ p.pivot := fun h ↦ hq ⟨t, ht, h⟩
  have hc' : ContinuousOn (p.read ∘ γ) (Icc a d) :=
    fun t ht ↦ (continuousAt_read (hn t ht)).comp_continuousWithinAt (hc t ht)
  have hi' : InjOn (p.read ∘ γ) (Icc a d) := by
    intro t ht u hu he
    exact hi ht hu ((write_read (hn t ht)).symm.trans
      ((congrArg p.write he).trans (write_read (hn u hu))))
  rcases hc'.strictMonoOn_of_injOn_Icc' had hi' with h | h
  · exact ⟨p, rfl, h⟩
  refine ⟨⟨q, -1, by ring⟩, rfl, fun t ht u hu htu ↦ ?_⟩
  simpa only [comp_apply, read, p, neg_one_mul, neg_lt_neg_iff, one_mul] using h ht hu htu

end Longitude

end TopologyByExample.FixedPointIndex.Surface
