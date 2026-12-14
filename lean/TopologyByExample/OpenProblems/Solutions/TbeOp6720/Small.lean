/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DiscreteErdosStars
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

/-- The Erdős star over the discrete power set of the reals. -/
private abbrev SmallStar := PowerSetErdosStar

private theorem has_biconnected : BiconnectedSpace SmallStar := by
  have := PowerSetErdosStar.hasDispersionPoint
  exact inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace SmallStar) := by
  intro h
  have := h
  apply PowerSetErdosStar.not_ccc
  exact countableChainCondition_of_hereditarilyLindelofSpace

private theorem has_metrizable : MetrizableSpace SmallStar := by
  have := PowerSetErdosStar.isCompletelyMetrizableSpace
  exact metrizableSpace_of_isCompletelyMetrizableSpace

private theorem no_separable : ¬(SeparableSpace SmallStar) := by
  intro h
  have := h
  apply PowerSetErdosStar.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem no_lindelof : ¬(LindelofSpace SmallStar) := by
  intro h
  have := has_metrizable
  have := h
  apply no_separable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace SmallStar) := by
  intro h
  have := h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

/-- TBE-OP-8285 follows from the realcompact Erdős star. -/
theorem op8285 : Curated100Frontier8285 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-8549 follows from the realcompact Erdős star. -/
theorem op8549 : Curated100Frontier8549 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-8742 follows from the realcompact Erdős star. -/
theorem op8742 : Curated100Frontier8742 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9015 follows from the realcompact Erdős star. -/
theorem op9015 : Curated100Frontier9015 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9123 follows from the realcompact Erdős star. -/
theorem op9123 : Curated100Frontier9123 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9553 follows from the realcompact Erdős star. -/
theorem op9553 : Curated100Frontier9553 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace, no_separable⟩

/-- TBE-OP-9620 follows from the realcompact Erdős star. -/
theorem op9620 : Curated100Frontier9620 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_hereditarilySeparable⟩

/-- TBE-OP-9793 follows from the realcompact Erdős star. -/
theorem op9793 : Curated100Frontier9793 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.fixedPointProperty,
    PowerSetErdosStar.realcompactSpace, no_lindelof⟩

/-- TBE-OP-9812 follows from the realcompact Erdős star. -/
theorem op9812 : Curated100Frontier9812 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_ccc⟩

/-- TBE-OP-9860 follows from the realcompact Erdős star. -/
theorem op9860 : Curated100Frontier9860 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10068 follows from the realcompact Erdős star. -/
theorem op10068 : Curated100Frontier10068 :=
  ⟨SmallStar, inferInstance, has_biconnected, PowerSetErdosStar.realcompactSpace,
    PowerSetErdosStar.not_weightAtMostContinuum⟩

/-- TBE-OP-10092 follows from the realcompact Erdős star. -/
theorem op10092 : Curated100Frontier10092 :=
  ⟨SmallStar, inferInstance, PowerSetErdosStar.hasDispersionPoint,
    PowerSetErdosStar.realcompactSpace, no_separable⟩

/-- TBE-OP-10296 follows from the realcompact Erdős star. -/
theorem op10296 : Curated100Frontier10296 :=
  ⟨SmallStar, inferInstance, has_biconnected,
    PowerSetErdosStar.realcompactSpace, PowerSetErdosStar.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6720.Small
