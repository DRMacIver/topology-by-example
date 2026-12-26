/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Radial
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Trivializing a family of star-shaped open sets

On a ray of gauge g, divide by 1 + g to enter the fibre. On the image
one divides by 1 − g to return. This works without any boundedness condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.IsRadialFamily

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E] [AddCommGroup E]
  [Module ℝ E] [ContinuousSMul ℝ E] {S : Set (X × E)} (h : IsRadialFamily S)

private theorem contract_eq {a : ℝ} (ha : 0 ≤ a) :
    (1 - (1 + a)⁻¹ * a)⁻¹ * (1 + a)⁻¹ = 1 := by
  have h0 : 0 < 1 + a := by positivity
  have he : 1 - (1 + a)⁻¹ * a = (1 + a)⁻¹ := by field_simp; ring
  rw [he, inv_mul_cancel₀ (inv_pos.mpr h0).ne']

private theorem expand_eq {a : ℝ} (ha : a < 1) :
    (1 + (1 - a)⁻¹ * a)⁻¹ * (1 - a)⁻¹ = 1 := by
  have h0 := sub_pos.mpr ha
  have he : 1 + (1 - a)⁻¹ * a = (1 - a)⁻¹ := by field_simp; ring
  rw [he, inv_mul_cancel₀ (inv_pos.mpr h0).ne']

include h in
theorem contract_mem (x : X) (v : E) :
    (x, (1 + fiberGauge S x v)⁻¹ • v) ∈ S := by
  have hp := add_pos_of_pos_of_nonneg zero_lt_one (fiberGauge_nonneg S x v)
  rw [← h.gauge_lt_one, fiberGauge_smul _ _ _ (inv_pos.mpr hp).le,
    inv_mul_lt_iff₀ hp, mul_one]
  exact lt_add_of_pos_left _ zero_lt_one

/-- A homeomorphism onto the prescribed open family preserving the parameter. -/
def trivialization : X × E ≃ₜ S where
  toFun p := ⟨(p.1, (1 + fiberGauge S p.1 p.2)⁻¹ • p.2), h.contract_mem _ _⟩
  invFun p := (p.val.1, (1 - fiberGauge S p.val.1 p.val.2)⁻¹ • p.val.2)
  left_inv := by
    rintro ⟨x, v⟩
    refine Prod.ext rfl ?_
    have hn := fiberGauge_nonneg S x v
    dsimp
    rw [fiberGauge_smul _ _ _ (by positivity), smul_smul, contract_eq hn, one_smul]
  right_inv := by
    rintro ⟨⟨x, v⟩, hv⟩
    apply Subtype.ext
    refine Prod.ext rfl ?_
    have h1 := h.gauge_lt_one.mpr hv
    dsimp
    rw [fiberGauge_smul _ _ _ (inv_pos.mpr (sub_pos.mpr h1)).le,
      smul_smul, expand_eq h1, one_smul]
  continuous_toFun := by
    refine (continuous_fst.prodMk
      (((continuous_const.add h.continuous_fiberGauge).inv₀ ?_).smul continuous_snd)).subtype_mk _
    exact fun p ↦ (add_pos_of_pos_of_nonneg zero_lt_one (fiberGauge_nonneg S p.1 p.2)).ne'
  continuous_invFun := by
    refine continuous_subtypeVal.fst.prodMk
      (((continuous_const.sub (h.continuous_fiberGauge.comp continuous_subtypeVal)).inv₀
        ?_).smul continuous_subtypeVal.snd)
    exact fun p ↦ (sub_pos.mpr (h.gauge_lt_one.mpr p.property)).ne'

@[simp]
theorem trivialization_fst (p : X × E) : (h.trivialization p).val.1 = p.1 := rfl

@[simp]
theorem trivialization_symm_fst (p : S) : (h.trivialization.symm p).1 = p.val.1 := rfl

end TopologyByExample.Banach.IsRadialFamily
