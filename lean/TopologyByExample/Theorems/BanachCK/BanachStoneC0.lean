/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SignedComposition

/-!
# The real Banach–Stone theorem for C₀

Every surjective linear isometry of scalar C₀ spaces on locally
compact Hausdorff domains is composition with a homeomorphism followed
by multiplication by a continuous sign. Both the homeomorphism and the
sign are unique.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
  [TopologicalSpace Y] [T2Space Y] [WeaklyLocallyCompactSpace Y]

private theorem exists_signed_composition_data (T : C₀(X, ℝ) ≃ₗᵢ[ℝ] C₀(Y, ℝ)) :
    ∃ (p : Y → X) (a : C(Y, ℝ)), Continuous p ∧ (∀ y, ‖a y‖ = 1) ∧
      ∀ f y, T f y = a y * f (p y) := by
  choose p a ha he using exists_signed_eval T.symm.toLinearIsometry
  have h (f : C₀(X, ℝ)) (y : Y) : T f y = a y * f (p y) := by
    have hy : f (p y) = a y * T f y := (DFunLike.congr_fun
      (T.symm_apply_apply f).symm (p y)).trans (he y (T f))
    rw [hy, ← mul_assoc, sign_mul_self (ha y), one_mul]
  have hc := continuous_of_signed_eval (p := p) ha fun f ↦ by
    simp_rw [← h f]
    exact map_continuous (T f)
  exact ⟨p, ⟨a, hc.2⟩, hc.1, ha, h⟩

/-- **Banach–Stone** in signed composition form. -/
theorem banachStone (T : C₀(X, ℝ) ≃ₗᵢ[ℝ] C₀(Y, ℝ)) :
    ∃ (h : Y ≃ₜ X) (a : C(Y, ℝ)), (∀ y, ‖a y‖ = 1) ∧ ∀ f y, T f y = a y * f (h y) := by
  obtain ⟨p, a, hp, ha, he⟩ := exists_signed_composition_data T
  obtain ⟨q, b, hq, hb, hd⟩ := exists_signed_composition_data T.symm
  have h₁ : LeftInverse q p := by
    intro y
    refine eq_of_forall_norm_apply_eq fun g ↦ ?_
    have h := congrArg norm (DFunLike.congr_fun (T.apply_symm_apply g) y)
    rwa [he, hd, norm_mul, norm_mul, ha, hb, one_mul, one_mul] at h
  have h₂ : RightInverse q p := by
    intro x
    refine eq_of_forall_norm_apply_eq fun f ↦ ?_
    have h := congrArg norm (DFunLike.congr_fun (T.symm_apply_apply f) x)
    rwa [hd, he, norm_mul, norm_mul, ha, hb, one_mul, one_mul] at h
  exact ⟨⟨⟨p, q, h₁, h₂⟩, hp, hq⟩, a, ha, he⟩

/-- Every surjective linear isometry is one of the bundled signed compositions. -/
theorem exists_signedComposition (T : C₀(X, ℝ) ≃ₗᵢ[ℝ] C₀(Y, ℝ)) :
    ∃ (h : Y ≃ₜ X) (a : C(Y, ℝ)) (ha : ∀ y, ‖a y‖ = 1), T = signedComposition h a ha := by
  obtain ⟨h, a, ha, he⟩ := banachStone T
  exact ⟨h, a, ha, LinearIsometryEquiv.ext fun f ↦ ZeroAtInftyContinuousMap.ext (he f)⟩

omit [WeaklyLocallyCompactSpace Y] [T2Space Y] in
/-- A signed composition has a unique underlying homeomorphism and sign. -/
theorem signedComposition_injective {h k : Y ≃ₜ X} {a b : C(Y, ℝ)}
    {ha : ∀ y, ‖a y‖ = 1} {hb : ∀ y, ‖b y‖ = 1}
    (e : signedComposition (E := ℝ) h a ha = signedComposition k b hb) :
    h = k ∧ a = b := by
  have he (y : Y) : h y = k y ∧ a y = b y :=
    signed_eval_injective (ha y) (hb y) fun f ↦
      DFunLike.congr_fun (DFunLike.congr_fun e f) y
  exact ⟨Homeomorph.ext fun y ↦ (he y).1, ContinuousMap.ext fun y ↦ (he y).2⟩

/-- **Banach–Stone** as a classification of real C₀ spaces by linear isometry. -/
theorem nonempty_linearIsometryEquiv_iff_homeomorph :
    Nonempty (C₀(X, ℝ) ≃ₗᵢ[ℝ] C₀(Y, ℝ)) ↔ Nonempty (X ≃ₜ Y) := by
  constructor
  · rintro ⟨T⟩
    obtain ⟨h, -⟩ := banachStone T
    exact ⟨h.symm⟩
  rintro ⟨h⟩
  exact ⟨precompHomeomorph h.symm⟩

end TopologyByExample.BanachCK.C0
