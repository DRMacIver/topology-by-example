/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameBar
import Mathlib.RingTheory.FiniteType
import TopologyByExample.Theorems.SparseTwin031

/-!
# The two axes in a product of spheres

The projections realise the two summands in degree two. They are split
surjective by the axis inclusions, and the sphere product formula identifies
the source and target with the same finite free module. Thus the map from
the two spheres joined by an interval induces an isomorphism in degree two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder CWSquare.CylinderMV Function CategoryTheory CWComplexes

/-- Include the first axis at the distinguished upper vertex. -/
def axis₁ : S →o S × S := ⟨fun x ↦ (x, o), fun _ _ h ↦ ⟨h, le_rfl⟩⟩

/-- Include the second axis at the distinguished upper vertex. -/
def axis₂ : S →o S × S := ⟨fun x ↦ (o, x), fun _ _ h ↦ ⟨le_rfl, h⟩⟩

theorem axis_common : axis₁ o = axis₂ o := rfl

/-- Map the two spheres into the product, collapsing the intervening interval. -/
def axes : A →o S × S := pair axis₁ axis₂ axis_common

/-- Both factors of the product are simply connected. -/
theorem simpleSquare : SimplyConnectedSpace (S × S) :=
  prod_simplyConnected_iff.mpr ⟨simpleS, simpleS⟩

local instance : SimplyConnectedSpace S := simpleS

variable (R : Type) [CommRing R]

/-- The product contributes one copy of the coefficient ring in degree four. -/
def fourthSquare : SingularHomology R (S × S) 4 ≃ₗ[R] R := by
  have := vanishS R 4 (by decide) (by decide)
  let : Unique (SingularHomology R S 4) := uniqueOfSubsingleton 0
  exact (SphereProduct.higher R S 2).trans (LinearEquiv.uniqueProd.trans (secondS R))

/-- The product has positive homology only in degrees two and four. -/
theorem vanishSquare (n : ℕ) (hn : 1 ≤ n) (h₂ : n ≠ 2) (h₄ : n ≠ 4) :
    Subsingleton (SingularHomology R (S × S) n) := by
  match n with
  | 0 => omega
  | 1 =>
    have := vanishS R 1 le_rfl h₂
    exact (SphereProduct.one R S).toEquiv.subsingleton
  | k + 2 =>
    have := vanishS R (k + 2) hn h₂
    have := vanishS R k (by omega) (by omega)
    exact (SphereProduct.higher R S k).toEquiv.subsingleton

private theorem constant_zero (x : SingularHomology R S 2) :
    singularHomologyMap R (ContinuousMap.const S o) 2 x = 0 := by
  let u := ContinuousMap.const S ()
  let w := ContinuousMap.const Unit o
  have : Subsingleton (SingularHomology R Unit 2) :=
    contractible_singularHomology_subsingleton R (by decide)
  change singularHomologyMap R (w.comp u) 2 x = 0
  rw [← push, Subsingleton.elim (singularHomologyMap R u 2 x) 0, map_zero]

private def project : SingularHomology R (S × S) 2 →ₗ[R]
    SingularHomology R S 2 × SingularHomology R S 2 :=
  (singularHomologyMap R ContinuousMap.fst 2).hom.prod
    (singularHomologyMap R ContinuousMap.snd 2).hom

private theorem project_axes (x y : SingularHomology R S 2) :
    project R (singularHomologyMap R (continuousMap axes) 2 (secondA R (x, y))) = (x, y) := by
  rw [axes, pair_second]
  apply Prod.ext
  · change singularHomologyMap R ContinuousMap.fst 2 (_ + _) = x
    rw [map_add, push, push,
      show ContinuousMap.fst.comp (continuousMap axis₁) = ContinuousMap.id S from rfl,
      show ContinuousMap.fst.comp (continuousMap axis₂) = ContinuousMap.const S o from rfl,
      singularHomologyMap_id, ConcreteCategory.id_apply, constant_zero, add_zero]
  · change singularHomologyMap R ContinuousMap.snd 2 (_ + _) = y
    rw [map_add, push, push,
      show ContinuousMap.snd.comp (continuousMap axis₁) = ContinuousMap.const S o from rfl,
      show ContinuousMap.snd.comp (continuousMap axis₂) = ContinuousMap.id S from rfl,
      singularHomologyMap_id, ConcreteCategory.id_apply, constant_zero, zero_add]

/-- The two axes identify the second homology of the source with that of the product. -/
theorem axes_bijective : Bijective (singularHomologyMap R (continuousMap axes) 2) := by
  let e := (pathConnectedSingularHomologyZeroEquiv R (X := S)).trans (secondS R).symm
  let a := (SphereProduct.higher R S 0).trans ((LinearEquiv.refl R _).prodCongr e)
  have : Module.Finite R (SingularHomology R S 2) := Module.Finite.equiv (secondS R).symm
  have hp : Bijective (project R) := by
    apply OrzechProperty.bijective_of_surjective_of_injective a.toLinearMap _ a.injective
    rintro ⟨x, y⟩
    exact ⟨_, project_axes R x y⟩
  apply (Bijective.of_comp_iff' hp _).mp
  apply (Bijective.of_comp_iff _ (secondA R).bijective).mp
  have he : project R ∘ singularHomologyMap R (continuousMap axes) 2 ∘ secondA R = id :=
    funext fun z ↦ project_axes R z.1 z.2
  exact he.symm ▸ bijective_id

/-- In all degrees the first attaching map is injective on homology. -/
theorem axes_injective (n : ℕ) : Injective (singularHomologyMap R (continuousMap axes) n) := by
  by_cases h : n = 2
  · subst n
    exact (axes_bijective R).injective
  cases n with
  | zero =>
    have := simpleA
    exact injective_zero R _
  | succ k =>
    have := vanishA R (k + 1) (by omega) h
    exact injective_of_subsingleton _

end TopologyByExample.CWFrame
