/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameChange
public import TopologyByExample.Spaces.CWFrameStage
public import TopologyByExample.Spaces.CWFrameVectors

/-!
# Integral coordinates of the four directions

Choose the rational generator of the sphere by change of coefficients.
Normalizing the sphere coordinate on this generator ensures that the three
coordinates on the final space preserve the integral lattice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset.DoubleCylinder

/-- The rational image of the chosen integral generator. -/
@[expose] public def z : SingularHomology ℚ S 2 :=
  toRat S ((secondS ℤ).symm 1)

/-- The integral generator survives change of coefficients. -/
public theorem z_ne_zero : z ≠ 0 :=
  toRat_ne_zero (secondS ℤ) (by simp)

private theorem denom : secondS ℚ z ≠ 0 := by
  exact (secondS ℚ).map_ne_zero_iff.mpr z_ne_zero

private def coordinate : SingularHomology ℚ S 2 ≃ₗ[ℚ] ℚ where
  toFun x := secondS ℚ x / secondS ℚ z
  invFun t := (secondS ℚ).symm (t * secondS ℚ z)
  left_inv x := by simp [div_mul_cancel₀ _ denom]
  right_inv t := by simp [mul_div_cancel_right₀ _ denom]
  map_add' x y := by rw [map_add, add_div]
  map_smul' t x := by simp [mul_div_assoc]

private theorem coordinate_z : coordinate z = 1 := div_self denom

private theorem coordinate_toRat (x : SingularHomology ℤ S 2) :
    coordinate (toRat S x) = (secondS ℤ x : ℚ) := by
  have hx : secondS ℤ x • (secondS ℤ).symm 1 = x := by
    apply (secondS ℤ).injective
    rw [map_zsmul, LinearEquiv.apply_symm_apply, smul_eq_mul, mul_one]
  conv_lhs => rw [← hx]
  rw [map_zsmul, map_zsmul, ← z, coordinate_z, zsmul_eq_mul, mul_one]

/-- Rational coordinates normalized on the integral sphere class. -/
public def e : SingularHomology ℚ P 2 ≃ₗ[ℚ] (Fin 3 → ℚ) :=
  (secondP ℚ).trans (LinearEquiv.piCongrRight fun _ ↦ coordinate)

/-- Image of the chosen rational sphere class in each of the four directions. -/
@[expose] public def vP (i : Fin 4) : SingularHomology ℚ P 2 :=
  singularHomologyMap ℚ (continuousMap (dir i)) 2 z

/-- The four classes have the prescribed rational coordinates. -/
public theorem ev (i : Fin 4) : e (vP i) = vector i := by
  funext j
  change coordinate (secondP ℚ (singularHomologyMap ℚ (continuousMap (dir i)) 2 z) j) = _
  fin_cases i <;> fin_cases j <;>
    norm_num [secondP_dir0, secondP_dir1, secondP_dir2, secondP_dir3, coordinate_z,
      Pi.single_apply, vector]

private theorem natural (x : SingularHomology ℤ P 2) (j : Fin 3) :
    secondP ℚ (toRat P x) j = toRat S (secondP ℤ x j) := by
  let c := secondP ℤ x
  have hx : x = singularHomologyMap ℤ (continuousMap (dir 0)) 2 (c 0) +
      singularHomologyMap ℤ (continuousMap (dir 1)) 2 (c 1) +
      singularHomologyMap ℤ (continuousMap (dir 3)) 2 (c 2) := by
    apply (secondP ℤ).injective
    rw [map_add, map_add, secondP_dir0, secondP_dir1, secondP_dir3]
    funext k
    fin_cases k <;> simp [c]
  conv_lhs => rw [hx]
  simp only [map_add, toRat_map, secondP_dir0, secondP_dir1, secondP_dir3]
  fin_cases j <;> simp [c]

/-- The rational coordinates of any class coming from integral homology are integral. -/
public theorem e_toRat (x : SingularHomology ℤ P 2) (j : Fin 3) :
    e (toRat P x) j = (secondS ℤ (secondP ℤ x j) : ℚ) := by
  change coordinate (secondP ℚ (toRat P x) j) = _
  rw [natural, coordinate_toRat]

/-- A rational endomorphism compatible with an integral one sends all four classes
to vectors of integers. -/
public theorem integral (A : SingularHomology ℚ P 2 →ₗ[ℚ] SingularHomology ℚ P 2)
    (I : SingularHomology ℤ P 2 →ₗ[ℤ] SingularHomology ℤ P 2)
    (h : ∀ x, toRat P (I x) = A (toRat P x)) (i : Fin 4) (j : Fin 3) :
    ∃ r : ℤ, e (A (vP i)) j = (r : ℚ) := by
  let x := singularHomologyMap ℤ (continuousMap (dir i)) 2 ((secondS ℤ).symm 1)
  have hx : toRat P x = vP i := toRat_map _ _
  rw [← hx, ← h]
  exact ⟨_, e_toRat (I x) j⟩

end TopologyByExample.CWFrame
