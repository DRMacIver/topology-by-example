/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6674
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Further properties of the sum of punctured rigid squares

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures

open FrontierMined PuncturedRigidSquareSum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Space) := by
  intro h
  apply not_separableSpace
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelofSpace
  exact inferInstance

/-- TBE-OP-6705 follows from the sum of punctured rigid squares. -/
theorem op6705 : Curated100Frontier6705 :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, rigidSpace, not_secondCountableTopology⟩

/-- TBE-OP-7303 follows from the sum of punctured rigid squares. -/
theorem op7303 : Curated100Frontier7303 :=
  ⟨Space, inferInstance, rigidSpace, sigmaLocallyFiniteBase, not_secondCountableTopology⟩

/-- TBE-OP-8079 follows from the sum of punctured rigid squares. -/
theorem op8079 : Curated100Frontier8079 :=
  ⟨Space, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace,
      not_secondCountableTopology⟩

/-- TBE-OP-8780 follows from the sum of punctured rigid squares. -/
theorem op8780 : Curated100Frontier8780 :=
  ⟨Space, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, no_hereditarilySeparable⟩

/-- TBE-OP-8931 follows from the sum of punctured rigid squares. -/
theorem op8931 : Curated100Frontier8931 :=
  ⟨Space, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace,
      not_countableChainCondition⟩

/-- TBE-OP-9014 follows from the sum of punctured rigid squares. -/
theorem op9014 : Curated100Frontier9014 :=
  ⟨Space, inferInstance, baireSpace, rigidSpace, not_countableChainCondition⟩

/-- TBE-OP-9044 follows from the sum of punctured rigid squares. -/
theorem op9044 : Curated100Frontier9044 :=
  ⟨Space, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, no_hereditarilyLindelof⟩

/-- TBE-OP-9104 follows from the sum of punctured rigid squares. -/
theorem op9104 : Curated100Frontier9104 :=
  ⟨Space, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, not_separableSpace⟩

/-- TBE-OP-9314 follows from the sum of punctured rigid squares. -/
theorem op9314 : Curated100Frontier9314 :=
  ⟨Space, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, not_lindelofSpace⟩

/-- TBE-OP-10487 follows from the sum of punctured rigid squares. -/
theorem op10487 : Curated100Frontier10487 :=
  ⟨Space, inferInstance, locallyRelativelyCompactSpace, rigidSpace, not_sigmaCompactSpace⟩

/-- TBE-OP-11045 follows from the sum of punctured rigid squares. -/
theorem op11045 : Curated100Frontier11045 :=
  ⟨Space, inferInstance, rigidSpace, weightAtMostContinuum, not_countableChainCondition⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6674.Punctures
