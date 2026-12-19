/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareProductCollapse
import Mathlib.RingTheory.FiniteType

/-!
# Homology of the square of the Higman double

Collapsing the first factor to the six-point sphere computes the homology
of the product by the sphere product splitting. In degree two the two
projections realize the isomorphism with the sum of two copies of the
coefficient ring. Indeed the axes give a right inverse, and the two
modules are free of the same finite rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CWSquare

open FinitePoset FinitePoset.Pi1Cert.Examples FinitePoset.DoubleCylinder
open FinitePoset.HigmanAspherical.FreeSeam CWComplexes

variable (R : Type) [CommRing R] [Coeff R]

local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace

/-- Mayer–Vietoris shifts the homology of the four-point circle by one degree. -/
def shift (n : ℕ) :
    SingularHomology R B (n + 2) ≃ₗ[R] SingularHomology R circle4Code.Space (n + 1) := by
  let e := homeomorphOfOrderIso (overlap attachment CWHigmanDouble.other)
  have := Coeff.vanish_acyclic R CWHigmanDouble.left_acyclic (n + 1) (by omega)
  have := Coeff.vanish_acyclic R CWHigmanDouble.right_acyclic (n + 1) (by omega)
  have := Coeff.vanish_acyclic R CWHigmanDouble.left_acyclic (n + 2) (by omega)
  have := Coeff.vanish_acyclic R CWHigmanDouble.right_acyclic (n + 2) (by omega)
  exact (CrossMV.shift (R := R) (open_left attachment CWHigmanDouble.other)
    (open_right attachment CWHigmanDouble.other) (cover attachment CWHigmanDouble.other)
    (n + 1)).trans (homotopyEquivSingularHomologyEquiv R e.symm.toHomotopyEquiv _)

/-- The second homology group of the aspherical homology sphere. -/
def second : SingularHomology R B 2 ≃ₗ[R] R :=
  (shift R 0).trans (CircleProduct.first R)

/-- The only positive homology of the double is in degree two. -/
theorem vanish (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) :
    Subsingleton (SingularHomology R B n) := by
  match n with
  | 0 | 2 => omega
  | 1 =>
    let e := homeomorphOfOrderIso (overlap attachment CWHigmanDouble.other)
    have := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
    have := Coeff.vanish_acyclic R CWHigmanDouble.left_acyclic 1 le_rfl
    have := Coeff.vanish_acyclic R CWHigmanDouble.right_acyclic 1 le_rfl
    exact (CWManifolds.mayerVietorisOut_one_surjective_of_pathConnected_inter R
      (open_left attachment CWHigmanDouble.other) (open_right attachment CWHigmanDouble.other)
      (cover attachment CWHigmanDouble.other)).subsingleton
  | k + 3 =>
    have := CircleProduct.higher R (k + 1) (by omega)
    exact (shift R (k + 1)).toEquiv.subsingleton

/-- The product gains one shifted copy of the homology of the double. -/
def productSplit (n : ℕ) : SingularHomology R (B × B) (n + 2) ≃ₗ[R]
    SingularHomology R B (n + 2) × SingularHomology R B n :=
  (prodSphereEquiv R B _).trans (SphereProduct.higher R B n)

/-- The top homology group of the product. -/
def fourth : SingularHomology R (B × B) 4 ≃ₗ[R] R := by
  have := vanish R 4 (by decide) (by decide)
  let : Unique (SingularHomology R B 4) := uniqueOfSubsingleton 0
  exact (productSplit R 2).trans (LinearEquiv.uniqueProd.trans (second R))

/-- In positive degrees other than two and four the homology vanishes. -/
theorem vanish_prod (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) (hne' : n ≠ 4) :
    Subsingleton (SingularHomology R (B × B) n) := by
  match n with
  | 0 => omega
  | 1 =>
    have := vanish R 1 le_rfl (by decide)
    exact ((prodSphereEquiv R B 1).trans (SphereProduct.one R B)).toEquiv.subsingleton
  | k + 2 =>
    have := vanish R (k + 2) hn hne
    have := vanish R k (by omega) (by omega)
    exact (productSplit R k).toEquiv.subsingleton

/-- The first axis inclusion, as a continuous map. -/
def axisMap₁ : C(B, B × B) := ⟨axis₁, continuous_id.prodMk continuous_const⟩

/-- The second axis inclusion, as a continuous map. -/
def axisMap₂ : C(B, B × B) := ⟨axis₂, continuous_const.prodMk continuous_id⟩

omit [Coeff R] in
private theorem const_zero (x : SingularHomology R B 2) :
    singularHomologyMap R (ContinuousMap.const B b) 2 x = 0 := by
  let u : C(B, PUnit) := ContinuousMap.const B PUnit.unit
  let v : C(PUnit, B) := ContinuousMap.const PUnit b
  have : Subsingleton (SingularHomology R PUnit 2) :=
    contractible_singularHomology_subsingleton R (by decide)
  change singularHomologyMap R (v.comp u) 2 x = 0
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply,
    Subsingleton.elim (singularHomologyMap R u 2 x) 0, map_zero]

/-- The homology map formed by the two projections. -/
def pairMap : SingularHomology R (B × B) 2 →ₗ[R] SingularHomology R B 2 × SingularHomology R B 2 :=
  (singularHomologyMap R ContinuousMap.fst 2).hom.prod
    (singularHomologyMap R ContinuousMap.snd 2).hom

omit [Coeff R] in
theorem pairMap_axis₁ (x : SingularHomology R B 2) :
    pairMap R (singularHomologyMap R axisMap₁ 2 x) = (x, 0) := by
  apply Prod.ext
  · change singularHomologyMap R ContinuousMap.fst 2 (singularHomologyMap R axisMap₁ 2 x) = x
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      show ContinuousMap.fst.comp axisMap₁ = ContinuousMap.id B from rfl,
      singularHomologyMap_id, ConcreteCategory.id_apply]
  · change singularHomologyMap R ContinuousMap.snd 2 (singularHomologyMap R axisMap₁ 2 x) = 0
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
    exact const_zero R x

omit [Coeff R] in
theorem pairMap_axis₂ (x : SingularHomology R B 2) :
    pairMap R (singularHomologyMap R axisMap₂ 2 x) = (0, x) := by
  apply Prod.ext
  · change singularHomologyMap R ContinuousMap.fst 2 (singularHomologyMap R axisMap₂ 2 x) = 0
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
    exact const_zero R x
  · change singularHomologyMap R ContinuousMap.snd 2 (singularHomologyMap R axisMap₂ 2 x) = x
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      show ContinuousMap.snd.comp axisMap₂ = ContinuousMap.id B from rfl,
      singularHomologyMap_id, ConcreteCategory.id_apply]

theorem pairMap_bijective : Function.Bijective (pairMap R) := by
  let e := (pathConnectedSingularHomologyZeroEquiv R (X := B)).trans (second R).symm
  let a := (productSplit R 0).trans ((LinearEquiv.refl R _).prodCongr e)
  have : Module.Finite R (SingularHomology R B 2) := Module.Finite.equiv (second R).symm
  apply OrzechProperty.bijective_of_surjective_of_injective a.toLinearMap _ a.injective
  rintro ⟨x, y⟩
  refine ⟨singularHomologyMap R axisMap₁ 2 x + singularHomologyMap R axisMap₂ 2 y, ?_⟩
  rw [map_add, pairMap_axis₁, pairMap_axis₂]
  simp

/-- The projections identify second homology with the two axis groups. -/
def projections : SingularHomology R (B × B) 2 ≃ₗ[R]
    SingularHomology R B 2 × SingularHomology R B 2 :=
  LinearEquiv.ofBijective (pairMap R) (pairMap_bijective R)

theorem projections_apply (x : SingularHomology R (B × B) 2) :
    projections R x = (singularHomologyMap R ContinuousMap.fst 2 x,
      singularHomologyMap R ContinuousMap.snd 2 x) := rfl

theorem projections_axis₁ (x : SingularHomology R B 2) :
    projections R (singularHomologyMap R axisMap₁ 2 x) = (x, 0) := pairMap_axis₁ R x

theorem projections_axis₂ (x : SingularHomology R B 2) :
    projections R (singularHomologyMap R axisMap₂ 2 x) = (0, x) := pairMap_axis₂ R x

end TopologyByExample.CWSquare
