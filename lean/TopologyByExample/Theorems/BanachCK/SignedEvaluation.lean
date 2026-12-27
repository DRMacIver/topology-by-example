/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.FaceFunctional
public import TopologyByExample.Theorems.BanachCK.FaceImage

/-!
# Signed evaluations for isometric embeddings

For every point x of the source domain, evaluation there agrees up
to sign with evaluation at some point y of the target domain after
the embedding. On any subset where such a formula holds, the source
point and the sign depend continuously on the target point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A real number of norm one is its own multiplicative inverse. -/
theorem sign_mul_self {a : ℝ} (h : ‖a‖ = 1) : a * a = 1 := by
  rw [Real.norm_eq_abs, abs_eq (by norm_num : (0 : ℝ) ≤ 1)] at h
  rcases h with rfl | rfl <;> simp

/-- If a linear isometry is defined on a space with nonempty evaluation
face at x, some point of the target domain realizes signed evaluation at x. -/
theorem exists_signed_eval_of_nonempty (T : C₀(X, ℝ) →ₗᵢ[ℝ] C₀(Y, ℝ))
    {x : X} (hx : (evalFace x).Nonempty) :
    ∃ (y : Y) (a : ℝ), ‖a‖ = 1 ∧ ∀ f, T f y = a * f x := by
  obtain ⟨y, hy⟩ := exists_norm_evalFace T hx
  let L : C₀(X, ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun f ↦ T f y
      map_add' := fun f g ↦ by rw [map_add]; rfl
      map_smul' := fun r f ↦ by rw [map_smul]; rfl }
  exact ⟨y, exists_sign_of_norm_evalFace hx L hy⟩

variable [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Every signed evaluation on the source is an evaluation up to sign
after the embedding. -/
theorem exists_signed_eval (T : C₀(X, ℝ) →ₗᵢ[ℝ] C₀(Y, ℝ)) (x : X) :
    ∃ (y : Y) (a : ℝ), ‖a‖ = 1 ∧ ∀ f, T f y = a * f x :=
  exists_signed_eval_of_nonempty T (nonempty_evalFace x)

/-- A signed evaluation determines both the point and the sign. -/
theorem signed_eval_injective {x z : X} {a b : ℝ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (he : ∀ f : C₀(X, ℝ), a * f x = b * f z) : x = z ∧ a = b := by
  have hx : x = z := eq_of_forall_norm_apply_eq fun f ↦ by
    simpa only [norm_mul, ha, hb, one_mul] using congrArg norm (he f)
  subst z
  obtain ⟨f, hf⟩ := nonempty_evalFace x
  exact ⟨rfl, by simpa only [hf.2, mul_one] using he f⟩

/-- Continuity of every signed evaluation forces both the point and the
sign functions to be continuous. -/
theorem continuous_of_signed_eval {p : Y → X} {a : Y → ℝ} (ha : ∀ y, ‖a y‖ = 1)
    (h : ∀ f : C₀(X, ℝ), Continuous fun y ↦ a y * f (p y)) : Continuous p ∧ Continuous a := by
  have hp : Continuous p := continuous_of_forall_norm_apply fun f ↦ by
    simpa only [norm_mul, ha, one_mul] using (h f).norm
  refine ⟨hp, continuous_iff_continuousAt.mpr fun y ↦ ?_⟩
  obtain ⟨f, hf⟩ := nonempty_evalFace (p y)
  have hn : f (p y) ≠ 0 := hf.2.trans_ne one_ne_zero
  have hc := (map_continuous f).comp hp
  refine ((h f).continuousAt.div hc.continuousAt hn).congr_of_eventuallyEq ?_
  filter_upwards [hc.continuousAt.eventually_ne hn] with z hz
  exact (mul_div_cancel_right₀ _ hz).symm

end TopologyByExample.BanachCK.C0
