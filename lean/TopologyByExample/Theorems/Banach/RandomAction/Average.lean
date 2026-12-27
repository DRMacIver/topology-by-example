/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomAction.Fibers
public import Mathlib.MeasureTheory.Integral.Average

/-!
# Testing the multiplication operator on constant functions

Its squared displacement is the mean squared displacement in the
fibers. Small values on finitely many constant vectors force small
displacement on every one of these vectors in a common fiber.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter MeasureTheory TopologicalSpace
open scoped InnerProductSpace

namespace TopologyByExample.Banach.RandomAction

universe u v w z

open scoped Oscillation.Strong

variable {Ω : Type u} [MeasurableSpace Ω] {μ : Measure Ω}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {A : Ω → E ≃ₗᵢ[ℂ] E}
  {B : Ω → E ≃ₗᵢ[ℂ] E} {T V : Lp E 2 μ ≃ₗᵢ[ℂ] Lp E 2 μ}

variable [IsProbabilityMeasure μ]

omit [InnerProductSpace ℂ E] in
theorem const_apply (v : E) (t : Ω) : Lp.const 2 μ v t = v :=
  AEEqFun.coeFn_const_eq (μ := μ) Ω v t

theorem Acts.const_integrable (h : Acts T A) (v : E) :
    Integrable (fun t ↦ ‖A t v - v‖ ^ 2) μ := by
  simpa only [const_apply, LinearIsometryEquiv.coe_one, id_eq] using
    h.integrable acts_one (Lp.const 2 μ v)

theorem Acts.const_sq (h : Acts T A) (v : E) :
    ‖T (Lp.const 2 μ v) - Lp.const 2 μ v‖ ^ 2 = ∫ t, ‖A t v - v‖ ^ 2 ∂μ := by
  simpa only [const_apply, LinearIsometryEquiv.coe_one, id_eq] using
    h.sq_diff acts_one (Lp.const 2 μ v)

/-- Sum the squared displacements of the constant vectors. -/
def energy (F : Finset E) (T : Lp E 2 μ ≃ₗᵢ[ℂ] Lp E 2 μ) : ℝ :=
  ∑ v ∈ F, ‖T (Lp.const 2 μ v) - Lp.const 2 μ v‖ ^ 2

theorem continuous_energy (F : Finset E) : Continuous (energy (μ := μ) F) :=
  continuous_finsetSum _ fun v _ ↦
    ((Oscillation.Strong.continuous_eval (Lp.const 2 μ v)).sub continuous_const).norm.pow 2

theorem energy_one (F : Finset E) : energy (μ := μ) F 1 = 0 := by simp [energy]

theorem Acts.exists_small (h : Acts T A) {F : Finset E} {ε : ℝ}
    (he : 0 < ε) (hs : energy F T < ε ^ 2) :
    ∃ t, ∀ v ∈ F, ‖A t v - v‖ < ε := by
  let f (v : E) (t : Ω) := ‖A t v - v‖ ^ 2
  have hi (v : E) (_ : v ∈ F) : Integrable (f v) μ := h.const_integrable v
  obtain ⟨t, ht⟩ := exists_le_integral (integrable_finsetSum F hi)
  rw [integral_finsetSum F hi] at ht
  unfold energy at hs
  simp_rw [h.const_sq] at hs
  refine ⟨t, fun v hv ↦ lt_of_pow_lt_pow_left₀ 2 he.le ?_⟩
  exact (Finset.single_le_sum (f := fun w ↦ f w t) (fun _ _ ↦ sq_nonneg _) hv).trans_lt
    (ht.trans_lt hs)

end TopologyByExample.Banach.RandomAction
