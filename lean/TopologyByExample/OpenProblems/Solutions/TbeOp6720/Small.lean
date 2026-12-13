/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6720
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Separation

/-!
# Further properties of the realcompact Erdős star

The results below reuse one witness. Each proof records the additional properties
needed to verify its particular conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small

open FrontierMined

private theorem has_biconnected : BiconnectedSpace RealcompactStar := by
  have := RealcompactStar.hasDispersionPoint
  exact inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace RealcompactStar) := by
  intro h
  have := h
  apply RealcompactStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_metrizable : MetrizableSpace RealcompactStar := by
  have := RealcompactStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace RealcompactStar) := by
  intro h
  have := h
  apply RealcompactStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace RealcompactStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace RealcompactStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

/-- TBE-OP-8285 follows from the realcompact Erdős star. -/
theorem op8285 : Curated100Frontier8285 :=
  ⟨RealcompactStar, inferInstance, has_biconnected,
    RealcompactStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-8549 follows from the realcompact Erdős star. -/
theorem op8549 : Curated100Frontier8549 :=
  ⟨RealcompactStar, inferInstance, has_biconnected, RealcompactStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-8742 follows from the realcompact Erdős star. -/
theorem op8742 : Curated100Frontier8742 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.hasDispersionPoint,
    RealcompactStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9015 follows from the realcompact Erdős star. -/
theorem op9015 : Curated100Frontier9015 :=
  ⟨RealcompactStar, inferInstance, has_biconnected,
    RealcompactStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9123 follows from the realcompact Erdős star. -/
theorem op9123 : Curated100Frontier9123 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.hasDispersionPoint,
    RealcompactStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9553 follows from the realcompact Erdős star. -/
theorem op9553 : Curated100Frontier9553 :=
  ⟨RealcompactStar, inferInstance, has_biconnected, RealcompactStar.realcompactSpace, no_separable⟩

/-- TBE-OP-9620 follows from the realcompact Erdős star. -/
theorem op9620 : Curated100Frontier9620 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.hasDispersionPoint,
    RealcompactStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9793 follows from the realcompact Erdős star. -/
theorem op9793 : Curated100Frontier9793 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.fixedPointProperty,
    RealcompactStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9812 follows from the realcompact Erdős star. -/
theorem op9812 : Curated100Frontier9812 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.hasDispersionPoint,
    RealcompactStar.realcompactSpace, RealcompactStar.not_ccc⟩

/-- TBE-OP-9860 follows from the realcompact Erdős star. -/
theorem op9860 : Curated100Frontier9860 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.hasDispersionPoint,
    RealcompactStar.realcompactSpace, RealcompactStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10068 follows from the realcompact Erdős star. -/
theorem op10068 : Curated100Frontier10068 :=
  ⟨RealcompactStar, inferInstance, has_biconnected, RealcompactStar.realcompactSpace,
    RealcompactStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10092 follows from the realcompact Erdős star. -/
theorem op10092 : Curated100Frontier10092 :=
  ⟨RealcompactStar, inferInstance, RealcompactStar.hasDispersionPoint,
    RealcompactStar.realcompactSpace, no_separable⟩

/-- TBE-OP-10296 follows from the realcompact Erdős star. -/
theorem op10296 : Curated100Frontier10296 :=
  ⟨RealcompactStar, inferInstance, has_biconnected,
    RealcompactStar.realcompactSpace, RealcompactStar.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
