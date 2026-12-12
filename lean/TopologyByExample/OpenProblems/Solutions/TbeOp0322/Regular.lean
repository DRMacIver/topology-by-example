/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Average
public import Mathlib.MeasureTheory.Function.L2Space

/-!
# Left regular representation

Translations on complex Haar L² are unitary and strongly continuous. Here we give the
monoid homomorphism and elementary formulas for its matrix coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped ComplexInnerProductSpace

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]

/-- The left regular representation on complex Haar L². -/
noncomputable def translation : G →* (Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ) where
  toFun a := (Lp.compMeasurePreservingₗᵢ ℂ (a⁻¹ * ·)
    (measurePreserving_mul_left μ a⁻¹)).toContinuousLinearMap
  map_one' := by
    ext v : 1
    change Lp.compMeasurePreserving ((1 : G)⁻¹ * ·)
      (measurePreserving_mul_left μ 1⁻¹) v = v
    simpa only [inv_one, one_mul, id_eq] using! Lp.compMeasurePreserving_id_apply v
  map_mul' a b := by
    ext v : 1
    have h := Lp.compMeasurePreserving_comp_apply v (measurePreserving_mul_left μ b⁻¹)
      (measurePreserving_mul_left μ a⁻¹)
    simp only [comp_def, ← mul_assoc, ← mul_inv_rev] at h
    exact h

/-- Each left translation is unitary. -/
theorem translation_star (a : G) : star (translation μ a) = translation μ a⁻¹ := by
  rw [ContinuousLinearMap.star_eq_adjoint]
  ext v : 1
  apply ext_inner_right ℂ
  intro u
  rw [ContinuousLinearMap.adjoint_inner_left]
  have h (p q : Lp ℂ 2 μ) :
      ⟪translation μ a p, translation μ a q⟫ = ⟪p, q⟫ :=
    (Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_mul_left μ a⁻¹)).inner_map_map p q
  rw [← h (translation μ a⁻¹ v) u, ← mul_apply_eq_comp, ← map_mul, mul_inv_cancel, map_one]
  rfl

/-- Translation preserves the norm. -/
theorem translation_norm (x : G) (v : Lp ℂ 2 μ) : ‖translation μ x v‖ = ‖v‖ :=
  (Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_mul_left μ x⁻¹)).norm_map v

/-- The left regular representation is strongly continuous. -/
theorem continuous_translation [LocallyCompactSpace G] [μ.InnerRegularCompactLTTop]
    (v : Lp ℂ 2 μ) : Continuous fun x => translation μ x v :=
  continuous_translate μ ENNReal.ofNat_ne_top v

/-- Shifting a test vector is equivalent to inversely shifting the other vector. -/
theorem translation_inner (x : G) (v w : Lp ℂ 2 μ) :
    ⟪translation μ x v, w⟫ = ⟪v, translation μ x⁻¹ w⟫ := by
  rw [← translation_star, ContinuousLinearMap.star_eq_adjoint,
    ContinuousLinearMap.adjoint_inner_right]

/-- A formula for the translated function. -/
theorem translation_ae (x : G) {v : Lp ℂ 2 μ} {f : G → ℂ} (hv : ⇑v =ᵐ[μ] f) :
    ⇑(translation μ x v) =ᵐ[μ] f ∘ (x⁻¹ * ·) := by
  have hm := measurePreserving_mul_left μ x⁻¹
  exact (Lp.coeFn_compMeasurePreserving v hm).trans (hm.quasiMeasurePreserving.ae_eq_comp hv)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
