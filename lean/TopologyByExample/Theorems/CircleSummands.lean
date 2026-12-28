/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RetractGroups
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Theorems.BinaryHomology

/-!
# A circle retract gives split injections in degree one

Keep the left inverses on fundamental groups and homology. This detects
infinite fundamental groups and nonzero homology with arbitrary nontrivial
commutative coefficients in a space with a circle retract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

variable {X : Type} [TopologicalSpace X] (i : C(Circle, X)) (r : C(X, Circle))
  (h : LeftInverse r i)

include h

/-- A circle retract gives a split infinite cyclic subgroup at every
base point of the circle. -/
theorem exists_split_int_fundamentalGroup_of_circle_retract (z : Circle) :
    ∃ f : Multiplicative ℤ →* FundamentalGroup X (i z),
    ∃ g : FundamentalGroup X (i z) →* Multiplicative ℤ, LeftInverse g f := by
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int z
  exact ⟨(FundamentalGroup.mapOfEq i rfl).comp e.symm.toMonoidHom,
    e.toMonoidHom.comp (FundamentalGroup.mapOfEq r (h z)),
    fun x ↦ (congrArg e (fundamental_leftInverse i r h z (e.symm x))).trans (e.apply_symm_apply x)⟩

/-- In particular, some fundamental group is infinite. -/
theorem not_finiteFundamentalGroupSpace_of_circle_retract : ¬FiniteFundamentalGroupSpace X := by
  intro hf
  obtain ⟨_, _, hi⟩ := exists_split_int_fundamentalGroup_of_circle_retract i r h 1
  have := hf.out (i 1)
  have := Finite.of_injective _ hi.injective
  exact not_finite (Multiplicative ℤ)

/-- A circle retract splits off a free summand of rank one in first homology. -/
theorem exists_split_firstHomology_of_circle_retract (R : Type) [CommRing R] :
    ∃ f : R →ₗ[R] SingularHomology R X 1, ∃ g : SingularHomology R X 1 →ₗ[R] R,
      LeftInverse g f := by
  let e := (singularHomologyCircleEquiv R).2.1
  refine ⟨(singularHomologyMap R i 1).hom.comp e.symm.toLinearMap,
    e.toLinearMap.comp (singularHomologyMap R r 1).hom, ?_⟩
  intro x
  exact (congrArg e (CWComplexes.split_linear R i r h 1 (e.symm x))).trans
    (e.apply_symm_apply x)

/-- First homology detects a circle retract over every nonzero commutative ring. -/
theorem nontrivial_firstHomology_of_circle_retract (R : Type) [CommRing R] [Nontrivial R] :
    Nontrivial (SingularHomology R X 1) := by
  obtain ⟨_, _, hi⟩ := exists_split_firstHomology_of_circle_retract i r h R
  exact hi.injective.nontrivial

end TopologyByExample
