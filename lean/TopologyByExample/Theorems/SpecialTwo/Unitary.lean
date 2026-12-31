/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Shape
public import TopologyByExample.Spaces.CWGBundleBase
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The special unitary group of degree two as a sphere

The first column is a unit vector in complex dimension two. The
determinant and adjoint identities recover the other column uniquely.
These coordinates exhibit the group as the Euclidean three-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open Matrix Metric CWGBundle WithLp
open scoped ComplexConjugate

/-- The standard complex Euclidean plane. -/
abbrev Plane := EuclideanSpace ℂ (Fin 2)

/-- First column in the defining representation. -/
def first (g : SU) : Col := fun i ↦ g.val i 0

/-- Complete a column using its perpendicular. -/
def fill (x : Col) : Mat₂ := !![x 0, -conj (x 1); x 1, conj (x 0)]

theorem adjugate (g : SU) : g.valᴴ = g.val.adjugate := by
  have he : g.val * g.val.adjugate = 1 := by
    rw [mul_adjugate, show g.val.det = 1 from g.property.2, one_smul]
  calc
    _ = g.valᴴ * (g.val * g.val.adjugate) := by rw [he, mul_one]
    _ = _ := by rw [← mul_assoc, show g.valᴴ * g.val = 1 from g.property.1.1, one_mul]

theorem fill_first (g : SU) : fill (first g) = g.val := by
  have h := adjugate g
  rw [adjugate_fin_two] at h
  have h₁ := congrArg (fun X : Mat₂ ↦ X 0 1) h
  have h₂ := congrArg (fun X : Mat₂ ↦ X 0 0) h
  simp at h₁ h₂
  ext i j
  fin_cases i <;> fin_cases j <;> simp [fill, first, h₁, h₂]

theorem unit_iff (x : Col) : (toLp 2 x : Plane) ∈ S Plane ↔
    conj (x 0) * x 0 + conj (x 1) * x 1 = 1 := by
  rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, one_pow,
    EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, ← Complex.normSq_eq_norm_sq,
    ← Complex.normSq_eq_norm_sq, ← Complex.ofReal_inj, Complex.ofReal_add,
    Complex.ofReal_one, Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_conj_mul_self]

theorem first_mem (g : SU) : (toLp 2 (first g) : Plane) ∈ S Plane := by
  apply (unit_iff _).mpr
  have h := congrArg (fun X : Mat₂ ↦ X 0 0) (show g.valᴴ * g.val = 1 from g.property.1.1)
  simpa [first, Matrix.mul_apply, Fin.sum_univ_two, Complex.star_def] using h

theorem fill_mem {x : Col} (hx : (toLp 2 x : Plane) ∈ S Plane) :
    fill x ∈ specialUnitaryGroup (Fin 2) ℂ := by
  have hd : (fill x).det = 1 := by
    rw [← (unit_iff x).mp hx, det_fin_two]
    simp [fill]
    ring
  have he : (fill x)ᴴ = (fill x).adjugate := by
    rw [adjugate_fin_two]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [fill]
  refine ⟨⟨?_, ?_⟩, hd⟩
  · change (fill x)ᴴ * fill x = 1
    rw [he, adjugate_mul, hd, one_smul]
  · change fill x * (fill x)ᴴ = 1
    rw [he, mul_adjugate, hd, one_smul]

theorem continuous_first : Continuous first :=
  continuous_pi fun i ↦ (continuous_apply 0).comp ((continuous_apply i).comp continuous_subtypeVal)

theorem continuous_fill : Continuous fill := by
  apply continuous_matrix
  intro i j
  fin_cases i <;> fin_cases j <;> dsimp [fill] <;> fun_prop

/-- The first-column identification with the unit sphere. -/
def unitSphere : SU ≃ₜ S Plane where
  toFun g := ⟨toLp 2 (first g), first_mem g⟩
  invFun x := ⟨fill x.val.ofLp, fill_mem x.property⟩
  left_inv g := Subtype.ext (fill_first g)
  right_inv x := Subtype.ext (by
    apply ofLp_injective
    funext i
    fin_cases i <;> rfl)
  continuous_toFun := ((PiLp.continuous_toLp _ _).comp continuous_first).subtype_mk _
  continuous_invFun := (continuous_fill.comp
    ((PiLp.continuous_ofLp _ _).comp continuous_subtypeVal)).subtype_mk _

/-- The special unitary group of degree two as a three-sphere. -/
def sphere : SU ≃ₜ EuclSphere 3 := unitSphere.trans (sphereHomeo (by
  rw [finrank_real_of_complex Plane, finrank_euclideanSpace, Fintype.card_fin]))

end TopologyByExample.SpecialTwo
