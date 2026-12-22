/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignProduct
public import TopologyByExample.Theorems.TwoPoleEuler
import all TopologyByExample.Operators.TwoPoleTransfers
import TopologyByExample.Theorems.ProjectionNegative
import TopologyByExample.Theorems.EulerCorrection
import TopologyByExample.Theorems.SparseTwin031
import Mathlib.Topology.Instances.Shrink

/-!
# Products with a finite model of the three-sphere

Adjoining two poles to the nonzero sign triples gives a finite space covered by
two contractible open sets that meet in the sign triples. This is one more step of
the Mayer–Vietoris argument for spheres, so a product with this space adds a copy
of the homology of the other factor shifted up by three degrees.

The Euler characteristic needs less. Additivity over the same covers shows that it
vanishes on every product with a space of finite total rational homology, with no
connectedness assumption.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ThreeSphere

open CWComplexes IndependentProjection
open SignTriples (Sheet)

universe u

/-- The two-pole extension of the nonzero sign triples, a finite space with the
homology of the three-sphere. -/
abbrev Model := TwoPoleExtension Sheet

/-- The 26 triples and the two poles are finitely many points. -/
instance finite : Finite Model := TwoPoleExtension.finite_iff.mpr inferInstance

/-- The two-pole extension of a T₀ space is T₀. -/
instance t0 : T0Space Model := TwoPoleExtension.t0Space_iff.mpr inferInstance

section Euler

variable {X : Type u} [TopologicalSpace X]

private theorem euler_contractible {A : Type} [TopologicalSpace A] [ContractibleSpace A] {z : ℤ}
    (h : HasEulerOver ℚ X z) : HasEulerOver ℚ (X × A) z := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv_unit A
  exact .of_equiv (homotopyEquivSingularHomologyEquiv ℚ
    (((ContinuousMap.HomotopyEquiv.refl X).prodCongr e).trans
      (Homeomorph.prodPUnit X).toHomotopyEquiv)) h

/-- Two contractible open sets contribute the Euler characteristic of the other factor
twice, less the contribution of their intersection. -/
private theorem euler_cover {A : Type} [TopologicalSpace A] {U V : Set A} (hu : IsOpen U)
    (hv : IsOpen V) (hc : U ∪ V = univ) [ContractibleSpace U] [ContractibleSpace V] {z w : ℤ}
    (h : HasEulerOver ℚ X z) (hi : HasEulerOver ℚ (X × (U ∩ V : Set A)) w) :
    HasEulerOver ℚ (X × A) (z + z - w) := by
  let e (S : Set A) : (Prod.snd ⁻¹' S : Set (X × A)) ≃ₜ X × S :=
    { toFun := fun p ↦ (p.val.1, ⟨p.val.2, p.property⟩)
      invFun := fun p ↦ ⟨(p.1, p.2.val), p.2.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact .union (hu.preimage continuous_snd) (hv.preimage continuous_snd)
    (by rw [← preimage_union, hc, preimage_univ])
    (.of_homeomorph (e U) (euler_contractible h)) (.of_homeomorph (e V) (euler_contractible h))
    (.of_homeomorph (e (U ∩ V)) hi)

/-- The product with the three-sphere model has Euler characteristic zero whenever the other
factor has an Euler characteristic at all. -/
theorem euler_model {z : ℤ} (h : HasEulerOver ℚ X z) : HasEulerOver ℚ (X × Model) 0 := by
  have := SignTriples.Face.contractible_cap false
  have := SignTriples.Face.contractible_cap true
  have := SignTriples.Face.contractible_strip false
  have := SignTriples.Face.contractible_strip true
  have := TwoPoleExtension.contractible_patchSet (X := Sheet) false
  have := TwoPoleExtension.contractible_patchSet (X := Sheet) true
  have h₀ : HasEulerOver ℚ (X × Bool) (z + z) := by
    have hs : IndependentProjection.HasEuler (X ⊕ X) (z + z) :=
      (hasEuler_iff_over_rat.mpr h).sum (hasEuler_iff_over_rat.mpr h)
    exact .of_homeomorph
      (((Homeomorph.refl X).prodCongr
          Equiv.boolEquivPUnitSumPUnit.{0, 0}.toHomeomorphOfDiscrete).trans
        (Homeomorph.prodSumDistrib.trans
          ((Homeomorph.prodPUnit X).sumCongr (Homeomorph.prodPUnit X))))
      (hasEuler_iff_over_rat.mp hs)
  let core := SignTriples.Face.coreEquiv.trans euclSphereZeroHomeomorphBool.toHomotopyEquiv
  have h₁ := euler_cover (SignTriples.Face.open_strip false) (SignTriples.Face.open_strip true)
    SignTriples.Face.strip_cover h
    (.of_equiv (homotopyEquivSingularHomologyEquiv ℚ
      ((ContinuousMap.HomotopyEquiv.refl X).prodCongr core)) h₀)
  have h₂ := euler_cover (SignTriples.Face.open_cap false) (SignTriples.Face.open_cap true)
    SignTriples.Face.cap_cover h h₁
  have h₃ := euler_cover (TwoPoleExtension.isOpen_patchSet (X := Sheet) false)
    (TwoPoleExtension.isOpen_patchSet true) TwoPoleExtension.patchSet_cover h
    (.of_homeomorph ((Homeomorph.refl X).prodCongr (TwoPoleExtension.overlapHomeo Sheet)) h₂)
  have hz : z + z - (z + z - (z + z - (z + z))) = 0 := by ring
  exact hz ▸ h₃

/-- A factor of the homotopy type of the three-sphere model makes the Euler characteristic
vanish as soon as the other factor has finite total rational homology. -/
theorem prod_euler {Y : Type u} [TopologicalSpace Y]
    (hy : Nonempty (ContinuousMap.HomotopyEquiv Y Model)) (h : FiniteRationalHomology X) :
    EulerCharacteristicZeroSpace (X × Y) := by
  obtain ⟨z, hz⟩ := exists_hasEuler_iff.mpr h
  exact hasEuler_zero_iff.mp (hasEuler_iff_over_rat.mpr
    (.of_equiv (homotopyEquivSingularHomologyEquiv ℚ
      ((ContinuousMap.HomotopyEquiv.refl X).prodCongr hy.some))
      (euler_model (hasEuler_iff_over_rat.mp hz))))

/-- Each of the three hypotheses gives finite total rational homology. -/
theorem prod_eulerZero {Y : Type u} [TopologicalSpace Y]
    (hy : Nonempty (ContinuousMap.HomotopyEquiv Y Model)) :
    (FinitelyGeneratedHomologySpace X → EulerCharacteristicZeroSpace (X × Y)) ∧
    (EulerCharacteristicZeroSpace X → EulerCharacteristicZeroSpace (X × Y)) ∧
    (RationallyAcyclicSpace X → EulerCharacteristicZeroSpace (X × Y)) :=
  ⟨fun h ↦ prod_euler hy (finiteRationalHomology_of_fg h),
    fun h ↦ prod_euler hy (exists_hasEuler_iff.mp ⟨0, hasEuler_zero_iff.mpr h⟩),
    fun _ ↦ prod_euler hy (exists_hasEuler_iff.mp ⟨1, hasEuler_iff_over_rat.mpr .of_acyclic⟩)⟩

end Euler

section Homology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace X]

/-- The two contractible patches meet in a path connected space. -/
theorem simplyConnected : SimplyConnectedSpace Model := by
  have := SignTriples.simplyConnected
  exact TwoPoleExtension.simplyConnectedSpace_iff_pathConnectedSpace.mpr inferInstance

/-- The homology of the model is a shifted copy of that of the sign triples. -/
theorem torsionFree : TorsionFreeHomologySpace Model := by
  have := SignTriples.sheet_torsionFree
  exact TwoPoleExtension.torsionFreeHomologySpace

/-- The two nonzero Betti numbers lie in degrees zero and three. -/
theorem eulerZero : EulerCharacteristicZeroSpace Model := by
  have := contractible_acyclic (X := PUnit.{1})
  have := acyclic_rationallyAcyclic (X := PUnit.{1})
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff (Homeomorph.punitProd Model)).mp
    ((prod_eulerZero ⟨.refl _⟩).2.2 inferInstance)

/-- The homology of the product splits into two copies of the homology of the other
factor, with one copy shifted up by three degrees. -/
theorem splitting (R : Type) [CommRing R] (n : ℕ) :
    SphereProd.ModelSplitting R X Model 3 n := by
  have := simplyConnected
  have := TwoPoleExtension.contractible_patchSet (X := Sheet) false
  have := TwoPoleExtension.contractible_patchSet (X := Sheet) true
  exact SphereProd.of_cover R X (TwoPoleExtension.isOpen_patchSet false)
    (TwoPoleExtension.isOpen_patchSet true) TwoPoleExtension.patchSet_cover
    (TwoPoleExtension.overlapHomeo Sheet).toHomotopyEquiv 2 (SignTriples.splitting R) n

variable (hy : Nonempty (ContinuousMap.HomotopyEquiv Y Model))

include hy

private theorem compare (n : ℕ) :
    Nonempty (SingularHomology ℤ (EuclSphere 3 × X) n ≃ₗ[ℤ] SingularHomology ℤ (X × Y) n) := by
  obtain ⟨a, _⟩ := SphereProd.splitting ℤ X 3 n
  obtain ⟨b, _⟩ := splitting (X := X) ℤ n
  let f := (Homeomorph.prodComm X Y).toHomotopyEquiv.trans (homotopyEquivProdRight hy.some)
  exact ⟨(a.symm.trans b).trans (homotopyEquivSingularHomologyEquiv ℤ f.symm n)⟩

/-- A factor of the homotopy type of the three-sphere model preserves torsion-free homology. -/
theorem prod_torsionFree [TorsionFreeHomologySpace X] : TorsionFreeHomologySpace (X × Y) := by
  refine ⟨fun n a k hk ha ↦ ?_⟩
  obtain ⟨f⟩ := compare (X := X) hy n
  apply f.symm.injective
  rw [map_zero]
  exact (SphereProd.torsionFree X 3).out n _ k hk (by rw [← map_nsmul, ha, map_zero])

/-- A factor of the homotopy type of the three-sphere model preserves finite generation. -/
theorem prod_fg [h : FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedHomologySpace (X × Y) := by
  obtain ⟨N, hb⟩ := h.bounded
  refine ⟨⟨N + 3, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨f⟩ := compare (X := X) hy n
    have := SphereProductHomology.sphere_bounded hb 3 n hn
    exact f.symm.toEquiv.subsingleton
  · obtain ⟨f⟩ := compare (X := X) hy n
    have := SphereProductHomology.sphere_finite h.fg 3 n
    exact Module.Finite.equiv f

end Homology

/-- Transport the integral calculation along homeomorphisms to small carriers. -/
theorem prod_properties {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [Finite Y] (hx : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
    (hy : Nonempty (ContinuousMap.HomotopyEquiv Y Model)) :
    (TorsionFreeHomologySpace X → TorsionFreeHomologySpace (X × Y)) ∧
    (FinitelyGeneratedHomologySpace X → FinitelyGeneratedHomologySpace (X × Y)) := by
  have : Small.{0} X := by
    have h : Nonempty (X ↪ Set (Set ℕ)) := Cardinal.lift_mk_le'.mp (by
      simpa only [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.lift_power,
        Cardinal.lift_two, Cardinal.lift_aleph0, Cardinal.lift_uzero,
        Cardinal.two_power_aleph0, Cardinal.lift_continuum] using hx)
    exact small_of_injective h.some.injective
  let e : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  let f : Y ≃ₜ Shrink.{0} Y := Shrink.homeomorph.{0} Y
  have := e.surjective.pathConnectedSpace e.continuous
  have hs : Nonempty (ContinuousMap.HomotopyEquiv (Shrink.{0} Y) Model) :=
    ⟨f.symm.toHomotopyEquiv.trans hy.some⟩
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have := (Homeomorph.torsionFreeHomologySpace_iff e).mp h
    exact (Homeomorph.torsionFreeHomologySpace_iff (e.prodCongr f)).mpr (prod_torsionFree hs)
  · have := (Homeomorph.finitelyGeneratedHomologySpace_iff e).mp h
    exact (Homeomorph.finitelyGeneratedHomologySpace_iff (e.prodCongr f)).mpr (prod_fg hs)

end TopologyByExample.ThreeSphere
