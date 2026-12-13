/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5597
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Spaces.DiscreteReals

/-!
# TBE-OP-5020: a CDH, not strongly locally homogeneous space, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8`.
The witness is the either-or space, represented as the sum of the open extension of the discrete
reals and a two-point discrete space. Its homeomorphism group is not abelian
(`TbeOp5597.disproved`). It is countable dense homogeneous because both summands are: the open
extension of an uncountable discrete space is not separable (so countable dense homogeneity holds
vacuously) and a discrete space is countable dense homogeneous. It is not strongly locally
homogeneous, since strong local homogeneity implies open orbits, which pass to summands, while the
open extension has exactly one non-isolated point and so does not have open orbits (library
theorems). It is $T_0$.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5020

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- The open extension of the discrete reals is countable dense homogeneous (it is not
separable). -/
theorem cdh_openExtension :
    CountableDenseHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ)) := by
  refine not_separable_countableDenseHomogeneous fun h ↦ ?_
  have : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) :=
    OpenExtension.separableSpace_iff.1 h
  have : Countable (WithDiscreteTopology ℝ) :=
    TopologicalSpace.separableSpace_iff_countable.1 this
  exact DiscreteReals.not_countable this

/-- The either-or space is countable dense homogeneous. -/
theorem cdh_eitherOr :
    CountableDenseHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have := cdh_openExtension
  have : CountableDenseHomogeneousSpace Bool := PolishSpaces.countableDenseHomogeneous_of_discrete
  exact PolishSpaces.sum_countableDenseHomogeneous

/-- The either-or space is not strongly locally homogeneous. -/
theorem not_slh_eitherOr :
    ¬ StronglyLocallyHomogeneousSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  intro _
  have h : OpenOrbitsSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    HomeoGroups.slh_openOrbits
  exact almostDiscrete_not_openOrbits (OpenProblemTheorems.openOrbitsSpace_sum_iff.1 h).1

/-- TBE-OP-5020 holds, witnessed by the either-or space. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8 :=
  ⟨_, inferInstance, TbeOp5597.disproved, cdh_eitherOr, not_slh_eitherOr, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5020
