/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countable chain condition and hereditary paracompactness

This isolates the hereditary Lindelöf step of
`CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal`.
The separation hypotheses enter only after this step.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample

/-- The countable chain condition makes every open paracompact subspace Lindelöf. -/
public theorem hereditarilyLindelof_of_ccc_hp {X : Type*} [TopologicalSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) [HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun U hu ↦ ?_
  have := HereditarilyParacompactSpace.out U
  exact isLindelof_iff_lindelofSpace.mpr
    (lindelofSpace_of_paracompactSpace_of_ccc
      (ccc_of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal h))

assert_standard_axioms hereditarilyLindelof_of_ccc_hp

end TopologyByExample
