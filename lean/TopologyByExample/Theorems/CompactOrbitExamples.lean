/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Examples of finite orbit counts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups

theorem arensFort_almostDiscrete : AlmostDiscreteSpace ArensFort := by
  refine ⟨ArensFort.basePoint, ?_, fun _ h ↦ ArensFort.isOpen_singleton_of_ne h⟩
  intro ho
  obtain ⟨x,hx,hc⟩ := mem_closure_iff.mp ArensFort.basePoint_mem_closure_compl _ ho rfl
  exact hc hx

theorem fortTwoToC_almostDiscrete : AlmostDiscreteSpace FortTwoToC.Space := by
  have : Infinite (WithDiscreteTopology (Set ℝ)) :=
    Infinite.of_injective _ (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  exact FortSpaces.almostDiscreteSpace

theorem sequence_finiteOrbits :
    FinitelyManyOrbitsSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  have : FinitelyManyOrbitsSpace SequentialFan := finite_orbits_of_almostDiscrete
  have : FinitelyManyOrbitsSpace (OnePoint SequentialFan) := OnePointActions.finiteOrbits
  have : FinitelyManyOrbitsSpace ℕ :=
    finite_orbits_of_finite_exceptions ∅ finite_empty fun _ _ ↦ isOpen_discrete _
  have : FinitelyManyOrbitsSpace (OnePoint SequentialFan × ℕ) := prod_finitelyManyOrbits
  exact OnePointActions.finiteOrbits

end TopologyByExample.HomeoGroups
