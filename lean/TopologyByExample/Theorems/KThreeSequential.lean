/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Sequentiality from hereditary covering properties on compact Hausdorff tests

Under either hereditary paracompactness or hereditary Lindelöfness, all
compact Hausdorff subspaces are Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CompactTests

variable {X : Type*} [TopologicalSpace X] [KThree X]

private theorem sequential_of_three_tests
    (h : ∀ K : Set X, IsCompact K → T2Space K → HereditarilyParacompactSpace K) :
    SequentialSpace X := by
  refine ⟨fun A ha ↦ KThree.out A fun K hk ht ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hk
  have := h K hk ht
  have := CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn (X := K)
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- A hereditarily Lindelöf k₃-space is sequential. -/
theorem sequential_of_three_hereditarilyLindelof [HereditarilyLindelofSpace X] :
    SequentialSpace X := by
  refine sequential_of_three_tests fun K hk ht ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  exact CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact

/-- A hereditarily paracompact k₃-space is sequential. -/
theorem sequential_of_three_hereditarilyParacompact [HereditarilyParacompactSpace X] :
    SequentialSpace X := by
  refine sequential_of_three_tests fun K _ _ ↦ ⟨fun L ↦ ?_⟩
  exact (IsEmbedding.subtypeVal.homeomorphImage L).paracompactSpace_iff.mpr
    (HereditarilyParacompactSpace.out _)

end TopologyByExample.CompactTests
