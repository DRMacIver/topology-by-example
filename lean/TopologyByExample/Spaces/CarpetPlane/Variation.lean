/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Collar
import Mathlib.Tactic.Linarith

/-!
# Small radial variation on relatively separated sets

In the collar, distances from the old boundary differing by a factor of at most two
have output radii differing by an arbitrarily small amount. Extending the estimate
outside the collar costs only the original difference of radii.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

namespace Collar

variable (C : Collar) {x y : ℝ}

/-- A bound for the variation on any one multiplicative scale. -/
def variation : ℝ := (C.r + C.d - C.b) * (2 ^ C.a - 1)

theorem variation_nonneg : 0 ≤ C.variation := mul_nonneg C.length.le
  (sub_nonneg.mpr (Real.one_le_rpow (by norm_num) C.exponent.le))

private theorem power_diff (hx : C.r ≤ x) (hx' : x ≤ C.r + C.d) (hy : x ≤ y)
    (h : y - C.r ≤ 2 * (x - C.r)) : C.power y - C.power x ≤ C.variation := by
  let u := (x - C.r) / C.d
  let v := (y - C.r) / C.d
  have hu : 0 ≤ u := div_nonneg (sub_nonneg.mpr hx) C.width.le
  have hu' : u ≤ 1 := (div_le_one C.width).mpr (by linarith)
  have hv : 0 ≤ v := div_nonneg (sub_nonneg.mpr (hx.trans hy)) C.width.le
  have hv' : v ≤ 2 * u := by
    unfold u v
    rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right h C.width.le
  have h₁ : v ^ C.a ≤ (2 : ℝ) ^ C.a * u ^ C.a := by
    rw [← Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hu]
    exact Real.rpow_le_rpow hv hv' C.exponent.le
  have h₂ : (2 ^ C.a - 1) * u ^ C.a ≤ (2 : ℝ) ^ C.a - 1 :=
    mul_le_of_le_one_right (sub_nonneg.mpr (Real.one_le_rpow (by norm_num) C.exponent.le))
      (Real.rpow_le_one hu hu' C.exponent.le)
  have hv'' : v ^ C.a - u ^ C.a ≤ 2 ^ C.a - 1 := by linarith
  unfold power variation
  rw [add_sub_add_left_eq_sub, ← mul_sub]
  exact mul_le_mul_of_nonneg_left hv'' C.length.le

theorem diff (hx : C.r ≤ x) (hy : x ≤ y) (h : y - x ≤ x - C.r) :
    C.profile y - C.profile x ≤ C.variation + (y - x) := by
  rcases le_total (C.r + C.d) x with hv | hv
  · rw [C.outer hv, C.outer (hv.trans hy)]
    exact le_add_of_nonneg_left C.variation_nonneg
  rw [C.middle hx hv]
  rcases le_total y (C.r + C.d) with he | he
  · rw [C.middle (hx.trans hy) he]
    exact (C.power_diff hx hv hy (by linarith)).trans (le_add_of_nonneg_right
      (sub_nonneg.mpr hy))
  rw [C.outer he]
  have hu := C.power_diff hx hv hv (by linarith)
  rw [C.power_right] at hu
  linarith

theorem factor (hx : C.r ≤ x) : C.profile x / x ≤ 2 := by
  have hx' := C.radius.trans_le hx
  rw [div_le_iff₀ hx']
  rcases le_total (C.r + C.d) x with h | h
  · rw [C.outer h]
    linarith
  have hv := C.strict.monotone h
  rw [C.outer le_rfl] at hv
  linarith [C.narrow]

/-- Any positive variation bound can be obtained at fixed radii and collar width. -/
theorem choose {r b d ε : ℝ} (hb : 0 < b) (hbr : b < r)
    (hd : 0 < d) (hdr : d < r) (hε : 0 < ε) :
    ∃ C : Collar, C.r = r ∧ C.b = b ∧ C.d = d ∧ C.variation < ε := by
  let f (a : ℝ) := (r + d - b) * (2 ^ a - 1)
  have hf : Continuous f := continuous_const.mul
    ((Real.continuous_const_rpow (by norm_num : (2 : ℝ) ≠ 0)).sub continuous_const)
  have h : f 0 < ε := by simpa [f] using hε
  obtain ⟨δ, hδ, hs⟩ := Metric.mem_nhds_iff.mp ((isOpen_lt hf continuous_const).mem_nhds h)
  refine ⟨⟨r, b, d, δ / 2, hb, hbr, hd, hdr, half_pos hδ⟩, rfl, rfl, rfl, hs ?_⟩
  simp [Metric.mem_ball, abs_of_pos hδ, half_lt_self hδ]

end Collar

end TopologyByExample.CarpetPlane
