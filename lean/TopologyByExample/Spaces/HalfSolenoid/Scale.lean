/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Model

/-!
# Adjusting the late coordinate maps at the end fibres

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

open ArcFibres

/-- The uniform bound at the coordinate used by the `n`-th approximation. -/
def margin (n : ℕ) := 2 * radius (n + 1)

theorem denominator (n) : 0 < 1 - 2 * margin n := by
  unfold margin
  linarith [rad_small n, rad_step n]

theorem margin_zero : Tendsto margin atTop (𝓝 0) :=
  radius_bound_zero.comp (tendsto_add_atTop_nat 1)

/-- Use the central part of the interval and clamp the two margins to the endpoints. -/
def approx (n : ℕ) (a : M) : I :=
  clamp (((coord (n + 1) a).val - margin n) / (1 - 2 * margin n))

@[fun_prop]
theorem continuous_approx (n) : Continuous (approx n) :=
  continuous_projIcc.comp (((continuous_subtypeVal.comp (coord (n + 1)).continuous).sub
    continuous_const).div_const _)

theorem end_zero (n) {x : M} (h : height x = 0) : approx n x = 0 := by
  have hx := dist_height x (n + 1)
  rw [h, Subtype.dist_eq, Real.dist_eq, abs_le] at hx
  change _ ∧ (coord (n + 1) x).val - 0 ≤ margin n at hx
  exact projIcc_of_le_left zero_le_one (div_nonpos_of_nonpos_of_nonneg
    (sub_nonpos.mpr (by linarith)) (denominator n).le)

theorem end_one (n) {x : M} (h : height x = 1) : approx n x = 1 := by
  have hx := dist_height x (n + 1)
  rw [h, Subtype.dist_eq, Real.dist_eq, abs_le] at hx
  change -margin n ≤ (coord (n + 1) x).val - 1 ∧ _ at hx
  exact projIcc_of_right_le zero_le_one ((one_le_div (denominator n)).mpr (by linarith))

theorem approx_onto (n) : Surjective (approx n) := by
  obtain ⟨x, hx⟩ := height_surjective 0
  obtain ⟨y, hy⟩ := height_surjective 1
  have h := (isPreconnected_range (continuous_approx n)).ordConnected.out
    (show (0 : I) ∈ range (approx n) from ⟨x, end_zero n hx⟩)
    (show (1 : I) ∈ range (approx n) from ⟨y, end_one n hy⟩)
  exact fun t ↦ h ⟨unitInterval.nonneg _, unitInterval.le_one _⟩

theorem read_coord {n : ℕ} {x y : M} (h : approx n x = approx n y)
    (ha : angle (approx n x) ≠ 1) : coord (n + 1) x = coord (n + 1) y := by
  have hc {t : ℝ} (ht : angle (clamp t) ≠ 1) : (clamp t).val = t := by
    have h₁ : 0 ≤ t := le_of_not_ge fun h' ↦
      ht ((seam_iff _).mpr (Or.inl (projIcc_of_le_left zero_le_one h')))
    have h₂ : t ≤ 1 := le_of_not_ge fun h' ↦
      ht ((seam_iff _).mpr (Or.inr (projIcc_of_right_le zero_le_one h')))
    exact congrArg Subtype.val (projIcc_of_mem zero_le_one (mem_Icc.mpr ⟨h₁, h₂⟩))
  have hb : angle (approx n y) ≠ 1 := h ▸ ha
  have he := congrArg Subtype.val h
  unfold approx at he ha hb
  rw [hc ha, hc hb, div_left_inj₀ (denominator n).ne', sub_left_inj] at he
  exact Subtype.ext he

end TopologyByExample.HalfSolenoid
