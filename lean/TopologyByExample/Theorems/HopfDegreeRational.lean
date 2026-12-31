/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IntegralBettiAction

/-!
# Passing from rational to integral degree

For a sphere, the rationalization map sends some integral class to a
nonzero rational class. Since its source is infinite cyclic and its target
torsion-free, this suffices for injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- In a positive degree where integral homology is infinite cyclic and
rational homology is nontrivial, rationalization is injective. -/
theorem rationalizeHomology_injective_of_cyclic (n : ℕ)
    (e : SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] ℤ)
    [Nontrivial (SingularHomology ℚ X (n + 1))] :
    Function.Injective (rationalizeHomology X n) := by
  let j := rationalizeHomology X n
  obtain ⟨u, hu⟩ := exists_ne (0 : SingularHomology ℚ X (n + 1))
  obtain ⟨m, hm, w, hw⟩ := exists_integral_multiple n u
  have hne : j w ≠ 0 := by
    rw [show j w = m • u from hw, ← Int.cast_smul_eq_zsmul ℚ]
    exact smul_ne_zero (Int.cast_ne_zero.mpr hm.ne') hu
  intro x y hxy
  have cross (z : SingularHomology ℤ X (n + 1)) : e z • j w = e w • j z := by
    rw [← map_zsmul, ← map_zsmul]
    apply congrArg j
    apply e.injective
    rw [map_zsmul, map_zsmul, smul_eq_mul, smul_eq_mul, mul_comm]
  have h : e x • j w = e y • j w :=
    (cross x).trans ((congrArg (e w • ·) hxy).trans (cross y).symm)
  rw [← Int.cast_smul_eq_zsmul ℚ, ← Int.cast_smul_eq_zsmul ℚ] at h
  exact e.injective (Int.cast_injective (α := ℚ) (smul_left_injective ℚ hne h))

/-- For maps into a sphere the vanishing of the top rational homology map
implies the vanishing of the integral one. -/
theorem euclSphere_integral_degree_zero {Y : Type} [TopologicalSpace Y] {n : ℕ}
    (hn : 1 ≤ n) (f : C(Y, EuclSphere n)) (h : singularHomologyMap ℚ f n = 0) :
    singularHomologyMap ℤ f n = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have : Nontrivial (SingularHomology ℚ (EuclSphere (m + 1)) (m + 1)) :=
    (singularHomologyEuclSphereTopEquiv ℚ (m + 1) hn).surjective.nontrivial
  apply ModuleCat.hom_ext
  refine LinearMap.ext fun z ↦ ?_
  change singularHomologyMap ℤ f (m + 1) z = 0
  apply rationalizeHomology_injective_of_cyclic m (singularHomologyEuclSphereTopEquiv ℤ _ hn)
  rw [rationalizeHomology_natural, map_zero, h]
  rfl

end TopologyByExample.CWComplexes
