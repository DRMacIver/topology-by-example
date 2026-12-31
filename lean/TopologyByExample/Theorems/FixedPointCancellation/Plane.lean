/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Peel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Two-dimensional blocks of an affine germ

The two determinants to keep nonzero are those of the linear map
and of its difference from the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- A real two by two block, in row order. -/
def block2 (a b c d : ℝ) : ℝ × ℝ →ₗ[ℝ] ℝ × ℝ :=
  (a • LinearMap.fst ℝ ℝ ℝ + b • LinearMap.snd ℝ ℝ ℝ).prod
    (c • LinearMap.fst ℝ ℝ ℝ + d • LinearMap.snd ℝ ℝ ℝ)

theorem block2_apply (a b c d : ℝ) (x : ℝ × ℝ) :
    block2 a b c d x = (a * x.1 + b * x.2, c * x.1 + d * x.2) := rfl

theorem block2_diag (a d : ℝ) : block2 a 0 0 d = (scalar a).prodMap (scalar d) := by
  apply LinearMap.ext
  intro x
  simp [block2_apply, LinearMap.prodMap_apply, scalar_apply]

theorem blend_block2 (a b c d a' b' c' d' t : ℝ) :
    blend (block2 a b c d) (block2 a' b' c' d') t =
      block2 ((1 - t) * a + t * a') ((1 - t) * b + t * b')
        ((1 - t) * c + t * c') ((1 - t) * d + t * d') := by
  apply LinearMap.ext
  intro x
  rw [blend_apply, block2_apply, block2_apply, block2_apply]
  apply Prod.ext <;> simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul] <;> ring

private theorem block2_ker {a b c d : ℝ} (hd : a * d - b * c ≠ 0) {x y : ℝ}
    (h₁ : a * x + b * y = 0) (h₂ : c * x + d * y = 0) : (x, y) = 0 := by
  have h : (a * d - b * c) * x = 0 := by linear_combination d * h₁ - b * h₂
  have h' : (a * d - b * c) * y = 0 := by linear_combination a * h₂ - c * h₁
  exact Prod.ext ((mul_eq_zero.mp h).resolve_left hd) ((mul_eq_zero.mp h').resolve_left hd)

theorem regular_block2 {a b c d : ℝ} (h : a * d - b * c ≠ 0)
    (h' : (a - 1) * (d - 1) - b * c ≠ 0) : Regular (block2 a b c d) := by
  constructor
  · rintro ⟨x, y⟩ hx
    exact block2_ker h (congrArg Prod.fst hx) (congrArg Prod.snd hx)
  · rintro ⟨x, y⟩ hx
    have hx' : a * x + b * y = x := congrArg Prod.fst hx
    have hy' : c * x + d * y = y := congrArg Prod.snd hx
    exact block2_ker h' (by linear_combination hx') (by linear_combination hy')

end TopologyByExample.FixedPointIndex.Cancellation
