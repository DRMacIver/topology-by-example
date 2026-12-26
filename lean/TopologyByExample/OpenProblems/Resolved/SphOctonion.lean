/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The seven-sphere is a homogeneous H-space

The multiplication of the octonions is bilinear, has a unit and is compatible with the Euclidean
norm of `ℝ⁸`, by the identity of eight squares. It restricts to a multiplication with unit on the
unit sphere. A reflection takes any point of a sphere to any other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

/-- The coordinates of a product of octonions. -/
def octonionMul (x y : Fin 8 → ℝ) : Fin 8 → ℝ :=
  ![x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3 -
      x 4 * y 4 - x 5 * y 5 - x 6 * y 6 - x 7 * y 7,
    x 0 * y 1 + x 1 * y 0 + x 2 * y 3 - x 3 * y 2 +
      x 4 * y 5 - x 5 * y 4 - x 6 * y 7 + x 7 * y 6,
    x 0 * y 2 - x 1 * y 3 + x 2 * y 0 + x 3 * y 1 +
      x 4 * y 6 + x 5 * y 7 - x 6 * y 4 - x 7 * y 5,
    x 0 * y 3 + x 1 * y 2 - x 2 * y 1 + x 3 * y 0 +
      x 4 * y 7 - x 5 * y 6 + x 6 * y 5 - x 7 * y 4,
    x 0 * y 4 - x 1 * y 5 - x 2 * y 6 - x 3 * y 7 +
      x 4 * y 0 + x 5 * y 1 + x 6 * y 2 + x 7 * y 3,
    x 0 * y 5 + x 1 * y 4 - x 2 * y 7 + x 3 * y 6 -
      x 4 * y 1 + x 5 * y 0 - x 6 * y 3 + x 7 * y 2,
    x 0 * y 6 + x 1 * y 7 + x 2 * y 4 - x 3 * y 5 -
      x 4 * y 2 + x 5 * y 3 + x 6 * y 0 - x 7 * y 1,
    x 0 * y 7 - x 1 * y 6 + x 2 * y 5 + x 3 * y 4 -
      x 4 * y 3 - x 5 * y 2 + x 6 * y 1 + x 7 * y 0]

theorem octonionMul_sq (x y : Fin 8 → ℝ) :
    ∑ i, octonionMul x y i ^ 2 = (∑ i, x i ^ 2) * ∑ i, y i ^ 2 := by
  simp only [octonionMul, Fin.sum_univ_eight, Matrix.cons_val]
  ring

theorem octonionMul_one (x : Fin 8 → ℝ) : octonionMul x (Pi.single 0 1) = x := by
  funext i
  fin_cases i <;> simp [octonionMul]

theorem one_octonionMul (x : Fin 8 → ℝ) : octonionMul (Pi.single 0 1) x = x := by
  funext i
  fin_cases i <;> simp [octonionMul]

theorem continuous_octonionMul :
    Continuous fun p : (Fin 8 → ℝ) × (Fin 8 → ℝ) ↦ octonionMul p.1 p.2 := by
  refine continuous_pi fun i ↦ ?_
  fin_cases i <;> simp only [octonionMul] <;> dsimp <;> fun_prop

theorem mem_sphere_iff (x : EuclideanSpace ℝ (Fin 8)) :
    x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 8)) 1 ↔ ∑ i, x i ^ 2 = 1 := by
  rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, one_pow,
    EuclideanSpace.real_norm_sq_eq]

/-- The unit octonion. -/
def unit : EuclSphere 7 :=
  ⟨WithLp.toLp 2 (Pi.single 0 1), (mem_sphere_iff _).2 (by simp [Fin.sum_univ_eight])⟩

/-- The multiplication of octonions of norm one. -/
def sphereMul (p : EuclSphere 7 × EuclSphere 7) : EuclSphere 7 :=
  ⟨WithLp.toLp 2 (octonionMul (p.1.val.ofLp) (p.2.val.ofLp)), (mem_sphere_iff _).2 (by
    rw [octonionMul_sq, (mem_sphere_iff _).1 p.1.property, (mem_sphere_iff _).1 p.2.property,
      mul_one])⟩

theorem continuous_coordinates : Continuous fun x : EuclSphere 7 ↦ x.val.ofLp :=
  (PiLp.continuous_ofLp 2 _).comp continuous_subtypeVal

theorem continuous_sphereMul : Continuous sphereMul := by
  have h1 : Continuous fun p : EuclSphere 7 × EuclSphere 7 ↦ (p.1.val.ofLp, p.2.val.ofLp) :=
    (continuous_coordinates.comp continuous_fst).prodMk
      (continuous_coordinates.comp continuous_snd)
  have h2 := continuous_octonionMul.comp h1
  exact ((PiLp.continuous_toLp 2 fun _ : Fin 8 ↦ ℝ).comp h2).subtype_mk _

theorem sphereMul_unit (x : EuclSphere 7) : sphereMul (x, unit) = x :=
  Subtype.ext (congrArg (WithLp.toLp 2) (octonionMul_one x.val.ofLp))

theorem unit_sphereMul (x : EuclSphere 7) : sphereMul (unit, x) = x :=
  Subtype.ext (congrArg (WithLp.toLp 2) (one_octonionMul x.val.ofLp))

/-- The seven-sphere is an H-space. -/
theorem admitsHSpaceStructure : AdmitsHSpaceStructure (EuclSphere 7) := by
  let m : C(EuclSphere 7 × EuclSphere 7, EuclSphere 7) := ⟨sphereMul, continuous_sphereMul⟩
  have h1 : (m.comp <| (ContinuousMap.const (EuclSphere 7) unit).prodMk <|
      ContinuousMap.id (EuclSphere 7)) = ContinuousMap.id (EuclSphere 7) :=
    ContinuousMap.ext unit_sphereMul
  have h2 : (m.comp <| (ContinuousMap.id (EuclSphere 7)).prodMk <|
      ContinuousMap.const (EuclSphere 7) unit) = ContinuousMap.id (EuclSphere 7) :=
    ContinuousMap.ext sphereMul_unit
  refine ⟨⟨{ hmul := m, e := unit, hmul_e_e := unit_sphereMul unit, eHmul := ?_, hmulE := ?_ }⟩⟩
  · rw [h1]
    exact ContinuousMap.HomotopyRel.refl _ _
  · rw [h2]
    exact ContinuousMap.HomotopyRel.refl _ _

/-- Spheres are homogeneous. -/
theorem sphere_homogeneous (n : ℕ) : HomogeneousSpace (EuclSphere n) := by
  refine ⟨fun x y ↦ ?_⟩
  let R := (Submodule.span ℝ {x.val - y.val})ᗮ.reflection
  have hR : R x.val = y.val := Submodule.reflection_sub (by
    rw [mem_sphere_zero_iff_norm.1 x.property, mem_sphere_zero_iff_norm.1 y.property])
  refine ⟨R.toHomeomorph.subtype fun z ↦ ?_, Subtype.ext hR⟩
  rw [mem_sphere_zero_iff_norm, mem_sphere_zero_iff_norm]
  exact (iff_of_eq (congrArg (· = 1) (R.norm_map z))).symm

end TopologyByExample.OpenProblems.Resolved.SevenSphere
