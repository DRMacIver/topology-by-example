/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Sectors
public import TopologyByExample.Spaces.CarpetPlane.Variation
import Mathlib.Tactic.Linarith

/-!
# Contracting a square while controlling nearby squares

Points separated from a square by at least their mutual distance move under a radial
contraction to points at most five times that distance apart, up to an arbitrarily
small additive error. This estimate allows nearby smaller squares to be kept small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

namespace Collar

variable (C : Collar) (c : P) {x y : P}

/-- The plane contraction with the specified centre and profile. -/
def homeo : P ≃ₜ P := radialHomeo c C.scalar C.strict C.centre

theorem dist_homeo (x : P) : dist (C.homeo c x) c = C.profile (dist x c) := by
  by_cases h : x = c
  · subst x
    change dist (radial c C.profile c) c = _
    rw [radial_center, dist_self, C.centre]
  exact radial_dist (f := C.profile) h (C.centre ▸ C.strict.monotone dist_nonneg)

theorem regular : Regular (C.homeo c) := by
  refine radial_regularOn (c := c) (h := C.scalar) (axis_generated C.strict) ?_
  intro x _ hx
  exact C.centre ▸ C.strict (dist_pos.mpr hx)

theorem supported : Supported (ball c (C.r + C.d)) (C.homeo c) :=
  fun _ hx ↦ radial_fixed (f := C.profile) (C.outer (le_of_not_gt hx))

theorem image : C.homeo c '' ball c C.r = ball c C.b := by
  have h (x : P) : C.homeo c x ∈ ball c C.b ↔ x ∈ ball c C.r := by
    rw [mem_ball, C.dist_homeo, ← C.edge, C.strict.lt_iff_lt]
    rfl
  refine Subset.antisymm (image_subset_iff.mpr fun z hz ↦ (h z).mpr hz) ?_
  intro z hz
  exact ⟨(C.homeo c).symm z, (h _).mp (by simpa using hz), (C.homeo c).apply_symm_apply z⟩

private theorem distort_le (hx : C.r + dist x y ≤ dist x c) (hy : dist x c ≤ dist y c) :
    dist (C.homeo c x) (C.homeo c y) ≤ C.variation + 5 * dist x y := by
  let v := C.profile (dist y c) / dist y c
  let z := c + v • (x - c)
  have hr : C.r ≤ dist x c := (le_add_of_nonneg_right dist_nonneg).trans hx
  have hv : 0 ≤ v := div_nonneg (C.centre ▸ C.strict.monotone dist_nonneg) dist_nonneg
  have hv' : v ≤ 2 := C.factor (hr.trans hy)
  have hx' := C.radius.trans_le hr
  have hzx : dist (C.homeo c x) z = |C.profile (dist x c) - v * dist x c| := by
    change dist (radial c C.profile x) (c + v • (x - c)) = _
    rw [radial, dist_eq_norm, add_sub_add_left_eq_sub, ← sub_smul, norm_smul,
      Real.norm_eq_abs, ← dist_eq_norm]
    have hev (t : ℝ) : |t| * dist x c = |t * dist x c| := by
      rw [abs_mul, abs_of_pos hx']
    rw [hev, sub_mul, div_mul_cancel₀ _ hx'.ne']
  have hzy : dist z (C.homeo c y) = v * dist x y := by
    change dist (c + v • (x - c)) (c + v • (y - c)) = _
    rw [dist_eq_norm, add_sub_add_left_eq_sub, ← smul_sub, sub_sub_sub_cancel_right,
      norm_smul, Real.norm_eq_abs, abs_of_nonneg hv, dist_eq_norm]
  have h₁ : dist y c - dist x c ≤ dist x y := by
    linarith [dist_triangle y x c, dist_comm x y]
  have h₂ := C.diff hr hy (h₁.trans (by linarith))
  have h₃ : v * dist y c = C.profile (dist y c) :=
    div_mul_cancel₀ _ (hx'.trans_le hy).ne'
  have h₄ := C.strict.monotone hy
  have h₅ := mul_le_mul_of_nonneg_left h₁ hv
  have h₆ := mul_le_mul_of_nonneg_right hv' (dist_nonneg (x := x) (y := y))
  apply (dist_triangle _ z _).trans
  rw [hzx, hzy, ← le_sub_iff_add_le, abs_le]
  constructor <;> linarith [C.variation_nonneg, mul_le_mul_of_nonneg_left hy hv,
    dist_nonneg (x := x) (y := y)]

theorem distortion (hx : C.r + dist x y ≤ dist x c) (hy : C.r + dist x y ≤ dist y c) :
    dist (C.homeo c x) (C.homeo c y) ≤ C.variation + 5 * dist x y := by
  rcases le_total (dist x c) (dist y c) with h | h
  · exact C.distort_le c hx h
  rw [dist_comm, dist_comm x y]
  exact C.distort_le c (by rwa [dist_comm]) h

end Collar

/-- Shrink the given square with support in a collar, preserving small distances
between points sufficiently far from the square. -/
theorem contract (c : P) {r b d ε : ℝ} (hb : 0 < b) (hbr : b < r)
    (hd : 0 < d) (hdr : d < r) (hε : 0 < ε) :
    ∃ g : P ≃ₜ P, Regular g ∧ Supported (ball c (r + d)) g ∧
      g '' ball c r = ball c b ∧ ∀ x y, r + dist x y ≤ dist x c →
        r + dist x y ≤ dist y c → dist (g x) (g y) < ε + 5 * dist x y := by
  obtain ⟨C, rfl, rfl, rfl, he⟩ := Collar.choose hb hbr hd hdr hε
  exact ⟨C.homeo c, C.regular c, C.supported c, C.image c, fun _ _ hx hy ↦
    (C.distortion c hx hy).trans_lt (add_lt_add_left he _)⟩

end TopologyByExample.CarpetPlane
