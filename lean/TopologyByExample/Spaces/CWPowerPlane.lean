/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Theorems.Consolidated.ComplexPlane
public import TopologyByExample.Spaces.CWPowerBase

/-!
# Symmetric multiplication and homology of the complex projective plane

Multiplication of linear forms is symmetric. Holding one factor at the form
with coefficients $(0,1)$ gives the line at infinity. Its inclusion preserves
second homology over every commutative coefficient ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWPower

open ComplexPlane CWComplexes

/-- The projective line has trivial first homology. -/
public theorem line_h1 (R : Type) [CommRing R] : Subsingleton (SingularHomology R Line 1) := by
  obtain ⟨e⟩ := line_sphere
  have := singularHomology_euclSphere_subsingleton R 2 (by decide) 1 (by decide) (by decide)
  exact (Homeomorph.singularHomologyEquiv R e 1).toEquiv.subsingleton

/-- The positive-degree homology of the projective plane, with the map of the line. -/
public theorem plane_coefficients (R : Type) [CommRing R] :
    Function.Bijective (singularHomologyMap R incl 2) ∧
      Nonempty (SingularHomology R Plane 2 ≃ₗ[R] R) ∧
      Nonempty (SingularHomology R Plane 4 ≃ₗ[R] R) ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology R Plane n) := by
  have := plane_t2
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  obtain ⟨hi, h⟩ := attach_coefficients R a g
  refine ⟨?_, h⟩
  have he : incl = (mvInclUToX A).comp lineEquiv.toContinuousMap := by
    ext x
    rfl
  rw [he, singularHomologyMap_comp]
  exact hi.comp (homotopyEquivSingularHomologyEquiv R lineEquiv.toHomotopyEquiv 2).bijective

/-- The two positive Betti numbers of the projective plane over any field. -/
public theorem plane_ranks (R : Type) [Field R] :
    Module.finrank R (SingularHomology R Plane 2) = 1 ∧
      Module.finrank R (SingularHomology R Plane 4) = 1 ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology R Plane n) := by
  obtain ⟨_, ⟨e⟩, ⟨f⟩, h⟩ := plane_coefficients R
  exact ⟨e.finrank_eq.trans (Module.finrank_self R), f.finrank_eq.trans (Module.finrank_self R), h⟩

open Projectivization

private theorem multiply_swap (x y : Line) : multiply (x, y) = multiply (y, x) := by
  apply (mk_eq_mk_iff' ℂ _ _ _ _).mpr
  refine ⟨1, ?_⟩
  rw [one_smul]
  funext i
  fin_cases i <;> simp [coeffs, mul_comm, add_comm]

/-- A symmetric map from the square of the line which is surjective on second homology
along a coordinate axis. -/
public theorem plane_product :
    ∃ (μ : C(Line × Line, Plane)) (o : Line), (∀ x y, μ (x, y) = μ (y, x)) ∧
      Function.Surjective (singularHomologyMap F
        (μ.comp (⟨fun x ↦ (x, o), by fun_prop⟩ : C(Line, Line × Line))) 2) := by
  let w : Fin 2 → ℂ := ![0, 1]
  have hw : w ≠ 0 := fun h ↦ one_ne_zero (α := ℂ) (congrFun h 1)
  let o := mk ℂ w hw
  let μ : C(Line × Line, Plane) := ⟨multiply, continuous_multiply⟩
  refine ⟨μ, o, multiply_swap, ?_⟩
  have axis : μ.comp (⟨fun x ↦ (x, o), by fun_prop⟩ : C(Line, Line × Line)) = incl := by
    ext x
    induction x using Projectivization.ind with
    | h v hv =>
      change multiply (mk ℂ v hv, mk ℂ w hw) =
        Projectivization.map insertZero insertZero_injective (mk ℂ v hv)
      rw [multiply_mk, map_mk, mk_eq_mk_iff']
      refine ⟨1, ?_⟩
      simp [coeffs, w, insertZero]
  rw [axis]
  exact (plane_coefficients F).1.surjective

end TopologyByExample.CWPower
