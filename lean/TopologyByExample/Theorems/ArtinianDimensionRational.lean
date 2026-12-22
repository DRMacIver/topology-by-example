/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianDimension
public import TopologyByExample.Theorems.OrderTwoLifts
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.PartialLiftAbelianization
import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier

/-!
# Rational acyclicity and partial lifts of fundamental groups

Rational acyclicity makes integral first homology torsion. Partial lifts
make the abelianization of the fundamental group torsion-free. Together
these kill first homology, and finite generation then kills the group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes

variable {X : Type*} [TopologicalSpace X] [hr : RationallyAcyclicSpace X]

/-- A rationally acyclic space with partial lifts has trivial first homology. -/
theorem LiftedGroups.trivialFirstHomology_of_rationallyAcyclic (hl : LiftedGroups X) :
    TrivialFirstHomologySpace X := by
  have := hr.pathConnected
  let x := Classical.arbitrary X
  let e := hurewiczH1 x
  have hz (z : SingularHomology ℤ X 1) : z = 0 := by
    obtain ⟨k, hk, hz⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp
      (rationallyAcyclic_homology_torsion 0 z)
    obtain ⟨a, ha⟩ := e.surjective (Multiplicative.ofAdd z)
    have he : a ^ k = 1 := by
      apply e.injective
      rw [map_pow, ha, map_one]
      exact hz
    rw [(hl x).abelianization a k hk.ne' he, map_one] at ha
    exact congrArg Multiplicative.toAdd ha.symm
  exact ⟨⟨fun a b ↦ (hz a).trans (hz b).symm⟩⟩

/-- With finitely generated fundamental groups these hypotheses give simple connectivity. -/
theorem LiftedGroups.simplyConnected_of_rationallyAcyclic [FinitelyGeneratedFundamentalGroupSpace X]
    (hl : LiftedGroups X) : SimplyConnectedSpace X := by
  have := hr.pathConnected
  have := hl.trivialFirstHomology_of_rationallyAcyclic
  have := hl.finite
  have : TorsionFreeFundamentalGroupSpace X :=
    ⟨fun x _ _ _ _ ↦ (hl.trivial x).elim _ _⟩
  exact pathConnected_finite_torsionFree_simplyConnected

/-- A rationally acyclic Artinian space of dimension at most one is simply connected. -/
theorem ArtinianSpace.simplyConnected_of_rationallyAcyclic [ArtinianSpace X]
    [DimAtMostOneSpace X] : SimplyConnectedSpace X := by
  have := fgFundamentalGroup (X := X)
  apply LiftedGroups.simplyConnected_of_rationallyAcyclic
  intro x
  have := free_fundamentalGroup x
  exact LocallyFree.partialLifts fun H _ ↦ inferInstance

end TopologyByExample
