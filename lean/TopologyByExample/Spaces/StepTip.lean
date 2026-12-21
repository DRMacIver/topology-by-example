/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StepInduced
public import TopologyByExample.Spaces.CountableTipMeta
public import TopologyByExample.Theorems.TipHomology
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# A cocountable point on the quotient of finite step functions

A new point whose neighbourhoods omit only countably many points forces
dimension at most one. The old component is dense and remains a path
component. Its torsion survives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CountableTip

variable {X : Type} [TopologicalSpace X]

/-- Add a singleton to a countable cover by zero-dimensional subspaces. -/
theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (Space X) := by
  let S (b : Bool) : Set (Space X) := if b then range old else {tip}
  refine PolishSpaces.countableDimensional_of_countable_cover S (eq_univ_of_forall ?_) ?_
  · rintro (_ | x)
    · exact mem_iUnion.mpr ⟨false, mem_singleton _⟩
    · exact mem_iUnion.mpr ⟨true, mem_range_self x⟩
  · rintro (_ | _)
    · change CountableDimensionalSpace ({tip} : Set (Space X))
      exact PolishSpaces.countableDimensional_of_subsingleton
    · exact PolishSpaces.countableDimensionalSpace_of_isEmbedding
        (old_embedding.isEmbedding.toHomeomorph.symm.isEmbedding)

/-- The new point is in the closure of the old copy whenever the latter is uncountable. -/
theorem dense_old (h : ¬Countable X) : DenseRange (old (X := X)) := by
  rintro (_ | x)
  · apply mem_closure_iff.mpr
    intro U ho hu
    by_contra he
    have hc := (isOpen_iff.mp ho).2 hu
    apply h
    apply countable_univ_iff.mp
    apply hc.mono
    intro x _ hx
    exact he ⟨old x, hx, mem_range_self x⟩
  · exact subset_closure (mem_range_self x)

end TopologyByExample.CountableTip

namespace TopologyByExample.StepTip

/-- Adjoin a cocountable point to the quotient of finite step functions. -/
abbrev Space := CountableTip.Space StepInduced.Space

attribute [local instance] StepInduced.metrizable StepInduced.secondCountable
  StepInduced.homogeneous StepInduced.pathConnected StepInduced.countableDimensional
  StepInduced.aspherical StepInduced.acyclic

theorem t1 : T1Space Space := inferInstance

theorem connected : PreconnectedSpace Space := by
  refine (CountableTip.dense_old ?_).preconnectedSpace CountableTip.old_embedding.continuous
  intro hc
  let _ := TopologicalSpace.metrizableSpaceMetric StepInduced.Space
  have : Subsingleton StepInduced.Space := by
    constructor
    intro x y
    have he : dist x x = dist x y :=
      (countable_range (dist x)).isTotallyDisconnected _ subset_rfl
        (isPreconnected_range (continuous_const.dist continuous_id))
        (mem_range_self x) (mem_range_self y)
    exact dist_eq_zero.mp (he.symm.trans (dist_self x))
  exact StepInduced.not_torsionFreeFundamentalGroup
    CWComplexes.subsingleton_torsionFreeFundamentalGroup

theorem dimension : DimAtMostOneSpace Space := CountableTip.dimension

theorem countableDimensional : CountableDimensionalSpace Space := CountableTip.countableDimensional

theorem metacompact : MetacompactSpace Space := CountableTip.metacompact

theorem orbits : FinitelyManyOrbitsSpace Space := CountableTip.finitelyManyOrbits

theorem aspherical : AsphericalSpace Space := CountableTip.aspherical

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ StepInduced.not_torsionFreeFundamentalGroup CountableTip.torsionFree

theorem fgHomology : FinitelyGeneratedHomologySpace Space := by
  have := CWComplexes.acyclic_finitelyGeneratedHomology (X := StepInduced.Space)
  exact CountableTip.fgHomology

theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have := CWComplexes.acyclic_trivialFirstHomology (X := StepInduced.Space)
  exact CountableTip.trivialFirst

theorem torsionFreeHomology : TorsionFreeHomologySpace Space := by
  have := CWComplexes.acyclic_torsionFreeHomology (X := StepInduced.Space)
  exact CountableTip.torsionFreeHomology

end TopologyByExample.StepTip
