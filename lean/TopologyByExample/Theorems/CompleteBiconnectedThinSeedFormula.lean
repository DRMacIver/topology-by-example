/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaActual

/-!
# Construction of the completed-row strip data

The explicit radial series, its actual dense Cantor centers, and the rational
row levels satisfy every geometric field required by the thin seed argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

open Conj5CantorCenters

/-- Every chosen coordinate is a left accumulation point in Cantor space. -/
theorem actual_left_accumulation (j : ℕ × ℕ) :
    centerFamily j ∈ closure (Iio (centerFamily j)) := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨c, hc₁, hc₂⟩ := MillerPlane.exists_cantor_between_left (centerFamily_regular j)
    (show (centerFamily j : ℝ) - ε < centerFamily j by linarith)
  refine ⟨c, hc₂, ?_⟩
  change |(centerFamily j : ℝ) - c| < ε
  rw [abs_of_pos (sub_pos.mpr hc₂)]
  linarith

/-- Every chosen coordinate is a right accumulation point in Cantor space. -/
theorem actual_right_accumulation (j : ℕ × ℕ) :
    centerFamily j ∈ closure (Ioi (centerFamily j)) := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨c, hc₁, hc₂⟩ := MillerPlane.exists_cantor_between_right (centerFamily_regular j)
    (show (centerFamily j : ℝ) < centerFamily j + ε by linarith)
  refine ⟨c, hc₁, ?_⟩
  change |(centerFamily j : ℝ) - c| < ε
  rw [abs_of_neg (sub_neg.mpr hc₁)]
  linarith

/-- The interval inclusion preserves left-hand approach filters. -/
theorem tendsto_toInterval_left (c : Horizontal) :
    Tendsto toInterval (𝓝[Iio c] c) (𝓝[Iio (toInterval c)] (toInterval c)) := by
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨continuous_toInterval.continuousAt.mono_left nhdsWithin_le_nhds, ?_⟩
  exact self_mem_nhdsWithin

/-- The interval inclusion preserves right-hand approach filters. -/
theorem tendsto_toInterval_right (c : Horizontal) :
    Tendsto toInterval (𝓝[Ioi c] c) (𝓝[Ioi (toInterval c)] (toInterval c)) := by
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨continuous_toInterval.continuousAt.mono_left nhdsWithin_le_nhds, ?_⟩
  exact self_mem_nhdsWithin

/-- The own radial term approaches minus one from the left of its Cantor center. -/
theorem actual_radial_left (j : ℕ × ℕ) :
    Tendsto (fun c ↦ centeredKernel (actualCenter (Nat.pair j.1 j.2)) (rowInput j.1 c))
      (𝓝[Iio (centerFamily j)] (centerFamily j)) (𝓝 (-1)) := by
  have h := tendsto_radial_tilt_left actualBase actualWeight_nonneg summable_actualWeight
    (Nat.pair j.1 j.2) (actualWeight_pos _)
  have hi := tendsto_toInterval_left (centerFamily j)
  have he : actualBase (Nat.pair j.1 j.2) = toInterval (centerFamily j) := by
    simp [actualBase]
  rw [he] at h
  simpa [Function.comp_def, centeredKernel, rowInput, actualCenter, actualBase,
    cantorTilt, actualTilt, toInterval] using h.comp hi

/-- The own radial term approaches one from the right of its Cantor center. -/
theorem actual_radial_right (j : ℕ × ℕ) :
    Tendsto (fun c ↦ centeredKernel (actualCenter (Nat.pair j.1 j.2)) (rowInput j.1 c))
      (𝓝[Ioi (centerFamily j)] (centerFamily j)) (𝓝 1) := by
  have h := tendsto_radial_tilt_right actualBase actualWeight_nonneg summable_actualWeight
    (Nat.pair j.1 j.2) (actualWeight_pos _)
  have hi := tendsto_toInterval_right (centerFamily j)
  have he : actualBase (Nat.pair j.1 j.2) = toInterval (centerFamily j) := by
    simp [actualBase]
  rw [he] at h
  simpa [Function.comp_def, centeredKernel, rowInput, actualCenter, actualBase,
    cantorTilt, actualTilt, toInterval] using h.comp hi

/-- Both actual row endpoints approach the lower jump endpoint from the left. -/
theorem actual_left_limit (j : ℕ × ℕ) :
    Tendsto (fun c ↦ (actualLower j.1 c, actualUpper j.1 c))
      (𝓝[Iio (centerFamily j)] (centerFamily j))
      (𝓝 (actualLower j.1 (centerFamily j), actualLower j.1 (centerFamily j))) := by
  have hv : Tendsto (rowInput j.1) (𝓝[Iio (centerFamily j)] (centerFamily j))
      (𝓝 (actualCenter (Nat.pair j.1 j.2))) := by
    rw [← rowInput_center]
    exact (continuous_rowInput j.1).continuousAt.mono_left nhdsWithin_le_nhds
  have hne : ∀ᶠ c in 𝓝[Iio (centerFamily j)] (centerFamily j),
      rowInput j.1 c ≠ actualCenter (Nat.pair j.1 j.2) := by
    filter_upwards [self_mem_nhdsWithin] with c hc
    intro he
    have hec := ((rowInput_eq_center_iff _ _ _).mp he).2
    simp only [Nat.unpair_pair] at hec
    exact hc.ne (congrArg Subtype.val hec)
  have hL := tendsto_lowerHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_left j)
  have hU := tendsto_upperHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_left j)
  rw [actualLower_center]
  simpa only [actualLower, actualUpper, actualMidpoint, mul_neg_one,
    ← sub_eq_add_neg] using hL.prodMk_nhds hU

/-- Both actual row endpoints approach the upper jump endpoint from the right. -/
theorem actual_right_limit (j : ℕ × ℕ) :
    Tendsto (fun c ↦ (actualLower j.1 c, actualUpper j.1 c))
      (𝓝[Ioi (centerFamily j)] (centerFamily j))
      (𝓝 (actualUpper j.1 (centerFamily j), actualUpper j.1 (centerFamily j))) := by
  have hv : Tendsto (rowInput j.1) (𝓝[Ioi (centerFamily j)] (centerFamily j))
      (𝓝 (actualCenter (Nat.pair j.1 j.2))) := by
    rw [← rowInput_center]
    exact (continuous_rowInput j.1).continuousAt.mono_left nhdsWithin_le_nhds
  have hne : ∀ᶠ c in 𝓝[Ioi (centerFamily j)] (centerFamily j),
      rowInput j.1 c ≠ actualCenter (Nat.pair j.1 j.2) := by
    filter_upwards [self_mem_nhdsWithin] with c hc
    intro he
    have hec := ((rowInput_eq_center_iff _ _ _).mp he).2
    simp only [Nat.unpair_pair] at hec
    exact hc.ne' (congrArg Subtype.val hec)
  have hL := tendsto_lowerHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_right j)
  have hU := tendsto_upperHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_right j)
  rw [actualUpper_center]
  simpa only [actualLower, actualUpper, actualMidpoint, mul_one]
    using hL.prodMk_nhds hU

/-- The concrete strip data constructed from the explicit summable radial formula. -/
def actualStripData : StripData where
  lower := actualLower
  upper := actualUpper
  lower_semicontinuous := lowerSemicontinuous_actualLower
  upper_semicontinuous := upperSemicontinuous_actualUpper
  lower_le_upper := actualLower_le_upper
  compact_band := compact_actual_band
  disjoint_band := disjoint_actual_band
  coordinate := centerFamily
  coordinate_injective := centerFamily_injective
  dense_coordinate := centerFamily_dense_row
  left_accumulation := actual_left_accumulation
  right_accumulation := actual_right_accumulation
  midpoint := actualMidpoint
  lower_lt_midpoint := by
    intro j
    rw [actualLower_center]
    exact sub_lt_self _ (actualWeight_pos _)
  midpoint_lt_upper := by
    intro j
    rw [actualUpper_center]
    exact lt_add_of_pos_right _ (actualWeight_pos _)
  singleton_fiber := actual_singleton_fiber
  left_limit := actual_left_limit
  right_limit := actual_right_limit
  vertical_bound := actual_vertical_bound
  vertical_dense := actual_vertical_dense

/-- The geometric completed-row assumptions are realized by an explicit construction. -/
theorem nonempty_stripData : Nonempty StripData := ⟨actualStripData⟩

end TopologyByExample.Conj5ThinSeed
