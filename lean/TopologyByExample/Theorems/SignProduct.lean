/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignDecomposition
public import TopologyByExample.Theorems.SphereProductHomology
import TopologyByExample.Theorems.ProjectionNegative
import Mathlib.Topology.Instances.Shrink
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Products with the nonzero sign triples

The two covers of the sign space and its band give the same Mayer–Vietoris
splittings as the punctured spheres. This comparison works with an arbitrary
path connected second factor and any commutative coefficient ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SignTriples

open CWComplexes Face IndependentProjection

section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace X]

/-- The homology of the product splits into two copies of the homology of the
other factor, with one copy shifted up by two degrees. -/
theorem splitting (R : Type) [CommRing R] (n : ℕ) :
    SphereProd.ModelSplitting R X Sheet 2 n := by
  have := simplyConnected
  have := Face.contractible_cap false
  have := Face.contractible_cap true
  have := Face.band_pc
  have := Face.contractible_strip false
  have := Face.contractible_strip true
  exact SphereProd.of_cover R X (Face.open_cap false) (Face.open_cap true) cap_cover
    (ContinuousMap.HomotopyEquiv.refl Face.Band) 1
    (SphereProd.of_cover R X (Face.open_strip false) (Face.open_strip true) strip_cover
      coreEquiv 0 (SphereProd.splitting R X 0)) n

variable (hy : Nonempty (ContinuousMap.HomotopyEquiv Y Sheet))

include hy

private theorem compare (R : Type) [CommRing R] (n : ℕ) :
    Nonempty (SingularHomology R (EuclSphere 2 × X) n ≃ₗ[R] SingularHomology R (X × Y) n) := by
  obtain ⟨e⟩ := hy
  obtain ⟨a, _⟩ := SphereProd.splitting R X 2 n
  obtain ⟨b, _⟩ := splitting (X := X) R n
  let f := (Homeomorph.prodComm X Y).toHomotopyEquiv.trans (homotopyEquivProdRight e)
  exact ⟨(a.symm.trans b).trans (homotopyEquivSingularHomologyEquiv R f.symm n)⟩

/-- A factor of the homotopy type of the sign space preserves torsion-free homology. -/
theorem prod_torsionFree [TorsionFreeHomologySpace X] : TorsionFreeHomologySpace (X × Y) := by
  refine ⟨fun n a k hk ha ↦ ?_⟩
  obtain ⟨f⟩ := compare (X := X) hy ℤ n
  apply f.symm.injective
  rw [map_zero]
  exact (SphereProd.torsionFree X 2).out n _ k hk (by rw [← map_nsmul, ha, map_zero])

/-- A factor of the homotopy type of the sign space preserves finite generation. -/
theorem prod_fg [h : FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedHomologySpace (X × Y) := by
  obtain ⟨N, hb⟩ := h.bounded
  refine ⟨⟨N + 2, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨f⟩ := compare (X := X) hy ℤ n
    have := SphereProductHomology.sphere_bounded hb 2 n hn
    exact f.symm.toEquiv.subsingleton
  · obtain ⟨f⟩ := compare (X := X) hy ℤ n
    have := SphereProductHomology.sphere_finite h.fg 2 n
    exact Module.Finite.equiv f

/-- Vanishing of the Euler characteristic passes to the product, without any
finite generation assumption on integral homology. -/
theorem prod_euler [h : EulerCharacteristicZeroSpace X] :
    EulerCharacteristicZeroSpace (X × Y) := by
  have s := SphereProductHomology.hasEuler (hasEuler_iff_over_rat.mp (hasEuler_zero_iff.mpr h))
    (Homeomorph.refl (EuclSphere 2))
  have h₀ : EulerCharacteristicZeroSpace (EuclSphere 2 × X) :=
    (Homeomorph.eulerCharacteristicZeroSpace_iff (Homeomorph.prodComm _ _)).mp
      (s.zero_iff.mpr (mul_zero _))
  obtain ⟨N, hb, hf, he⟩ := h₀.out
  let f := fun n ↦ (compare (X := X) hy ℚ n).some
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hb n hn
    exact (f n).symm.toEquiv.subsingleton
  · have := hf n
    exact Module.Finite.equiv (f n)
  · simpa only [fun n ↦ (f n).finrank_eq] using he

end

/-- Transport the product calculation along homeomorphisms to small carriers. -/
theorem prod_properties {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [Finite Y] (hx : Cardinal.mk X ≤ 2 ^ Cardinal.continuum)
    (hy : Nonempty (ContinuousMap.HomotopyEquiv Y Sheet)) :
    (TorsionFreeHomologySpace X → TorsionFreeHomologySpace (X × Y)) ∧
    (FinitelyGeneratedHomologySpace X → FinitelyGeneratedHomologySpace (X × Y)) ∧
    (EulerCharacteristicZeroSpace X → EulerCharacteristicZeroSpace (X × Y)) := by
  have : Small.{0} X := by
    have h : Nonempty (X ↪ Set (Set ℕ)) := Cardinal.lift_mk_le'.mp (by
      simpa only [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.lift_power,
        Cardinal.lift_two, Cardinal.lift_aleph0, Cardinal.lift_uzero,
        Cardinal.two_power_aleph0, Cardinal.lift_continuum] using hx)
    exact small_of_injective h.some.injective
  let e : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  let f : Y ≃ₜ Shrink.{0} Y := Shrink.homeomorph.{0} Y
  have := e.surjective.pathConnectedSpace e.continuous
  have hs : Nonempty (ContinuousMap.HomotopyEquiv (Shrink.{0} Y) Sheet) :=
    ⟨f.symm.toHomotopyEquiv.trans hy.some⟩
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have := (Homeomorph.torsionFreeHomologySpace_iff e).mp h
    exact (Homeomorph.torsionFreeHomologySpace_iff (e.prodCongr f)).mpr (prod_torsionFree hs)
  · have := (Homeomorph.finitelyGeneratedHomologySpace_iff e).mp h
    exact (Homeomorph.finitelyGeneratedHomologySpace_iff (e.prodCongr f)).mpr (prod_fg hs)
  · have := (Homeomorph.eulerCharacteristicZeroSpace_iff e).mp h
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff (e.prodCongr f)).mpr (prod_euler hs)

end TopologyByExample.SignTriples
