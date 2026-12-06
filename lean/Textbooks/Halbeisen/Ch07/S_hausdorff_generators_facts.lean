/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_generators_facts: the generators of the Hausdorff group

The item records the geometry of the two rotations `φ` and `ψ` of `SO(3)` that generate Hausdorff's group `H`:
`φ` is a half-turn about the line through `(1, 0, 1)`, `ψ` is a rotation through `2π/3` about the `z`-axis, so
`φ² = ψ³ = ι`, `φ = φ⁻¹`, `ψ² = ψ⁻¹`, and `ψ⁻¹` has the displayed matrix. The glossary has no notion of
rotation angle or axis, so each rotation is stated by its action: the half-turn by fixing the axis and reversing
the orthogonal plane, the rotation through `2π/3` by its explicit action on coordinates (the sense of the turn is
the one fixed by the book's matrix `ψ`). The vector `(a, b, c)` is `hausdorffVec a b c`, a local definition.
Each claim of the item is a separate theorem, proved from the explicit matrices of `φ` and `ψ` in the glossary:
the action on coordinates is computed entrywise, the square and cube are computed as matrix products, and the
entries involving `√3` are reduced using `√3 * √3 = 3`. The value `cos (2π/3) = -1/2` and
`sin (2π/3) = √3/2` comes from the reflection `2π/3 = π - π/3`. The inverse of `ψ` is its square, which the
cube identity identifies. No hypothesis is added. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 7.S.hausdorff_generators_facts. The vector of `ℝ³` with coordinates `a`, `b`, `c`. new
(a local notation for the coordinate vectors used in the statements below). -/
def hausdorffVec (a b c : ℝ) : R3 := WithLp.toLp 2 ![a, b, c]

/-- The underlying matrix of `φ` is the explicit matrix of the glossary. -/
private theorem phi_val : ((hausdorffPhi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = hausdorffPhiMat := rfl

/-- The underlying matrix of `ψ` is the explicit matrix of the glossary. -/
private theorem psi_val : ((hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = hausdorffPsiMat := rfl

/-- The underlying matrix of a square is the product of the underlying matrices. -/
private theorem sq_val (g : SO3) :
    ((g ^ 2 : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = (g : Matrix (Fin 3) (Fin 3) ℝ) * g := by
  rw [pow_two]
  rfl

/-- The underlying matrix of a cube is the product of three copies of the underlying matrix. -/
private theorem cube_val (g : SO3) :
    ((g ^ 3 : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = (g : Matrix (Fin 3) (Fin 3) ℝ) * g * g := by
  rw [pow_succ, pow_two]
  rfl

/-- The cosine of `2π/3` is `-1/2`. -/
private theorem cos_two_pi_div_three' : Real.cos (2 * Real.pi / 3) = -1 / 2 := by
  have h : 2 * Real.pi / 3 = Real.pi - Real.pi / 3 := by ring
  rw [h, Real.cos_pi_sub, Real.cos_pi_div_three]
  norm_num

/-- The sine of `2π/3` is `√3/2`. -/
private theorem sin_two_pi_div_three' : Real.sin (2 * Real.pi / 3) = Real.sqrt 3 / 2 := by
  have h : 2 * Real.pi / 3 = Real.pi - Real.pi / 3 := by ring
  rw [h, Real.sin_pi_sub, Real.sin_pi_div_three]

/-- The square of `√3` is `3`. -/
private theorem sqrt3_sq' : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)

/-- The square of `√3` as a power. -/
private theorem sqrt3_pow_two' : Real.sqrt 3 ^ 2 = 3 := by
  rw [sq]
  exact sqrt3_sq'

/-- The cube of `√3`, reduced using `√3 * √3 = 3`. -/
private theorem sqrt3_pow_three' : Real.sqrt 3 ^ 3 = 3 * Real.sqrt 3 := by
  rw [pow_succ, sqrt3_pow_two']

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `φ` fixes the axis vector `(1, 0, 1)`. -/
theorem hausdorffPhi_fixes_axis : rotate hausdorffPhi (hausdorffVec 1 0 1) = hausdorffVec 1 0 1 := by
  ext i
  fin_cases i <;> simp [rotate, hausdorffVec, phi_val, hausdorffPhiMat]

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `φ` acts as minus the identity on the plane
orthogonal to the axis `(1, 0, 1)`, which is the set of vectors with first and third coordinates summing to
zero. Together with the previous fact this says that `φ` is a half-turn about that axis. -/
theorem hausdorffPhi_negates_orthogonal_plane (v : R3) (hv : WithLp.ofLp v 0 + WithLp.ofLp v 2 = 0) :
    rotate hausdorffPhi v = -v := by
  ext i
  fin_cases i <;> simp [rotate, phi_val, hausdorffPhiMat, Matrix.vecHead, Matrix.vecTail] <;> linarith

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `ψ` fixes the `z`-axis vector `(0, 0, 1)`. -/
theorem hausdorffPsi_fixes_z_axis : rotate hausdorffPsi (hausdorffVec 0 0 1) = hausdorffVec 0 0 1 := by
  ext i
  fin_cases i <;> simp [rotate, hausdorffVec, psi_val, hausdorffPsiMat]

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `ψ` is a rotation through the angle `2π/3`
about the `z`-axis: it acts on the first two coordinates by the rotation matrix of that angle and fixes the
third. -/
theorem hausdorffPsi_rotation_through_two_pi_over_three (v : R3) :
    rotate hausdorffPsi v =
      hausdorffVec
        (Real.cos (2 * Real.pi / 3) * WithLp.ofLp v 0 - Real.sin (2 * Real.pi / 3) * WithLp.ofLp v 1)
        (Real.sin (2 * Real.pi / 3) * WithLp.ofLp v 0 + Real.cos (2 * Real.pi / 3) * WithLp.ofLp v 1)
        (WithLp.ofLp v 2) := by
  rw [cos_two_pi_div_three', sin_two_pi_div_three']
  ext i
  fin_cases i <;> simp [rotate, hausdorffVec, psi_val, hausdorffPsiMat, Matrix.vecHead, Matrix.vecTail] <;> ring

/-- Halbeisen 7.S.hausdorff_generators_facts. The square of `φ` is the identity `ι`. -/
theorem hausdorffPhi_sq_eq_one : hausdorffPhi ^ 2 = 1 := by
  apply Subtype.ext
  rw [sq_val, phi_val]
  show hausdorffPhiMat * hausdorffPhiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  simp [hausdorffPhiMat]

/-- Halbeisen 7.S.hausdorff_generators_facts. The cube of `ψ` is the identity `ι`. -/
theorem hausdorffPsi_cube_eq_one : hausdorffPsi ^ 3 = 1 := by
  apply Subtype.ext
  rw [cube_val, psi_val]
  show hausdorffPsiMat * hausdorffPsiMat * hausdorffPsiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hausdorffPsiMat, Matrix.mul_apply, Fin.sum_univ_three] <;> ring_nf <;>
    simp only [sqrt3_pow_two', sqrt3_pow_three'] <;> ring_nf

/-- Halbeisen 7.S.hausdorff_generators_facts. The generator `φ` is its own inverse, `φ = φ⁻¹`. -/
theorem hausdorffPhi_eq_inv : hausdorffPhi = hausdorffPhi⁻¹ := by
  have h := hausdorffPhi_sq_eq_one
  rw [pow_two] at h
  exact (inv_eq_of_mul_eq_one_right h).symm

/-- Halbeisen 7.S.hausdorff_generators_facts. The square of `ψ` is its inverse, `ψ² = ψ⁻¹`. -/
theorem hausdorffPsi_sq_eq_inv : hausdorffPsi ^ 2 = hausdorffPsi⁻¹ := by
  have h : hausdorffPsi ^ 2 * hausdorffPsi = 1 := by
    rw [← pow_succ]
    exact hausdorffPsi_cube_eq_one
  exact eq_inv_of_mul_eq_one_left h

/-- Halbeisen 7.S.hausdorff_generators_facts. The matrix of `ψ⁻¹` is one half times the matrix with rows
`(-1, √3, 0)`, `(-√3, -1, 0)`, `(0, 0, 2)`. -/
theorem hausdorffPsi_inv_matrix :
    (((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ)) =
      (1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2] := by
  rw [← hausdorffPsi_sq_eq_inv, sq_val, psi_val]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hausdorffPsiMat, Matrix.mul_apply, Fin.sum_univ_three] <;> ring_nf <;>
    simp only [sqrt3_pow_two'] <;> ring_nf

end Halbeisen
