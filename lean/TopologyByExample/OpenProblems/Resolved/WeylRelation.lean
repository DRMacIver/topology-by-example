/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieAd
public import TopologyByExample.OpenProblems.Resolved.Levi
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# The Weyl relation from an `sl₂`-triple

Let `(H, E, F)` be a triple of one-parameter subgroups with the relations of `sl₂`. The action by
conjugation on the triple is computed explicitly, and purely algebraic manipulations give the
relation between the Weyl elements for positive parameters.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology NormedSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

section Algebra

variable {G : Type} [Group G] {x y : ℝ → G}

theorem weyl_conj (hx : ∀ t, t ≠ 0 → ∀ u, weyl x y t * x u * (weyl x y t)⁻¹ = y (-(u / t ^ 2)))
    (hy : ∀ t, t ≠ 0 → ∀ u, weyl x y t * y u * (weyl x y t)⁻¹ = x (-(t ^ 2 * u)))
    {s t : ℝ} (hs : s ≠ 0) (ht : t ≠ 0) :
    weyl x y s * weyl x y t * (weyl x y s)⁻¹ = weyl x y (s ^ 2 / t) := by
  have h1 {s t : ℝ} (hs : s ≠ 0) : weyl x y s * weyl x y t * (weyl x y s)⁻¹ =
      y (-(t / s ^ 2)) * x (s ^ 2 * t⁻¹) * y (-(t / s ^ 2)) := by
    have h2 : weyl x y s * weyl x y t * (weyl x y s)⁻¹ =
        (weyl x y s * x t * (weyl x y s)⁻¹) * (weyl x y s * y (-t⁻¹) * (weyl x y s)⁻¹) *
          (weyl x y s * x t * (weyl x y s)⁻¹) := by
      conv_lhs => rw [show weyl x y t = x t * y (-t⁻¹) * x t from rfl]
      group
    rw [h2, hx s hs, hy s hs, mul_neg, neg_neg]
  have h3 {r : ℝ} (hr : r ≠ 0) : weyl x y r = y (-r⁻¹) * x r * y (-r⁻¹) := by
    have h4 := h1 (t := r) hr
    rw [mul_inv_cancel_right] at h4
    rw [h4, show r / r ^ 2 = r⁻¹ by field_simp, show r ^ 2 * r⁻¹ = r by field_simp]
  rw [h1 hs, h3 (div_ne_zero (pow_ne_zero 2 hs) ht), inv_div, div_eq_mul_inv (s ^ 2) t]

/-- The relation between the Weyl elements. -/
theorem weyl_relation
    (hx : ∀ t, t ≠ 0 → ∀ u, weyl x y t * x u * (weyl x y t)⁻¹ = y (-(u / t ^ 2)))
    (hy : ∀ t, t ≠ 0 → ∀ u, weyl x y t * y u * (weyl x y t)⁻¹ = x (-(t ^ 2 * u)))
    (t : ℝ) (ht : 0 < t) :
    weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2) := by
  have hcx (u : ℝ) : Commute (weyl x y 1 * weyl x y 1) (x u) := by
    have h : weyl x y 1 * weyl x y 1 * x u * (weyl x y 1 * weyl x y 1)⁻¹ = x u := by
      calc _ = weyl x y 1 * (weyl x y 1 * x u * (weyl x y 1)⁻¹) * (weyl x y 1)⁻¹ := by group
        _ = x u := by
          rw [hx 1 one_ne_zero, hy 1 one_ne_zero]
          congr 1
          ring
    exact mul_inv_eq_iff_eq_mul.1 h
  have hcy (u : ℝ) : Commute (weyl x y 1 * weyl x y 1) (y u) := by
    have h : weyl x y 1 * weyl x y 1 * y u * (weyl x y 1 * weyl x y 1)⁻¹ = y u := by
      calc _ = weyl x y 1 * (weyl x y 1 * y u * (weyl x y 1)⁻¹) * (weyl x y 1)⁻¹ := by group
        _ = y u := by
          rw [hy 1 one_ne_zero, hx 1 one_ne_zero]
          congr 1
          ring
    exact mul_inv_eq_iff_eq_mul.1 h
  have hcw (s : ℝ) : Commute (weyl x y 1 * weyl x y 1) (weyl x y s) :=
    ((hcx _).mul_right (hcy _)).mul_right (hcx _)
  have hsq : weyl x y t * weyl x y t = weyl x y 1 * weyl x y 1 := by
    set s := √t with hs
    have hs0 : s ≠ 0 := (Real.sqrt_pos.2 ht).ne'
    have h1 := weyl_conj hx hy hs0 one_ne_zero
    rw [div_one, Real.sq_sqrt ht.le] at h1
    rw [← h1]
    calc _ = weyl x y s * (weyl x y 1 * weyl x y 1) * (weyl x y s)⁻¹ := by group
      _ = _ := by rw [← (hcw s).eq, mul_inv_cancel_right]
  have h2 := weyl_conj hx hy ht.ne' one_ne_zero
  rw [div_one] at h2
  rw [← h2]
  have h3 : (weyl x y 1)⁻¹ * weyl x y t = weyl x y 1 * (weyl x y t)⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← hsq, mul_inv_cancel_right]
  rw [mul_assoc, h3, mul_assoc]

end Algebra

section Exponential

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]

/-- The orbit of a vector on which an operator is nilpotent of order three. -/
theorem exp_apply (B : V →L[ℝ] V) {v v₁ v₂ : V} (h0 : B v = v₁) (h1 : B v₁ = (2 : ℝ) • v₂)
    (h2 : B v₂ = 0) (t : ℝ) : exp (t • B) v = v + t • v₁ + t ^ 2 • v₂ := by
  let γ (s : ℝ) : V := v + s • v₁ + s ^ 2 • v₂
  have hγ (s : ℝ) : HasDerivAt γ (B (γ s)) s := by
    have h3 : HasDerivAt γ (0 + (1 : ℝ) • v₁ + ((2 : ℕ) * s ^ (2 - 1)) • v₂) s :=
      ((hasDerivAt_const s v).add ((hasDerivAt_id s).smul_const v₁)).add
        ((hasDerivAt_pow 2 s).smul_const v₂)
    convert h3 using 1
    simp only [γ, map_add, map_smul, h0, h1, h2]
    push_cast
    module
  have hE (s : ℝ) : HasDerivAt (fun s : ℝ ↦ exp (s • (-B))) (exp (s • (-B)) * (-B)) s :=
    hasDerivAt_exp_smul_const (-B) s
  have hg (s : ℝ) : HasDerivAt (fun s ↦ exp (s • (-B)) (γ s)) 0 s := by
    have h3 := (hE s).clm_apply (hγ s)
    convert h3 using 1
    simp
  have hconst := is_const_of_deriv_eq_zero (fun s ↦ (hg s).differentiableAt)
    (fun s ↦ (hg s).deriv) t 0
  have hγ0 : γ 0 = v := by simp [γ]
  rw [hγ0, zero_smul, exp_zero, one_apply_eq_self] at hconst
  have h4 : exp (t • B) * exp (t • (-B)) = 1 := by
    let : NormedAlgebra ℚ (V →L[ℝ] V) := NormedAlgebra.restrictScalars ℚ ℝ (V →L[ℝ] V)
    rw [← exp_add_of_commute (((Commute.refl B).neg_right.smul_left t).smul_right t), smul_neg,
      add_neg_cancel, exp_zero]
  have h5 := congrArg (fun T : V →L[ℝ] V ↦ T (γ t)) h4
  change exp (t • B) (exp (t • (-B)) (γ t)) = γ t at h5
  rwa [hconst] at h5

end Exponential

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {L : EscapeLength G} {D : Flat.Control L}

namespace Lie

theorem Ad_exp {X v v₁ v₂ : Lie D} (h0 : ⁅X, v⁆ = v₁) (h1 : ⁅X, v₁⁆ = (2 : ℝ) • v₂)
    (h2 : ⁅X, v₂⁆ = 0) (t : ℝ) : Ad D (X t) v = v + t • v₁ + t ^ 2 • v₂ := by
  have : CompleteSpace (Lie D) := FiniteDimensional.completeSpace ℝ _
  rw [rep_eq continuous_Ad X t]
  exact exp_apply _ h0 h1 h2 t

variable {H E F : Lie D} (T : Levi.Triple H E F)

include T

theorem Ad_weyl {t : ℝ} (ht : t ≠ 0) : Ad D (weyl E F t) E = (-(t ^ 2)⁻¹) • F ∧
    Ad D (weyl E F t) F = (-t ^ 2) • E := by
  have hEH : ⁅E, H⁆ = -((2 : ℝ) • E) := by rw [← lie_skew, T.he]
  have hFH : ⁅F, H⁆ = (2 : ℝ) • F := by rw [← lie_skew, T.hf, neg_neg]
  have hFE : ⁅F, E⁆ = -H := by rw [← lie_skew, T.ef]
  have e1 (s : ℝ) : Ad D (E s) E = E := by
    rw [Ad_exp (v₁ := 0) (v₂ := 0) (lie_self E) (by simp) (by simp)]
    simp
  have e2 (s : ℝ) : Ad D (E s) F = F + s • H + s ^ 2 • (-E) :=
    Ad_exp T.ef (by rw [hEH, smul_neg]) (by simp) s
  have e3 (s : ℝ) : Ad D (E s) H = H + s • (-((2 : ℝ) • E)) := by
    rw [Ad_exp (v₂ := 0) hEH (by simp) (by simp)]
    simp
  have f1 (s : ℝ) : Ad D (F s) F = F := by
    rw [Ad_exp (v₁ := 0) (v₂ := 0) (lie_self F) (by simp) (by simp)]
    simp
  have f2 (s : ℝ) : Ad D (F s) E = E + s • (-H) + s ^ 2 • (-F) :=
    Ad_exp hFE (by rw [lie_neg, hFH, smul_neg]) (by simp) s
  have f3 (s : ℝ) : Ad D (F s) H = H + s • ((2 : ℝ) • F) := by
    rw [Ad_exp (v₂ := 0) hFH (by simp) (by simp)]
    simp
  have hw (v : Lie D) : Ad D (weyl E F t) v = Ad D (E t) (Ad D (F (-t⁻¹)) (Ad D (E t) v)) := by
    rw [weyl, map_mul, map_mul]
    rfl
  constructor
  · rw [hw, e1, f2]
    simp only [map_add, map_smul, map_neg, e1, e2, e3]
    match_scalars <;> field_simp <;> ring
  · rw [hw, e2]
    simp only [map_add, map_smul, map_neg, f1, f2, f3, e1, e2, e3]
    match_scalars <;> field_simp <;> ring

/-- The Weyl relation for the one-parameter subgroups of a triple. -/
theorem weyl_mul (t : ℝ) (ht : 0 < t) :
    weyl E F t * (weyl E F 1)⁻¹ * weyl E F t = weyl E F (t ^ 2) := by
  refine weyl_relation (fun t ht u ↦ ?_) (fun t ht u ↦ ?_) t ht
  · have h := congrArg (fun X : Lie D ↦ X u) (Ad_weyl T ht).1
    change weyl E F t * E u * (weyl E F t)⁻¹ = F (-(t ^ 2)⁻¹ * u) at h
    rw [h]
    congr 1
    ring
  · have h := congrArg (fun X : Lie D ↦ X u) (Ad_weyl T ht).2
    change weyl E F t * F u * (weyl E F t)⁻¹ = E (-t ^ 2 * u) at h
    rw [h]
    congr 1
    ring

end Lie

end TopologyByExample.OpenProblems.Resolved.LieGroups
