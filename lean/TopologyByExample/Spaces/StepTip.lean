/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StepInduced
public import TopologyByExample.Spaces.CountableTipMeta
public import TopologyByExample.Theorems.TipHomology
public import TopologyByExample.Theorems.TipConnected
import TopologyByExample.Theorems.LocalHomotopy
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

/-- All open neighbourhoods of the tip are connected. -/
theorem locallyConnected [TopologicalSpace.MetrizableSpace X] [ConnectedSpace X]
    [Nontrivial X] [LocallyConnectedSpace X] : LocallyConnectedSpace (Space X) :=
  locallyConnected_of_countable_remainder old_embedding tip compl_range_old
    fun _ ho ↦ (isOpen_iff.mp ho).2

end TopologyByExample.CountableTip

namespace TopologyByExample.StepInduced

theorem nontrivial : Nontrivial Space :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_torsionFreeFundamentalGroup CWComplexes.subsingleton_torsionFreeFundamentalGroup

open LocalHomotopy in
theorem locallyConnected : LocallyConnectedSpace Space := by
  have := local_of_one (one_of_simple (simple_of_local localContractible))
  infer_instance

end TopologyByExample.StepInduced

namespace TopologyByExample.StepTip

/-- Adjoin a cocountable point to the quotient of finite step functions. -/
abbrev Space := CountableTip.Space StepInduced.Space

attribute [local instance] StepInduced.metrizable StepInduced.secondCountable
  StepInduced.homogeneous StepInduced.pathConnected StepInduced.countableDimensional
  StepInduced.aspherical StepInduced.acyclic
  StepInduced.nontrivial StepInduced.locallyConnected

theorem t1 : T1Space Space := inferInstance

theorem connected : PreconnectedSpace Space :=
  connected_of_countable_remainder CountableTip.old_embedding CountableTip.tip
    CountableTip.compl_range_old fun _ ho ↦ (CountableTip.isOpen_iff.mp ho).2

theorem locallyConnected : LocallyConnectedSpace Space := CountableTip.locallyConnected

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
