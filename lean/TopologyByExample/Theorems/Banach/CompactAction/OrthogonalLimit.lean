/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.ReflectionLimit
public import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Tactic.Module

/-!
# A strict contraction as a weak limit of orthogonal involutions

On a Hilbert sum of two copies of ℓ², the diagonal entries of the
involutions are scalar multiplications by 3/5 and −3/5. The off-diagonal
entries are 4/5 times coordinate reflections tending weakly to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology WithLp
open scoped InnerProductSpace

namespace TopologyByExample.Banach.HilbertFactor

/-- The ambient Hilbert space. -/
abbrev H := WithLp 2 (K × K)

private theorem inner_sum (z w : H) :
    ⟪z, w⟫_ℝ = ⟪z.fst, w.fst⟫_ℝ + ⟪z.snd, w.snd⟫_ℝ := rfl

private theorem inner_reflect (n : ℕ) (x y : K) :
    ⟪reflect n x, y⟫_ℝ = ⟪x, reflect n y⟫_ℝ := by
  simpa only [reflect_reflect] using (reflect n).inner_map_map x (reflect n y)

/-- A symmetric mixture of the identity and a reflection. -/
def mix (n : ℕ) (z : H) : H :=
  toLp 2 ((3 / 5 : ℝ) • z.fst + (4 / 5 : ℝ) • reflect n z.snd,
    (4 / 5 : ℝ) • reflect n z.fst - (3 / 5 : ℝ) • z.snd)

private theorem eq_of_coords {z w : H} (h : z.fst = w.fst) (h' : z.snd = w.snd) : z = w :=
  (WithLp.ext_iff 2).mpr (Prod.ext h h')

/-- Each mixture squares to the identity. -/
theorem mix_mix (n : ℕ) (z : H) : mix n (mix n z) = z := by
  apply eq_of_coords <;>
    simp only [mix, toLp_fst, toLp_snd, map_add, map_sub, map_smul, reflect_reflect] <;> module

/-- Self-adjointness of the mixture. -/
theorem inner_mix (n : ℕ) (z w : H) : ⟪mix n z, w⟫_ℝ = ⟪z, mix n w⟫_ℝ := by
  simp only [inner_sum, mix, toLp_fst, toLp_snd, inner_add_left, inner_add_right,
    inner_sub_left, inner_sub_right, real_inner_smul_left, inner_smul_right, inner_reflect]
  ring

/-- Orthogonal involutions on the Hilbert sum. -/
def involution (n : ℕ) : H ≃ₗᵢ[ℝ] H where
  toFun := mix n
  invFun := mix n
  left_inv := mix_mix n
  right_inv := mix_mix n
  map_add' z w := by
    apply eq_of_coords <;>
      simp only [mix, toLp_fst, toLp_snd, add_fst, add_snd, map_add] <;> module
  map_smul' c z := by
    apply eq_of_coords <;>
      simp only [mix, toLp_fst, toLp_snd, smul_fst, smul_snd, map_smul, RingHom.id_apply] <;>
      module
  norm_map' z := by
    change ‖mix n z‖ = ‖z‖
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simpa only [mix_mix, real_inner_self_eq_norm_sq] using inner_mix n z (mix n z)

/-- The inverse is the same involution. -/
theorem involution_inv (n : ℕ) : (involution n)⁻¹ = involution n := rfl

/-- The weak operator limit. -/
def shrink (z : H) : H := toLp 2 ((3 / 5 : ℝ) • z.fst, -((3 / 5 : ℝ) • z.snd))

/-- Norm of the limiting contraction. -/
theorem norm_shrink (z : H) : ‖shrink z‖ = (3 / 5 : ℝ) * ‖z‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (by positivity)).mp
  rw [mul_pow, prod_norm_sq_eq_of_L2, prod_norm_sq_eq_of_L2 z]
  simp only [shrink, toLp_fst, toLp_snd, norm_neg, norm_smul,
    Real.norm_of_nonneg (show (0 : ℝ) ≤ 3 / 5 by norm_num)]
  ring

/-- Pointwise weak convergence of the orthogonal involutions. -/
theorem tendsto_inner_involution (z w : H) :
    Tendsto (fun n ↦ ⟪w, involution n z⟫_ℝ) atTop (𝓝 ⟪w, shrink z⟫_ℝ) := by
  have h₁ := (tendsto_inner_reflect z.snd w.fst).const_mul (4 / 5 : ℝ)
  have h₂ := (tendsto_inner_reflect z.fst w.snd).const_mul (4 / 5 : ℝ)
  have h := (h₁.const_add ((3 / 5 : ℝ) * ⟪w.fst, z.fst⟫_ℝ)).add
    (h₂.sub_const ((3 / 5 : ℝ) * ⟪w.snd, z.snd⟫_ℝ))
  change Tendsto (fun n ↦ ⟪w, mix n z⟫_ℝ) atTop (𝓝 ⟪w, shrink z⟫_ℝ)
  simpa only [inner_sum, mix, shrink, toLp_fst, toLp_snd, inner_add_right, inner_sub_right,
    inner_smul_right, inner_neg_right, mul_zero, add_zero, zero_sub] using h

end TopologyByExample.Banach.HilbertFactor
