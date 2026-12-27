/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreFourier
import Mathlib.Tactic.Ring

/-!
# A contraction of a balanced diagonal loop

Rotate each pair of opposite Fourier modes through a two-dimensional
matrix of determinant one. This gives compatible operations on tuples
of vectors, whether or not the vectors are scalars.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

theorem rev_exponent (i : J) : exponent i.rev = -exponent i := by
  simp only [exponent,Fin.val_rev]
  omega

theorem rev_weight (i : J) (z : Circle) : weight i.rev z = weight i z⁻¹ := by
  simp [weight,rev_exponent,zpow_neg]

/-- Opposite signs on opposite noncentral terms. -/
def sign (i : J) : ℂ := if i.val < 3 then 1 else -1

theorem sign_rev {i : J} (hi : i.val ≠ 3) : sign i.rev = -sign i := by
  simp only [sign,Fin.val_rev]
  split_ifs <;> first | omega | simp

theorem sign_sq (i : J) : sign i ^ 2 = 1 := by
  unfold sign
  split <;> simp

theorem rev_ne {i : J} (hi : i.val ≠ 3) : i.rev.val ≠ 3 := by
  simp only [Fin.val_rev]
  omega

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- A central fixed coordinate and three opposite pairs. -/
def mix (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    (t s : ℂ) (z : Circle) : (J → V) →ₗ[ℂ] (J → V) where
  toFun v i := if i.val = 3 then v i else
    (t * weight i z) • v i + (sign i * s) • v i.rev
  map_add' v w := funext fun i ↦ by
    simp only [Pi.add_apply]
    split <;> simp [smul_add,add_add_add_comm]
  map_smul' c v := funext fun i ↦ by
    simp only [Pi.smul_apply, RingHom.id_apply]
    split <;> simp [smul_add,smul_comm _ c]

theorem mix_apply (t s : ℂ) (z : Circle) (v : J → V) (i : J) :
    mix V t s z v i = if i.val = 3 then v i else
    (t * weight i z) • v i + (sign i * s) • v i.rev := rfl

theorem mix_cancel (t s : ℂ) (hs : t ^ 2 + s ^ 2 = 1) (z : Circle) (v : J → V) :
    mix V t (-s) z⁻¹ (mix V t s z v) = v := by
  funext i
  by_cases hi : i.val = 3
  · rw [mix_apply, ite_eq_left hi, mix_apply, ite_eq_left hi]
  have hw : weight i z⁻¹ * weight i z = 1 := by
    rw [← weight_mul,inv_mul_cancel,weight_one]
  have e : t * weight i z⁻¹ * (t * weight i z) + sign i * (-s) * (-(sign i) * s) = 1 := by
    calc
      _ = t ^ 2 * (weight i z⁻¹ * weight i z) + sign i ^ 2 * s ^ 2 := by ring
      _ = _ := by rw [hw,sign_sq,one_mul,mul_one,hs]
  have f : t * weight i z⁻¹ * (sign i * s) + sign i * (-s) * (t * weight i z⁻¹) = 0 := by
    ring
  rw [mix_apply,ite_eq_right hi,mix_apply,mix_apply,ite_eq_right hi,
    ite_eq_right (rev_ne hi), Fin.rev_rev, rev_weight, sign_rev hi]
  simp only [smul_add,smul_smul]
  rw [add_comm ((sign i * -s * (t * weight i z⁻¹)) • _),add_add_add_comm,
    ← add_smul, ← add_smul,e,f,one_smul,zero_smul,add_zero]

/-- Complementary coefficient along the upper unit semicircle. -/
def rad (t : I) : ℂ := ↑(Real.sqrt (1 - (t : ℝ) ^ 2))

theorem rad_sq (t : I) : ((t : ℝ) : ℂ) ^ 2 + rad t ^ 2 = 1 := by
  have h : 0 ≤ 1 - (t : ℝ) ^ 2 := sub_nonneg.mpr
    (pow_le_one₀ t.property.1 t.property.2)
  unfold rad
  rw [← Complex.ofReal_pow,← Complex.ofReal_pow,Real.sq_sqrt h]
  simp

theorem rad_cont : Continuous rad := by unfold rad; fun_prop

variable [FiniteDimensional ℂ V]

/-- Isomorphism implementing the rotation. -/
def rotation (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
    (t : I) (z : Circle) : (J → V) ≃L[ℂ] (J → V) :=
  LinearEquiv.toContinuousLinearEquiv
    { mix V (t : ℝ) (rad t) z with
      invFun := mix V (t : ℝ) (-rad t) z⁻¹
      left_inv := mix_cancel _ _ (rad_sq t) z
      right_inv v := by
        simpa using mix_cancel (t : ℝ) (-rad t) (by simpa using rad_sq t) z⁻¹ v }

theorem rotation_apply (t : I) (z : Circle) (v : J → V) :
    rotation V t z v = mix V (t : ℝ) (rad t) z v := rfl

theorem rotation_inv (t : I) (z : Circle) (v : J → V) :
    (rotation V t z).symm v = mix V (t : ℝ) (-rad t) z⁻¹ v := rfl

theorem rotation_one (z : Circle) (v : J → V) (i : J) :
    rotation V 1 z v i = weight i z • v i := by
  rw [rotation_apply,mix_apply]
  split
  · rename_i h
    simp [weight,exponent,h]
  · simp [rad]

theorem rotation_zero (z w : Circle) : rotation V 0 z = rotation V 0 w := by
  ext v i
  simp [rotation_apply,mix_apply]

theorem rotation_map (t : I) (z : Circle) (A : V →L[ℂ] V) (v : J → V) :
    rotation V t z (A ∘ v) = A ∘ rotation V t z v := by
  funext i
  simp only [rotation_apply,mix_apply,comp_apply]
  split <;> simp

theorem continuous_rotation (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] :
    Continuous fun p : I × Circle ↦ (rotation V p.1 p.2).toContinuousLinearMap := by
  apply continuous_clm_apply.mpr
  intro v
  apply continuous_pi
  intro i
  change Continuous fun p : I × Circle ↦ rotation V p.1 p.2 v i
  simp only [rotation_apply,mix_apply]
  by_cases h : i.val = 3
  · simp only [ite_eq_left h]
    exact continuous_const
  · simp only [ite_eq_right h]
    exact (((Complex.continuous_ofReal.comp continuous_fst.subtypeVal).mul
      ((weight_cont i).comp continuous_snd)).smul continuous_const).add
        ((continuous_const.mul (rad_cont.comp continuous_fst)).smul continuous_const)

theorem continuous_rotation_inv (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] :
    Continuous fun p : I × Circle ↦ (rotation V p.1 p.2).symm.toContinuousLinearMap := by
  apply continuous_clm_apply.mpr
  intro v
  apply continuous_pi
  intro i
  change Continuous fun p : I × Circle ↦ (rotation V p.1 p.2).symm v i
  simp only [rotation_inv,mix_apply]
  by_cases h : i.val = 3
  · simp only [ite_eq_left h]
    exact continuous_const
  · simp only [ite_eq_right h]
    exact (((Complex.continuous_ofReal.comp continuous_fst.subtypeVal).mul
      ((weight_cont i).comp continuous_snd.inv)).smul continuous_const).add
        ((continuous_const.mul (rad_cont.comp continuous_fst).neg).smul continuous_const)

end Moore

end TopologyByExample.MaltsevCompact.K
