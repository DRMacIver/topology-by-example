/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldBase
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.RingTheory.Localization.Module

/-!
# The integral image in rational homology

Extension of coefficients is natural and a positive multiple of each rational
class comes from an integral class. In a nonzero degree group with finitely
generated integral homology a scalar induced by a self-map is therefore an
integer. In particular a homotopy equivalence acts by a sign in rank one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.CWComplexes

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Change coefficients from the integers to the rationals in positive degree. -/
def rationalizeHomology (X : Type u) [TopologicalSpace X] (n : ℕ) :
    SingularHomology ℤ X (n + 1) →ₗ[ℤ] SingularHomology ℚ X (n + 1) :=
  ((singularHomologySuccEquivConcrete ℚ X n).symm.toLinearMap.restrictScalars ℤ).comp
    ((castHomology X n).comp (singularHomologySuccEquivConcrete ℤ X n).toLinearMap)

private theorem cast_map (f : C(X, Y)) (n : ℕ) (z : ConcreteChain ℤ X n) :
    castChainIntToRat n (concreteMapChain ℤ f n z) =
      concreteMapChain ℚ f n (castChainIntToRat n z) := by
  refine Finsupp.induction_linear z (by simp) (fun u v hu hv ↦ by simp [hu, hv]) ?_
  intro s a
  rw [concreteMapChain_single, castChainIntToRat_single, castChainIntToRat_single,
    concreteMapChain_single]

/-- Extension of coefficients commutes with the map induced on homology. -/
theorem rationalizeHomology_natural (f : C(X, Y)) (n : ℕ)
    (z : SingularHomology ℤ X (n + 1)) :
    rationalizeHomology Y n (singularHomologyMap ℤ f (n + 1) z) =
      singularHomologyMap ℚ f (n + 1) (rationalizeHomology X n z) := by
  obtain ⟨a, rfl⟩ := (singularHomologySuccEquivConcrete ℤ X n).symm.surjective z
  obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ a
  apply (singularHomologySuccEquivConcrete ℚ Y n).injective
  simp only [rationalizeHomology, LinearMap.comp_apply, LinearMap.restrictScalars_apply,
    LinearEquiv.coe_toLinearMap, LinearEquiv.apply_symm_apply,
    CWManifolds.singularHomologySuccEquivConcrete_map]
  change Submodule.Quotient.mk (castCycle Y n _) =
    singularHomologySuccEquivConcrete ℚ Y n (singularHomologyMap ℚ f (n + 1)
      ((singularHomologySuccEquivConcrete ℚ X n).symm (Submodule.Quotient.mk (castCycle X n a))))
  rw [CWManifolds.singularHomologySuccEquivConcrete_map]
  exact congrArg Submodule.Quotient.mk (Subtype.ext (cast_map f (n + 1) a.val))

/-- Every rational homology class has a positive integral multiple coming from an
integral homology class. -/
theorem exists_integral_multiple (n : ℕ) (z : SingularHomology ℚ X (n + 1)) :
    ∃ m : ℤ, 0 < m ∧ m • z ∈ LinearMap.range (rationalizeHomology X n) := by
  have := localization X n
  let e := singularHomologySuccEquivConcrete ℚ X n
  obtain ⟨⟨a, m⟩, h⟩ := IsLocalizedModule.surj (Submonoid.pos ℤ) (castHomology X n) (e z)
  refine ⟨m, m.property, (singularHomologySuccEquivConcrete ℤ X n).symm a, ?_⟩
  apply e.injective
  rw [map_zsmul]
  simp only [rationalizeHomology, LinearMap.comp_apply, LinearMap.restrictScalars_apply,
    LinearEquiv.coe_toLinearMap, LinearEquiv.apply_symm_apply, e]
  exact h.symm

/-- A scalar preserving the integral image is integral. Finite generation is
needed only in the degree under consideration. -/
theorem integral_of_homology_scalar (f : C(X, X)) (n : ℕ)
    [Module.Finite ℤ (SingularHomology ℤ X (n + 1))]
    [Nontrivial (SingularHomology ℚ X (n + 1))] {r : ℚ}
    (hr : (singularHomologyMap ℚ f (n + 1)).hom = r • LinearMap.id) :
    ∃ m : ℤ, (m : ℚ) = r := by
  let L := LinearMap.range (rationalizeHomology X n)
  have hL : L ≠ ⊥ := by
    obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology ℚ X (n + 1))
    obtain ⟨m, hm, h⟩ := exists_integral_multiple n z
    intro he
    have hv : m • z = 0 := (Submodule.mem_bot ℤ).mp (he ▸ (show m • z ∈ L from h))
    rw [← Int.cast_smul_eq_zsmul ℚ] at hv
    exact smul_ne_zero (Int.cast_ne_zero.mpr hm.ne') hz hv
  have h : IsIntegral ℤ r := by
    apply isIntegral_of_smul_mem_submodule L hL (Submodule.fg_range _)
    rintro _ ⟨z, rfl⟩
    refine ⟨singularHomologyMap ℤ f (n + 1) z, ?_⟩
    rw [rationalizeHomology_natural]
    exact LinearMap.congr_fun hr _
  obtain ⟨m, hm⟩ := IsIntegrallyClosed.isIntegral_iff.mp h
  exact ⟨m, hm⟩

/-- A self-map admitting a homotopy left inverse acts by a sign on any
one-dimensional positive-degree rational homology group whose integral
counterpart is finitely generated. -/
theorem homology_eq_id_or_neg_id (f g : C(X, X))
    (h : (g.comp f).Homotopic (ContinuousMap.id X)) (n : ℕ)
    [Module.Finite ℤ (SingularHomology ℤ X (n + 1))]
    (hd : Module.finrank ℚ (SingularHomology ℚ X (n + 1)) = 1) :
    (singularHomologyMap ℚ f (n + 1)).hom = LinearMap.id ∨
      (singularHomologyMap ℚ f (n + 1)).hom = -LinearMap.id := by
  have := Module.nontrivial_of_finrank_pos (zero_lt_one.trans_eq hd.symm)
  obtain ⟨r, hr, -⟩ := LinearMap.existsUnique_eq_smul_id_of_finrank_eq_one hd
    (singularHomologyMap ℚ f (n + 1)).hom
  obtain ⟨s, hs, -⟩ := LinearMap.existsUnique_eq_smul_id_of_finrank_eq_one hd
    (singularHomologyMap ℚ g (n + 1)).hom
  obtain ⟨a, rfl⟩ := integral_of_homology_scalar f n hr
  obtain ⟨b, rfl⟩ := integral_of_homology_scalar g n hs
  obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology ℚ X (n + 1))
  have he : (b : ℚ) * (a : ℚ) = 1 := by
    apply smul_left_injective ℚ hz
    change ((b : ℚ) * (a : ℚ)) • z = (1 : ℚ) • z
    rw [one_smul, mul_smul]
    have hk := singularHomologyMap_congr_homotopic ℚ h (n + 1)
    rw [singularHomologyMap_comp, singularHomologyMap_id] at hk
    have hv : (singularHomologyMap ℚ g (n + 1)).hom
        ((singularHomologyMap ℚ f (n + 1)).hom z) = z :=
      congrArg (fun u ↦ u.hom z) hk
    rwa [hr, hs, LinearMap.smul_apply, LinearMap.smul_apply,
      LinearMap.id_apply, LinearMap.id_apply] at hv
  have hab : b * a = 1 := by exact_mod_cast he
  rcases Int.mul_eq_one_iff_eq_one_or_neg_one.mp hab with ⟨-, rfl⟩ | ⟨-, rfl⟩
  · exact Or.inl (by simpa using hr)
  exact Or.inr (by simpa using hr)

end TopologyByExample.CWComplexes
