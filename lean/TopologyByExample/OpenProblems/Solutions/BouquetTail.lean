/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TailSweep
import TopologyByExample.Spaces.CountableBouquetOfCircles
import TopologyByExample.Theorems.FinalTopologyArcs

/-!
# The right-order tail of the countable bouquet

Collapsing the integers in the real line gives a separable locally path connected space
failing first countability. Its right-order tail extension retains these properties and
is countably compact but not Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BouquetTail

open TopologicalSpace RightOrderOmegaOneTail FrontierMined

/-- TBE-OP-5333. The countable bouquet is an open subspace of the tail extension. -/
theorem op5333 :
    OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB := by
  have := CountableBouquet.locallyInjectivelyPathConnectedSpace
  have hs : SeparableSpace CountableBouquet :=
    Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk
  refine ⟨RightOrderOmegaOneTail CountableBouquet, inferInstance, inferInstance, inferInstance,
    fun _ ↦ CountableBouquet.not_firstCountableTopology ?_, not_lindelofSpace,
    locallyPathConnectedSpace_iff.2 inferInstance, TailSweep.separable_iff.2 hs, inferInstance⟩
  exact isOpenEmbedding_inl.isEmbedding.firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.BouquetTail
