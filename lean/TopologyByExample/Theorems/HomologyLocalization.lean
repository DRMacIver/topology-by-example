/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.Consolidated.CWFirstHomology
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Module

/-!
# Rational homology as a localization of integral homology

Clearing denominators of cycles and bounding chains identifies positive-degree
rational homology with the localization of integral homology at the positive
integers. In particular, isomorphic integral homology groups give isomorphic
rational homology groups without any finite generation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes

variable (X : Type*) [TopologicalSpace X] (n : ℕ)

private def castCycle : concreteZSucc ℤ X n →ₗ[ℤ] concreteZSucc ℚ X n :=
  ((castChainIntToRat (n + 1)).comp (concreteZSucc ℤ X n).subtype).codRestrict
    ((concreteZSucc ℚ X n).restrictScalars ℤ) fun a ↦ LinearMap.mem_ker.mpr (by
      rw [LinearMap.comp_apply, Submodule.subtype_apply, concreteBoundary_castChainIntToRat,
        LinearMap.mem_ker.mp a.property, map_zero])

private def castHomology : ConcreteHSucc ℤ X n →ₗ[ℤ] ConcreteHSucc ℚ X n :=
  (concreteBSucc ℤ X n).liftQ
    (((concreteBSucc ℚ X n).mkQ.restrictScalars ℤ).comp (castCycle X n)) fun _ hz ↦ by
      obtain ⟨c, rfl⟩ := hz
      apply LinearMap.mem_ker.mpr
      apply Submodule.Quotient.mk_eq_zero _ |>.mpr
      exact ⟨castChainIntToRat (n + 2) c,
        Subtype.ext (concreteBoundary_castChainIntToRat _ c)⟩

private theorem localization : IsLocalizedModule (Submonoid.pos ℤ) (castHomology X n) where
  map_units s := by
    rw [Module.End.isUnit_iff]
    change Function.Bijective fun x : ConcreteHSucc ℚ X n ↦ (s : ℤ) • x
    simpa only [algebraMap_smul] using
      (IsLocalization.map_units ℚ s).smul_bijective (β := ConcreteHSucc ℚ X n)
  surj y := by
    obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    obtain ⟨k, hk, w, hw⟩ := CWFirstHomology.integral_multiple (n + 1) z.val
    have hw' : w ∈ concreteZSucc ℤ X n := by
      apply LinearMap.mem_ker.mpr
      apply castChainIntToRat_injective n
      rw [← concreteBoundary_castChainIntToRat, hw, map_nsmul, LinearMap.mem_ker.mp z.property,
        smul_zero, map_zero]
    let a : concreteZSucc ℤ X n := ⟨w, hw'⟩
    refine ⟨⟨Submodule.Quotient.mk a, ⟨k, show (0 : ℤ) < k by omega⟩⟩, ?_⟩
    change (k : ℤ) • (Submodule.Quotient.mk z : ConcreteHSucc ℚ X n) =
      Submodule.Quotient.mk (castCycle X n a)
    rw [natCast_zsmul, ← Submodule.Quotient.mk_smul]
    exact congrArg Submodule.Quotient.mk (Subtype.ext hw.symm)
  exists_of_eq := by
    intro x y h
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ x
    obtain ⟨b, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    change (Submodule.Quotient.mk (castCycle X n a) : ConcreteHSucc ℚ X n) =
      Submodule.Quotient.mk (castCycle X n b) at h
    rw [concreteHSucc_mk_eq_iff] at h
    obtain ⟨k, hk, hc⟩ := exists_pos_nsmul_mem_range_boundary_of_rat n (a.val - b.val)
      (by rw [map_sub]; exact h)
    refine ⟨⟨k, show (0 : ℤ) < k by omega⟩, ?_⟩
    simp only [Submonoid.smul_def, natCast_zsmul, ← Submodule.Quotient.mk_smul,
      concreteHSucc_mk_eq_iff]
    rw [smul_sub] at hc
    exact hc

variable {X} {Y : Type*} [TopologicalSpace Y]

/-- An isomorphism of positive-degree integral homology groups induces an isomorphism
of rational homology groups in that degree. -/
def rationalHomologyEquivOfIntegral
    (e : SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] SingularHomology ℤ Y (n + 1)) :
    SingularHomology ℚ X (n + 1) ≃ₗ[ℚ] SingularHomology ℚ Y (n + 1) := by
  let i := ((singularHomologySuccEquivConcrete ℤ X n).symm.trans e).trans
    (singularHomologySuccEquivConcrete ℤ Y n)
  have := localization X n
  have := localization Y n
  let j := IsLocalizedModule.mapEquiv (Submonoid.pos ℤ) (castHomology X n)
    (castHomology Y n) ℚ i
  exact ((singularHomologySuccEquivConcrete ℚ X n).trans j).trans
    (singularHomologySuccEquivConcrete ℚ Y n).symm

end TopologyByExample.CWComplexes
