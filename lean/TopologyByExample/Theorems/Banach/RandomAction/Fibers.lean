/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomAction.Multiplier
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Recognizing pointwise unitary actions

For each input vector the formula may hold outside a different
null set. The condition is preserved by composition and inversion.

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

/-- The operator on square integrable functions acts by A on the fibers. -/
def Acts (T : Lp E 2 μ ≃ₗᵢ[ℂ] Lp E 2 μ) (A : Ω → E ≃ₗᵢ[ℂ] E) : Prop :=
  ∀ f : Lp E 2 μ, ∀ᵐ t ∂μ, T f t = A t (f t)

theorem acts_one : Acts (μ := μ) (E := E) 1 (fun _ ↦ 1) :=
  fun _ ↦ ae_of_all _ fun _ ↦ rfl

theorem Acts.mul (h : Acts T A) (k : Acts V B) : Acts (T * V) (fun t ↦ A t * B t) := by
  intro f
  filter_upwards [h (V f), k f] with t ht ht'
  change T (V f) t = A t (B t (f t))
  rw [ht, ht']

theorem Acts.inv (h : Acts T A) : Acts T⁻¹ (fun t ↦ (A t)⁻¹) := by
  intro f
  filter_upwards [h (T.symm f)] with t ht
  rw [T.apply_symm_apply] at ht
  change T.symm f t = (A t).symm (f t)
  exact (A t).eq_symm_apply.mpr ht.symm

theorem sq_norm (f : Lp E 2 μ) : ‖f‖ ^ 2 = ∫ t, ‖f t‖ ^ 2 ∂μ := by
  rw [norm_sq_eq_re_inner (𝕜 := ℂ), L2.inner_def,
    ← integral_re (L2.integrable_inner (𝕜 := ℂ) f f)]
  simp only [norm_sq_eq_re_inner (𝕜 := ℂ)]

theorem Acts.diff (h : Acts T A) (k : Acts V B) (f : Lp E 2 μ) :
    ∀ᵐ t ∂μ, (T f - V f) t = A t (f t) - B t (f t) := by
  filter_upwards [Lp.coeFn_sub (T f) (V f), h f, k f] with t ht ha hb
  rw [ht, Pi.sub_apply, ha, hb]

theorem Acts.integrable (h : Acts T A) (k : Acts V B) (f : Lp E 2 μ) :
    Integrable (fun t ↦ ‖A t (f t) - B t (f t)‖ ^ 2) μ := by
  apply ((Lp.memLp (T f - V f)).norm.integrable_sq).congr
  filter_upwards [h.diff k f] with t ht
  rw [ht]

theorem Acts.sq_diff (h : Acts T A) (k : Acts V B) (f : Lp E 2 μ) :
    ‖T f - V f‖ ^ 2 = ∫ t, ‖A t (f t) - B t (f t)‖ ^ 2 ∂μ := by
  rw [sq_norm]
  apply integral_congr_ae
  filter_upwards [h.diff k f] with t ht
  rw [ht]

end TopologyByExample.Banach.RandomAction
