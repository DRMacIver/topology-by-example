/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.KernelMaps

/-!
# Maps preserving inner products

The Gram identities alone imply complex linearity. In particular
the vectors of a Hilbert realization indexed by a copy of a Hilbert
space give a linear isometry whenever their inner products agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {F : Type v} [NormedAddCommGroup F] [InnerProductSpace ℂ F]

/-- A map preserving all complex inner products is automatically linear. -/
def linearIsometryOfGram (j : E → F)
    (hj : ∀ x y, ⟪j x, j y⟫_ℂ = ⟪x, y⟫_ℂ) : E →ₗᵢ[ℂ] F where
  toFun := j
  map_add' x y := by
    apply sub_eq_zero.mp
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    have h (v : E) : ⟪j v, j (x + y) - (j x + j y)⟫_ℂ = 0 := by
      rw [inner_sub_right, inner_add_right, hj, hj, hj, inner_add_right, sub_self]
    rw [inner_sub_left, inner_add_left, h, h, h, add_zero, sub_zero]
  map_smul' c x := by
    apply sub_eq_zero.mp
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    have h (v : E) : ⟪j v, j (c • x) - c • j x⟫_ℂ = 0 := by
      rw [inner_sub_right, inner_smul_right, hj, hj, inner_smul_right, sub_self]
    change ⟪j (c • x) - c • j x, j (c • x) - c • j x⟫_ℂ = 0
    rw [inner_sub_left, inner_smul_left, h, h, mul_zero, sub_zero]
  norm_map' x := by
    change ‖j x‖ = ‖x‖
    rw [norm_eq_sqrt_re_inner (𝕜 := ℂ), hj, ← norm_eq_sqrt_re_inner]

@[simp] theorem linearIsometryOfGram_apply (j : E → F)
    (hj : ∀ x y, ⟪j x, j y⟫_ℂ = ⟪x, y⟫_ℂ) (x : E) :
    linearIsometryOfGram j hj x = j x := rfl

end TopologyByExample.Banach
