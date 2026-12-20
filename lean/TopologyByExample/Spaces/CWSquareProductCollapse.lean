/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareBase
public import TopologyByExample.Spaces.CWAcyclicCollapse

/-!
# A homology equivalence from the Higman double to a finite two-sphere

Collapse the two Higman ends to the poles, preserving the equatorial circle.
The inverse image of every principal open is acyclic. This is still true
after taking a product with the identity on a finite order. Consequently
both maps induce isomorphisms on integral and rational homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.CWSquare

open FinitePoset FinitePoset.Pi1Cert.Examples FinitePoset.DoubleCylinder
open FinitePoset.HigmanAspherical.FreeSeam CWHigmanDouble CWComplexes McCord

/-- Coefficients over which integral acyclicity implies acyclicity. -/
class Coeff (R : Type) [CommRing R] : Prop where
  /-- Positive homology vanishes on acyclic spaces. -/
  vanish_acyclic (R) {X : Type} [TopologicalSpace X] (h : AcyclicSpace X) :
    ∀ n, 1 ≤ n → Subsingleton (SingularHomology R X n)

instance : Coeff ℤ where
  vanish_acyclic h := h.vanish

instance : Coeff ℚ where
  vanish_acyclic h := (acyclic_rationallyAcyclic (h := h)).vanish

/-- The north pole of the six-point sphere. -/
def north : sphereCode.Space := ⟨0, by decide⟩

/-- The south pole of the six-point sphere. -/
def south : sphereCode.Space := ⟨1, by decide⟩

/-- The equator is the four-point circle. -/
def equator : circle4Code.Space ↪o sphereCode.Space where
  toFun x := ⟨2 + x.val, (show ∀ a : circle4Code.Space, 2 + a.val < sphereCode.n
    by decide +kernel) x⟩
  inj' x y h := Code.Space.ext (Nat.add_left_cancel (congrArg Code.Space.val h))
  map_rel_iff' := by decide +revert +kernel

theorem north_le : ∀ x, north ≤ equator x := by decide +kernel

theorem south_le : ∀ x, south ≤ equator x := by decide +kernel

/-- Collapse the two ends of the double while fixing the central circle. -/
def sphereMap : C(B, sphereCode.Space) where
  toFun
    | left _ => north
    | right _ => south
    | mid x => equator x
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    rintro (x | x | x) (y | y | y) h <;>
      first | exact False.elim h | exact le_refl north | exact le_refl south |
        exact north_le _ | exact south_le _ | exact equator.monotone h

theorem sphereMap_preimage (p : sphereCode.Space) : AcyclicSpace (sphereMap ⁻¹' Ici p) := by
  have cases' : ∀ z : sphereCode.Space, z = north ∨ z = south ∨ ∃ x, z = equator x := by
    decide +kernel
  rcases cases' p with rfl | rfl | ⟨x, rfl⟩
  · have h : sphereMap ⁻¹' Ici north = U attachment other := by
      ext z
      cases z with
      | left _ => exact iff_of_true (le_refl north) trivial
      | right _ => exact iff_of_false (show ¬north ≤ south by decide) id
      | mid a => exact iff_of_true (north_le a) trivial
    rw [h]
    exact left_acyclic
  · have h : sphereMap ⁻¹' Ici south = V attachment other := by
      ext z
      cases z with
      | left _ => exact iff_of_false (show ¬south ≤ north by decide) id
      | right _ => exact iff_of_true (le_refl south) trivial
      | mid a => exact iff_of_true (south_le a) trivial
    rw [h]
    exact right_acyclic
  · have h : sphereMap ⁻¹' Ici (equator x) = Ici (mid x : B) := by
      ext z
      cases z with
      | left _ => exact iff_of_false ((show ∀ y, ¬equator y ≤ north by decide +kernel) x) id
      | right _ => exact iff_of_false ((show ∀ y, ¬equator y ≤ south by decide +kernel) x) id
      | mid a => exact equator.le_iff_le
    rw [h]
    have := contractibleSpace_Ici (mid x : B)
    exact contractible_acyclic

variable (R : Type) [CommRing R] [Coeff R]

private theorem quasi {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PartialOrder Y] [Finite Y] [Topology.IsUpperSet Y] (q : C(X, Y))
    (h : ∀ y, AcyclicSpace (q ⁻¹' Ici y)) : QuasiIso (concreteSingularChainMap R q) := by
  apply quasiIso_of_principalOpen
  intro y
  have := (h y).pathConnected
  have := contractibleSpace_Ici y
  exact quasiIso_of_vanishing R (Coeff.vanish_acyclic R (h y))
    (fun _ hn ↦ contractible_singularHomology_subsingleton R hn) _

/-- The collapse induces a homology isomorphism. -/
theorem sphereMap_quasi : QuasiIso (concreteSingularChainMap R sphereMap) :=
  quasi R sphereMap sphereMap_preimage

/-- Collapse the Higman ends in the first coordinate. -/
def prodSphereMap (Y : Type) [TopologicalSpace Y] : C(B × Y, sphereCode.Space × Y) :=
  ⟨fun z ↦ (sphereMap z.1, z.2), (sphereMap.continuous.comp continuous_fst).prodMk continuous_snd⟩

theorem prodSphereMap_preimage {Y : Type} [TopologicalSpace Y] [PartialOrder Y]
    [Topology.IsUpperSet Y] (p : sphereCode.Space × Y) :
    AcyclicSpace (prodSphereMap Y ⁻¹' Ici p) := by
  have := contractibleSpace_Ici p.2
  let e : (prodSphereMap Y ⁻¹' Ici p) ≃ₜ (sphereMap ⁻¹' Ici p.1) × Ici p.2 := {
    toFun z := (⟨z.val.1, z.property.1⟩, ⟨z.val.2, z.property.2⟩)
    invFun z := ⟨(z.1.val, z.2.val), z.1.property, z.2.property⟩
    left_inv _ := rfl
    right_inv _ := rfl
    continuous_toFun := (continuous_subtypeVal.fst.subtype_mk _).prodMk
      (continuous_subtypeVal.snd.subtype_mk _)
    continuous_invFun := (continuous_fst.subtypeVal.prodMk continuous_snd.subtypeVal).subtype_mk _ }
  exact (Homeomorph.acyclicSpace_iff e).mpr
    (prod_acyclic_iff_of_contractible_right.mpr (sphereMap_preimage p.1))

/-- The same comparison after multiplying by a finite order. -/
theorem prodSphereMap_quasi (Y : Type) [TopologicalSpace Y] [PartialOrder Y]
    [Topology.IsUpperSet Y] [Finite Y] :
    QuasiIso (concreteSingularChainMap R (prodSphereMap Y)) :=
  quasi R (prodSphereMap Y) prodSphereMap_preimage

/-- Taking the product with another finite order preserves the homology isomorphism. -/
def prodSphereEquiv (Y : Type) [TopologicalSpace Y] [PartialOrder Y]
    [Topology.IsUpperSet Y] [Finite Y] (n : ℕ) :
    SingularHomology R (B × Y) n ≃ₗ[R] SingularHomology R (sphereCode.Space × Y) n :=
  LinearEquiv.ofBijective (singularHomologyMap R (prodSphereMap Y) n).hom
    ((ConcreteCategory.isIso_iff_bijective _).mp
      ((quasiIso_concreteSingularChainMap_iff R _).mp (prodSphereMap_quasi R Y) n))

end TopologyByExample.CWSquare
