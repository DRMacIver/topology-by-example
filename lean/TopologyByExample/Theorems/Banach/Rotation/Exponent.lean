/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Repeated
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

/-!
# The asymptotic sum is a power sum

Approximate two arbitrary lengths on a common scale by sums of equally
sized units. Continuity and homogeneity transfer the formula on integers
to the full positive quadrant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (G : Geometry E) {p : ℝ}

private theorem scaled (hp : 0 < p) (hl : ∀ n : ℕ, G.length n ^ p = n)
    {t : ℝ} (ht : 0 < t) (m : ℕ) :
    (t⁻¹ ^ p⁻¹ * G.length m) ^ p = (m : ℝ) / t := by
  rw [Real.mul_rpow (by positivity) (G.length_nonneg m),
    Real.rpow_inv_rpow (by positivity) hp.ne', hl, div_eq_inv_mul]

private theorem approximate (hp : 0 < p) (hl : ∀ n : ℕ, G.length n ^ p = n)
    {a : ℝ} (ha : 0 ≤ a) :
    Tendsto (fun t : ℝ ↦ t⁻¹ ^ p⁻¹ * G.length ⌊a ^ p * t⌋₊) atTop (𝓝 a) := by
  have ht := (tendsto_nat_floor_mul_div_atTop (Real.rpow_nonneg ha p)).rpow_const
    (p := p⁻¹) (.inr (inv_nonneg.mpr hp.le))
  rw [Real.rpow_rpow_inv ha hp.ne'] at ht
  apply ht.congr'
  filter_upwards [eventually_gt_atTop 0] with t ht
  rw [← G.scaled hp hl ht, Real.rpow_rpow_inv _ hp.ne']
  exact mul_nonneg (by positivity) (G.length_nonneg _)

/-- Classification of the limiting operation by a finite positive exponent. -/
theorem exists_exponent :
    ∃ p : ℝ, 0 < p ∧ ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → G.combine a b ^ p = a ^ p + b ^ p := by
  obtain ⟨p, hp, hl⟩ := G.exists_length_exponent
  refine ⟨p, hp, fun a b ha hb ↦ ?_⟩
  have h₁ := (G.tendsto (G.approximate hp hl ha) (G.approximate hp hl hb)).rpow_const
    (p := p) (.inr hp.le)
  have h₂ := (tendsto_nat_floor_mul_div_atTop (Real.rpow_nonneg ha p)).add
    (tendsto_nat_floor_mul_div_atTop (Real.rpow_nonneg hb p))
  apply tendsto_nhds_unique_of_eventuallyEq h₁ h₂
  filter_upwards [eventually_gt_atTop 0] with t ht
  rw [G.homogeneous (by positivity), ← G.length_add, G.scaled hp hl ht, Nat.cast_add, add_div]

end TopologyByExample.Banach.Rotation.Geometry
