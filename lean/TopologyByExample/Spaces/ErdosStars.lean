/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ErdosFamilyDimension
public import TopologyByExample.Spaces.FiniteRSWSum

/-!
# Three Erdős stars of different dimensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample

open TopologicalSpace FiniteRSW

namespace ErdosStar

local instance : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
local instance : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
local instance : Nonempty RSWSpace :=
  let ⟨x, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  ⟨x⟩

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace RSWSpace :=
  @completelyMetrizableMetric RSWSpace _ rswSpace_completelyMetrizable

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace RSWSpace :=
  labelMetric.toUniformSpace

local instance : CompleteSpace RSWSpace := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the Rubin–Schori–Walsh–Pol space. -/
public abbrev Space := @ErdosFamily.Space RSWSpace labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip RSWSpace

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- The star contains a closed strongly infinite-dimensional subspace. -/
public theorem not_weaklyInfiniteDimensional : ¬ WeaklyInfiniteDimensionalSpace Space :=
  fun _ ↦ rswSpace_not_weaklyInfiniteDimensional
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (ErdosFamily.closed_label (X := RSWSpace)))

end ErdosStar

namespace FiniteErdosStar

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace (Cut 2) :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace (Cut 2) :=
  labelMetric.toUniformSpace

local instance : CompleteSpace (Cut 2) := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the two-coordinate section. -/
public abbrev Space := @ErdosFamily.Space (Cut 2) labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip (Cut 2)

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- A finite cover of the section gives a finite-dimensional star. -/
public theorem finiteDimensional : FiniteDimensionalSpace Space := by
  obtain ⟨ι, _, U, hc, hz⟩ := finite_cover 2
  exact ErdosFamily.finiteDimensional U hc hz

/-- The section obstructs dimension at most one. -/
public theorem not_dimAtMostOne : ¬ DimAtMostOneSpace Space :=
  fun h ↦ not_coveringDimLe 1 (ErdosFamily.dimension_lower h.out)

end FiniteErdosStar

namespace CountableErdosStar

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace SumSpace :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace SumSpace :=
  labelMetric.toUniformSpace

local instance : CompleteSpace SumSpace := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the sum of the finite sections. -/
public abbrev Space := @ErdosFamily.Space SumSpace labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip SumSpace

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- The sum of the sections gives a countable-dimensional star. -/
public theorem countableDimensional : CountableDimensionalSpace Space :=
  ErdosFamily.countableDimensional

/-- The closed slice has unbounded dimension. -/
public theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact FiniteRSW.not_finiteDimensional ⟨n, ErdosFamily.dimension_lower hn⟩

end CountableErdosStar

end TopologyByExample
