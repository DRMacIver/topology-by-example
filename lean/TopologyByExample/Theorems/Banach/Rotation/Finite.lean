/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Energy
public import TopologyByExample.Theorems.Banach.Oscillation.Compact
public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.MeasureTheory.Function.LocallyIntegrable
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Measure.Haar.Basic

/-!
# Finite-dimensional transitive norms

Average the square of one nonzero linear form over the compact isometry
group. The average is proportional to the square of the norm by transitivity,
and satisfies the parallelogram identity by construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

open MeasureTheory
open scoped Oscillation.Strong

/-- Transitive norms in finite dimension are inner product norms. -/
theorem SphereTransitive.innerProductSpaceable_finite [FiniteDimensional ℝ E]
    (ht : SphereTransitive E) : InnerProductSpaceable E := by
  rcases subsingleton_or_nontrivial E with hE | hE
  · exact ⟨fun x y ↦ by rw [Subsingleton.elim x 0, Subsingleton.elim y 0]; simp⟩
  obtain ⟨v, hv⟩ := exists_norm_eq E (show (0 : ℝ) ≤ 1 from zero_le_one)
  obtain ⟨φ, -, he⟩ := exists_dual_vector'' ℝ v
  change φ v = ‖v‖ at he
  let K := E ≃ₗᵢ[ℝ] E
  borelize K
  let μ : Measure K := Measure.haar
  let F (x : E) (g : K) := (φ (g⁻¹ x)) ^ 2
  have hc (x : E) : Continuous (F x) :=
    (φ.continuous.comp ((Oscillation.Strong.continuous_eval x).comp continuous_inv)).pow 2
  have hi (x : E) : Integrable (F x) μ :=
    (hc x).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  let c := ∫ g, F v g ∂μ
  have hp : 0 < c := by
    apply integral_pos_of_integrable_nonneg_ne_zero (x := (1 : K)) (hc v) (hi v)
      (fun _ ↦ sq_nonneg _)
    change φ v ^ 2 ≠ 0
    rw [he, hv]
    norm_num
  have hq (x : E) : (∫ g, F x g ∂μ) = ‖x‖ ^ 2 * c := by
    obtain ⟨h, hh⟩ := ht.move (show ‖‖x‖ • v‖ = ‖x‖ by
      rw [norm_smul, Real.norm_of_nonneg (norm_nonneg _), hv, mul_one])
    have hs : h⁻¹ x = ‖x‖ • v := h.symm_apply_eq.mpr hh.symm
    rw [← integral_mul_left_eq_self (μ := μ) (F x) h]
    unfold c
    rw [← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with g
    change φ ((h * g)⁻¹ x) ^ 2 = ‖x‖ ^ 2 * φ (g⁻¹ v) ^ 2
    rw [mul_inv_rev]
    change φ (g⁻¹ (h⁻¹ x)) ^ 2 = _
    rw [hs, map_smul, map_smul, smul_eq_mul, mul_pow]
  refine ⟨fun x y ↦ ?_⟩
  have heq : (∫ g, F (x + y) g ∂μ) + (∫ g, F (x - y) g ∂μ) =
      2 * ((∫ g, F x g ∂μ) + ∫ g, F y g ∂μ) := by
    rw [← integral_add (hi _) (hi _), ← integral_add (hi _) (hi _), ← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with g
    simp only [F, map_add, map_sub]
    ring
  rw [hq, hq, hq, hq] at heq
  apply mul_right_cancel₀ hp.ne'
  simpa only [pow_two, add_mul, mul_assoc] using heq

end TopologyByExample.Banach.Rotation
