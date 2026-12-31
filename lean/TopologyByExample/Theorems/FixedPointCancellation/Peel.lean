/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Blocks
import TopologyByExample.Theorems.FixedPointCancellation.Eigen
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Splitting off a contracted scalar block

After producing a contracted eigenline, pass to the quotient by
that line and turn off the remaining triangular block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- A scalar on the real line. -/
def scalar (a : ℝ) : ℝ →ₗ[ℝ] ℝ := a • LinearMap.id

theorem scalar_apply (a x : ℝ) : scalar a x = a * x := rfl

theorem scalar_regular {a : ℝ} (ha : a ≠ 0) (ha' : a ≠ 1) : Regular (scalar a) where
  ker x hx := (mul_eq_zero.mp (show a * x = 0 from hx)).resolve_left ha
  fixed x hx := by
    have h : (a - 1) * x = 0 := by rw [sub_mul, one_mul, ← scalar_apply, hx, sub_self]
    exact (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr ha')

variable {A : E × ℝ →ₗ[ℝ] E × ℝ} {a : ℝ}

/-- Block induced on the quotient by the last coordinate. -/
def leading (A : E × ℝ →ₗ[ℝ] E × ℝ) : E →ₗ[ℝ] E :=
  (LinearMap.fst ℝ E ℝ).comp (A.comp (LinearMap.inl ℝ E ℝ))

private theorem eigen_formula (he : A (0, 1) = a • ((0, 1) : E × ℝ)) (x : E) (t : ℝ) :
    A (x, t) = (leading A x, (A (x, 0)).2 + t * a) := by
  have hx : (x, t) = (x, 0) + t • ((0, 1) : E × ℝ) := by simp
  rw [hx, map_add, map_smul, he, smul_smul]
  exact Prod.ext (by change (A (x, 0)).1 + (t * a) • (0:E) = _; rw [smul_zero, add_zero]; rfl)
    (by change (A (x, 0)).2 + t * a * 1 = _; rw [mul_one])

private theorem leading_regular (h : Regular A)
    (he : A (0, 1) = a • ((0, 1) : E × ℝ)) (hz : a ≠ 0) (ho : a ≠ 1) :
    Regular (leading A) := by
  constructor
  · intro x hx
    let t := -(A (x, 0)).2 / a
    have ht : A (x, t) = 0 := by
      rw [eigen_formula he, hx, show t * a = -(A (x, 0)).2 by
        exact div_mul_cancel₀ _ hz, add_neg_cancel]
      rfl
    exact congrArg Prod.fst (h.ker _ ht)
  · intro x hx
    let t := (A (x, 0)).2 / (1 - a)
    have ht : A (x, t) = (x, t) := by
      rw [eigen_formula he, hx]
      have h' : t * (1 - a) = (A (x, 0)).2 := div_mul_cancel₀ _ (sub_ne_zero.mpr ho.symm)
      exact Prod.ext rfl (show (A (x, 0)).2 + t * a = t by linarith)
    exact congrArg Prod.fst (h.fixed _ ht)

private theorem leading_leg (h : Regular A) (he : A (0, 1) = a • ((0, 1) : E × ℝ))
    (hb : Regular (leading A)) : Leg A ((leading A).prodMap (scalar a)) := by
  intro t _
  let B := (leading A).prodMap (scalar a)
  have hf (x : E × ℝ) : (blend A B t x).1 = leading A x.1 := by
    obtain ⟨u, v⟩ := x
    change (1 - t) • (A (u, v)).1 + t • leading A u = leading A u
    rw [eigen_formula he]
    dsimp
    module
  have hs (x : E × ℝ) (hx : x.1 = 0) : blend A B t x = A x := by
    obtain ⟨u, v⟩ := x
    change u = 0 at hx
    subst u
    have hx' : A (0, v) = B (0, v) := by
      rw [eigen_formula he, LinearMap.prodMap_apply]
      change (leading A 0, (A 0).2 + v * a) = (leading A 0, a * v)
      rw [map_zero]
      simp [mul_comm]
    rw [blend_apply, ← hx', ← add_smul, sub_add_cancel, one_smul]
  constructor
  · intro x hx
    have hz := hb.ker x.1 ((hf x).symm.trans (congrArg Prod.fst hx))
    exact h.ker x ((hs x hz).symm.trans hx)
  · intro x hx
    have hz := hb.fixed x.1 ((hf x).symm.trans (congrArg Prod.fst hx))
    exact h.fixed x ((hs x hz).symm.trans hx)

/-- Split off an arbitrary contracted scalar of absolute value one half. -/
theorem Regular.peel [FiniteDimensional ℝ E] [Nontrivial E] (h : Regular A) :
    ∃ (B : E →ₗ[ℝ] E) (a : ℝ), Regular B ∧ (a = 1 / 2 ∨ a = -(1 / 2)) ∧
      Connects A (B.prodMap (scalar a)) := by
  obtain ⟨P, a, hp, hP, ha, he⟩ := h.eigenline
  have hb := leading_regular hP he (by rcases ha with rfl | rfl <;> norm_num)
    (by rcases ha with rfl | rfl <;> norm_num)
  exact ⟨_, a, hb, ha, hp.trans (leading_leg hP he hb).connects⟩

end TopologyByExample.FixedPointIndex.Cancellation
