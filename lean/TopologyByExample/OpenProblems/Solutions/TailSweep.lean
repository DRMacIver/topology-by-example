/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Separability and compactness of right-order tails

A neighbourhood of a tail point contains the original space and all earlier tail points.
Thus initial segments ending at tail points are compact neighbourhoods, and every sequence
converges to an upper bound in the tail. Adjoining the first tail point to a countable dense
subset of the original space gives a countable dense subset even when the original space is
empty. The extension of the Bernstein connected set combines these properties with local
connectedness and failure of local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TailSweep

open Filter Set Topology TopologicalSpace RightOrderOmegaOneTail FrontierMined

/-- TBE-OP-5683. The Bernstein set is a subspace of the second-countable plane. -/
theorem op5683 : PartialMatchOmegaOneTailBernsteinHasSeparable :=
  separable_iff.2 (inferInstance : SeparableSpace BernsteinPlane.carrier)

/-- TBE-OP-5684. The comb is a subspace of the second-countable plane. -/
theorem op5684 : PartialMatchOmegaOneTailCombHasSeparable :=
  separable_iff.2 (inferInstance : SeparableSpace CombSpace)

/-- TBE-OP-5685. The comb extension has compact neighbourhoods. -/
theorem op5685 : PartialMatchOmegaOneTailCombHasWeaklyLocallyCompact :=
  weaklyLocallyCompact (X := CombSpace)

/-- TBE-OP-5686. The open long ray is an open subspace failing the countable chain condition. -/
theorem op5686 : ¬ PartialMatchOmegaOneTailLongCircleHasSeparable := by
  intro h
  have : SeparableSpace (OnePoint OpenLongRay) := separable_iff.1 h
  have : SeparableSpace OpenLongRay := OnePoint.isOpenEmbedding_coe.separableSpace
  exact OpenLongRay.not_countableChainCondition countableChainCondition_of_separableSpace

open OmegaOneTailBernstein

/-- TBE-OP-5273. The Bernstein extension is completely normal and countably compact. -/
theorem op5273 :
    OtherPropertiesRowMUA7x151T0AndCompletelyNormalAndLocallyConnectedAndNotLHFB1B27 :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, inferInstance, not_lindelofSpace,
    locallyConnectedSpace, not_locallyPathConnectedSpace, op5683, inferInstance⟩

/-- TBE-OP-5316. The Bernstein extension is also connected and weakly locally compact. -/
theorem op5316 :
    OtherPropertiesRowMUA8x202NormalAndConnectedAndLocallyConnectedAndNotLocaHE61756 :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, inferInstance, not_lindelofSpace,
    locallyConnectedSpace, not_locallyPathConnectedSpace, inferInstance, op5683,
    weaklyLocallyCompact⟩

/-- TBE-OP-5337. The extension is path connected and sequentially compact but noncompact. -/
theorem op5337 :
    OtherPropertiesRowMUA8x223NormalAndPathConnectedAndLocallyConnectedAndNotHE772D9 :=
  ⟨OmegaOneTailBernstein, inferInstance, OmegaOneTailBernstein.not_compactSpace,
    locallyConnectedSpace, not_locallyPathConnectedSpace, inferInstance, inferInstance,
    op5683, seqCompact, weaklyLocallyCompact⟩

/-- TBE-OP-5345. The extension is also completely normal and T₀. -/
theorem op5345 :
    OtherPropertiesRowMUA7x232T0AndCompletelyNormalAndLocallyConnectedAndNotLH9E6AC0 :=
  ⟨OmegaOneTailBernstein, inferInstance, OmegaOneTailBernstein.not_compactSpace,
    inferInstance, locallyConnectedSpace, not_locallyPathConnectedSpace, op5683, seqCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TailSweep
