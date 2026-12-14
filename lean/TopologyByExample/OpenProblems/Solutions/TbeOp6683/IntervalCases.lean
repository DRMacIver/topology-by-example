/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CocountableAttachment
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Further properties of the interval with a large cocountable attachment

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases

open FrontierMined CocountableAttachment

local instance : Uncountable (Set (Set ℝ)) := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  exact (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)).trans (Cardinal.cantor _)

private theorem has_hereditarilyLindelof : HereditarilyLindelofSpace Large := inferInstance

private theorem has_kcSquare : KCSquare Large := inferInstance

private theorem has_kcSpace : KCSpace Large :=
  kcSpace_of_kcSquare

private theorem has_wellFiltered : WellFilteredSpace Large := by
  have := has_kcSpace
  exact wellFilteredSpace_of_kcSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Large := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_t1 : T1Space Large := by
  have := has_uniqueSequentialLimits
  exact t1Space_of_uniqueSequentialLimitsSpace

private theorem has_t0 : T0Space Large := by
  have := has_t1
  exact inferInstance

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum Large) := by
  intro h
  have := has_t0
  apply Large.large
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem has_hyperconnected : PreirreducibleSpace Large := inferInstance

private theorem has_stronglyConnected : StronglyConnectedSpace Large :=
  inferInstance

private theorem has_extremallyDisconnected : ExtremallyDisconnected Large :=
  extremallyDisconnected_of_preirreducibleSpace

/-- TBE-OP-7905 follows from the interval with a large cocountable attachment. -/
theorem op7905 : Curated100Frontier7905 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_wellFiltered, no_weightAtMostC⟩

/-- TBE-OP-8178 follows from the interval with a large cocountable attachment. -/
theorem op8178 : Curated100Frontier8178 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSpace, no_weightAtMostC⟩

/-- TBE-OP-8203 follows from the interval with a large cocountable attachment. -/
theorem op8203 : Curated100Frontier8203 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSquare, no_weightAtMostC⟩

/-- TBE-OP-8427 follows from the interval with a large cocountable attachment. -/
theorem op8427 : Curated100Frontier8427 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, Large.large⟩

/-- TBE-OP-8475 follows from the interval with a large cocountable attachment. -/
theorem op8475 : Curated100Frontier8475 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, Large.large⟩

/-- TBE-OP-8499 follows from the interval with a large cocountable attachment. -/
theorem op8499 : Curated100Frontier8499 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_uniqueSequentialLimits, no_weightAtMostC⟩

/-- TBE-OP-8631 follows from the interval with a large cocountable attachment. -/
theorem op8631 : Curated100Frontier8631 :=
  ⟨Large, inferInstance, has_stronglyConnected, has_uniqueSequentialLimits, Large.large⟩

/-- TBE-OP-8684 follows from the interval with a large cocountable attachment. -/
theorem op8684 : Curated100Frontier8684 :=
  ⟨Large, inferInstance, has_kcSpace, has_stronglyConnected, Large.large⟩

/-- TBE-OP-8694 follows from the interval with a large cocountable attachment. -/
theorem op8694 : Curated100Frontier8694 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits, Large.large⟩

/-- TBE-OP-8695 follows from the interval with a large cocountable attachment. -/
theorem op8695 : Curated100Frontier8695 :=
  ⟨Large, inferInstance, has_kcSquare, has_stronglyConnected, Large.large⟩

/-- TBE-OP-8820 follows from the interval with a large cocountable attachment. -/
theorem op8820 : Curated100Frontier8820 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_uniqueSequentialLimits, Large.large⟩

/-- TBE-OP-8885 follows from the interval with a large cocountable attachment. -/
theorem op8885 : Curated100Frontier8885 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSpace, Large.large⟩

/-- TBE-OP-8925 follows from the interval with a large cocountable attachment. -/
theorem op8925 : Curated100Frontier8925 :=
  ⟨Large, inferInstance, has_hereditarilyLindelof, has_kcSquare, Large.large⟩

/-- TBE-OP-8954 follows from the interval with a large cocountable attachment. -/
theorem op8954 : Curated100Frontier8954 :=
  ⟨Large, inferInstance, has_hyperconnected, has_t1, Large.large⟩

/-- TBE-OP-9245 follows from the interval with a large cocountable attachment. -/
theorem op9245 : Curated100Frontier9245 :=
  ⟨Large, inferInstance, has_hyperconnected, has_t1, no_weightAtMostC⟩

/-- TBE-OP-9246 follows from the interval with a large cocountable attachment. -/
theorem op9246 : Curated100Frontier9246 :=
  ⟨Large, inferInstance, has_kcSpace, has_stronglyConnected, no_weightAtMostC⟩

/-- TBE-OP-9397 follows from the interval with a large cocountable attachment. -/
theorem op9397 : Curated100Frontier9397 :=
  ⟨Large, inferInstance, has_extremallyDisconnected, has_uniqueSequentialLimits,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9418 follows from the interval with a large cocountable attachment. -/
theorem op9418 : Curated100Frontier9418 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9471 follows from the interval with a large cocountable attachment. -/
theorem op9471 : Curated100Frontier9471 :=
  ⟨Large, inferInstance, has_extremallyDisconnected, has_kcSpace,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9473 follows from the interval with a large cocountable attachment. -/
theorem op9473 : Curated100Frontier9473 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9564 follows from the interval with a large cocountable attachment. -/
theorem op9564 : Curated100Frontier9564 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits, no_weightAtMostC⟩

/-- TBE-OP-9567 follows from the interval with a large cocountable attachment. -/
theorem op9567 : Curated100Frontier9567 :=
  ⟨Large, inferInstance, has_kcSquare, has_stronglyConnected, no_weightAtMostC⟩

/-- TBE-OP-9866 follows from the interval with a large cocountable attachment. -/
theorem op9866 : Curated100Frontier9866 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, no_weightAtMostC⟩

/-- TBE-OP-9948 follows from the interval with a large cocountable attachment. -/
theorem op9948 : Curated100Frontier9948 :=
  ⟨Large, inferInstance, has_extremallyDisconnected, has_kcSquare,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-9953 follows from the interval with a large cocountable attachment. -/
theorem op9953 : Curated100Frontier9953 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits,
    Large.not_totallyPathDisconnected⟩

/-- TBE-OP-10099 follows from the interval with a large cocountable attachment. -/
theorem op10099 : Curated100Frontier10099 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, no_weightAtMostC⟩

/-- TBE-OP-10261 follows from the interval with a large cocountable attachment. -/
theorem op10261 : Curated100Frontier10261 :=
  ⟨Large, inferInstance, has_hyperconnected, has_t1, Large.not_homogeneous⟩

/-- TBE-OP-10391 follows from the interval with a large cocountable attachment. -/
theorem op10391 : Curated100Frontier10391 :=
  ⟨Large, inferInstance, has_hyperconnected, has_uniqueSequentialLimits, Large.not_homogeneous⟩

/-- TBE-OP-10642 follows from the interval with a large cocountable attachment. -/
theorem op10642 : Curated100Frontier10642 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSquare, Large.not_homogeneous⟩

/-- TBE-OP-10715 follows from the interval with a large cocountable attachment. -/
theorem op10715 : Curated100Frontier10715 :=
  ⟨Large, inferInstance, has_hyperconnected, has_kcSpace, Large.not_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6683.IntervalCases
