/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.Order.Lattice

/-!
# Pushing away from a point on a convex obstacle

Push radially out to a sphere, leaving the exterior fixed. A point
starting off the convex obstacle cannot reach it, since the original
point lies between the centre and its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {p x : E} {R : ℝ}

/-- Push radially away from p to distance at least R. This function
is used only on the complement of p. -/
@[expose] def pushCenter (p : E) (R : ℝ) (x : E) : E :=
  p + max 1 (R / dist x p) • (x - p)

theorem pushCenter_continuousOn (p : E) (R : ℝ) :
    ContinuousOn (pushCenter p R) {x | x ≠ p} := by
  have hd : ContinuousOn (fun x ↦ R / dist x p) {x | x ≠ p} :=
    continuousOn_const.div₀ (continuous_id.dist continuous_const).continuousOn
      (fun _ h ↦ dist_ne_zero.mpr h)
  exact continuousOn_const.add ((continuousOn_const.sup hd).smul
    (continuousOn_id.sub continuousOn_const))

theorem pushCenter_fixed (hR : 0 < R) (h : R ≤ dist x p) : pushCenter p R x = x := by
  rw [pushCenter, max_eq_left ((div_le_one (hR.trans_le h)).mpr h), one_smul, add_sub_cancel]

theorem pushCenter_dist (hx : x ≠ p) :
    dist (pushCenter p R x) p = max (dist x p) R := by
  have hd : 0 < dist x p := dist_pos.mpr hx
  rw [pushCenter, dist_eq_norm, add_sub_cancel_left, norm_smul,
    Real.norm_of_nonneg (zero_le_one.trans (le_max_left _ _)), ← dist_eq_norm,
    max_mul_of_nonneg _ _ hd.le, one_mul, div_mul_cancel₀ _ hd.ne']

/-- A convex set containing the centre has invariant complement. -/
theorem pushCenter_outside {C : Set E} (hc : Convex ℝ C) (hp : p ∈ C) (hx : x ∉ C) (R : ℝ) :
    pushCenter p R x ∉ C := by
  intro h
  let t := max 1 (R / dist x p)
  have ht : 1 ≤ t := le_max_left _ _
  have ht' : 0 < t := zero_lt_one.trans_le ht
  have hmem := hc.add_smul_sub_mem hp h
    (show t⁻¹ ∈ Icc (0 : ℝ) 1 from ⟨inv_nonneg.mpr ht'.le, inv_le_one_of_one_le₀ ht⟩)
  change p + t⁻¹ • (p + t • (x - p) - p) ∈ C at hmem
  rw [add_sub_cancel_left, inv_smul_smul₀ ht'.ne', add_sub_cancel] at hmem
  exact hx hmem

/-- A push fixing every point at distance at least R preserves
avoidance of sets strictly farther away than R. -/
theorem pushCenter_avoids {P : Set E} (hR : 0 < R)
    (hp : ∀ y ∈ P, R < dist y p) (hx : x ∉ P) (hne : x ≠ p) :
    pushCenter p R x ∉ P := by
  rcases le_total R (dist x p) with h | h
  · rwa [pushCenter_fixed hR h]
  intro hmem
  have hd := hp _ hmem
  rw [pushCenter_dist hne, max_eq_right h] at hd
  exact hd.false

end TopologyByExample.FixedPointIndex
