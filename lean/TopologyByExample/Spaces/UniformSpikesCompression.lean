/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Compression on a half interval

These increasing homeomorphisms are supported on the lower half of
the unit interval. They send a quarter to points tending to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open Filter

/-- Reference height for detecting failure of continuity of inversion. -/
def quarter : I := ⟨1 / 4, by norm_num, by norm_num⟩

/-- The minimum caps the movement at the identity on the top half. -/
def squeeze (n : ℕ) (t : I) : I :=
  ⟨min t.val (max (t.val ^ (n+2)) (2 * t.val - 1 / 2)),
    le_min t.property.1 (le_max_of_le_left (pow_nonneg t.property.1 _)),
    (min_le_left _ _).trans t.property.2⟩

theorem squeeze_zero (n : ℕ) : squeeze n 0 = 0 := by
  apply Subtype.ext
  norm_num [squeeze]

theorem squeeze_top (n : ℕ) {t : I} (ht : 1 / 2 ≤ t.val) : squeeze n t = t :=
  Subtype.ext (min_eq_left (le_max_of_le_right (by linarith)))

theorem squeeze_one (n : ℕ) : squeeze n 1 = 1 := squeeze_top n (by norm_num)

theorem squeeze_mono (n : ℕ) : StrictMono (squeeze n) := by
  intro t u h
  have h' : t.val < u.val := h
  exact min_lt_min h' (max_lt_max (pow_lt_pow_left₀ h' t.property.1 (by omega : n+2 ≠ 0))
    (by linarith))

theorem squeeze_surj (n : ℕ) : Surjective (squeeze n) := by
  have hc : Continuous (squeeze n) :=
    Continuous.subtype_mk (by fun_prop) _
  intro t
  have hm : t ∈ Icc (squeeze n 0) (squeeze n 1) := by
    rw [squeeze_zero, squeeze_one]
    exact ⟨bot_le, le_top⟩
  obtain ⟨u, -, hu⟩ := intermediate_value_Icc zero_le_one hc.continuousOn hm
  exact ⟨u, hu⟩

/-- Increase the exponent as the arm index tends to infinity. -/
def compress (n : ℕ) : I ≃ₜ I :=
  ((squeeze_mono n).orderIsoOfSurjective _ (squeeze_surj n)).toHomeomorph

theorem compress_apply (n : ℕ) (t : I) : compress n t = squeeze n t := rfl

theorem squeeze_le (n : ℕ) (t : I) : squeeze n t ≤ t :=
  min_le_left t.val (max (t.val ^ (n+2)) (2 * t.val - 1 / 2))

theorem squeeze_quarter (n : ℕ) : (squeeze n quarter).val = (1 / 4 : ℝ) ^ (n+2) := by
  have hn : 2 * (1 / 4 : ℝ) - 1 / 2 ≤ (1 / 4 : ℝ) ^ (n+2) := by
    have hp : (0 : ℝ) ≤ (1 / 4 : ℝ) ^ (n+2) := by positivity
    linarith
  exact (congrArg (min (1 / 4 : ℝ)) (max_eq_left hn)).trans
    (min_eq_right (pow_le_of_le_one (by norm_num) (by norm_num) (by omega)))

theorem squeeze_lt (n : ℕ) : squeeze n quarter < quarter := by
  change (squeeze n quarter).val < (1 / 4 : ℝ)
  rw [squeeze_quarter]
  rw [pow_succ]
  have h : (1 / 4 : ℝ) ^ (n+1) ≤ 1 / 4 := pow_le_of_le_one (by norm_num)
    (by norm_num) (by omega)
  linarith

theorem squeeze_tendsto : Tendsto (fun n ↦ squeeze n quarter) atTop (𝓝 0) := by
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  simp only [Function.comp_def, squeeze_quarter]
  exact (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/4)
    (by norm_num)).comp (tendsto_add_atTop_nat 2)

end TopologyByExample.UniformSpikes
